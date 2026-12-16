// File-input (AFL) driver: an LLVM module (bitcode or textual IR) through rellic's decompiler, as
// `rellic-decomp --input FILE` does (tools/decomp/Decomp.cpp), except that a file LLVM itself rejects
// (parse/verify) exits 1 instead of LOG(FATAL)ing, so only rellic's own failures are crashes.
//   afl_decomp [--lowered] FILE
// --lowered sets DecompilationOptions{remove_phi_nodes, lower_switches}: the
// `rellic-decomp --remove_phi_nodes --lower_switch` path (RemovePHINodes / LowerSwitches).
// Why AFL and not libFuzzer: libFuzzer always executes the empty input first, and an empty module
// (no target triple) null-derefs in rellic::Decompile (lib/Decompiler.cpp:91, unchecked ASTUnit) —
// see mayhem/decomp/known-findings/. Each AFL exec is its own process, so that bug is one finding
// instead of a target that can never start.
#include <clang/AST/ASTContext.h>
#include <clang/AST/Decl.h>
#include <glog/logging.h>
#include <llvm/IR/LLVMContext.h>
#include <llvm/IR/Module.h>
#include <llvm/Support/raw_ostream.h>

#include <cstring>
#include <fstream>
#include <iostream>
#include <iterator>
#include <memory>
#include <sstream>
#include <string>

#include "rellic/BC/Util.h"
#include "rellic/Decompiler.h"

int main(int argc, char *argv[]) {
  bool lowered = false;
  const char *path = nullptr;
  for (int i = 1; i < argc; ++i) {
    if (!std::strcmp(argv[i], "--lowered")) {
      lowered = true;
    } else {
      path = argv[i];
    }
  }
  google::InitGoogleLogging(argv[0]);
  FLAGS_minloglevel = 3;  // quiet; LOG(FATAL)/CHECK still abort

  std::string data;
  if (path) {
    std::ifstream in(path, std::ios::binary);
    if (!in) {
      std::cerr << "cannot open " << path << "\n";
      return 2;
    }
    data.assign(std::istreambuf_iterator<char>(in), {});
  } else {
    data.assign(std::istreambuf_iterator<char>(std::cin), {});
  }

  auto ctx = std::make_unique<llvm::LLVMContext>();
  std::unique_ptr<llvm::Module> module(
      rellic::LoadModuleFromMemory(ctx.get(), data, /*allow_failure=*/true));
  if (!module) {
    return 1;  // not a valid module per LLVM's own parser + verifier
  }
  rellic::DecompilationOptions opts{};
  opts.lower_switches = lowered;
  opts.remove_phi_nodes = lowered;
  auto result = rellic::Decompile(std::move(module), std::move(opts));
  if (!result.Succeeded()) {
    return 1;  // rellic reported an error (rellic::Exception) for this module
  }
  auto value = result.TakeValue();
  llvm::raw_null_ostream os;
  value.ast->getASTContext().getTranslationUnitDecl()->print(os);
  return 0;
}
