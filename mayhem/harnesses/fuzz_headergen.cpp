// libFuzzer harness: the rellic-headergen path (tools/headergen/HeaderGen.cpp): collect the
// module's DWARF debug-info types/subprograms and turn them into C declarations.
#include <clang/AST/ASTContext.h>
#include <clang/AST/Decl.h>
#include <clang/Tooling/Tooling.h>
#include <glog/logging.h>
#include <llvm/IR/LLVMContext.h>
#include <llvm/IR/Module.h>
#include <llvm/Support/raw_ostream.h>

#include <cstddef>
#include <cstdint>
#include <memory>
#include <string>
#include <vector>

#include "rellic/AST/DebugInfoCollector.h"
#include "rellic/AST/StructGenerator.h"
#include "rellic/AST/SubprogramGenerator.h"
#include "rellic/BC/Util.h"

extern "C" int LLVMFuzzerInitialize(int *argc, char ***argv) {
  google::InitGoogleLogging("fuzz_headergen");
  FLAGS_minloglevel = 3;
  return 0;
}

extern "C" int LLVMFuzzerTestOneInput(const uint8_t *data, size_t size) {
  auto ctx = std::make_unique<llvm::LLVMContext>();
  std::unique_ptr<llvm::Module> module(rellic::LoadModuleFromMemory(
      ctx.get(), std::string(reinterpret_cast<const char *>(data), size),
      /*allow_failure=*/true));
  if (!module) {
    return -1;
  }
  rellic::DebugInfoCollector dic;
  dic.visit(module.get());
  std::vector<std::string> args{"-Wno-pointer-to-int-cast", "-Wno-pointer-sign",
                                "-target", module->getTargetTriple()};
  auto ast_unit = clang::tooling::buildASTFromCodeWithArgs("", args, "out.c");
  if (!ast_unit) {
    return 0;
  }
  rellic::StructGenerator strctgen(*ast_unit);
  rellic::SubprogramGenerator subgen(*ast_unit, strctgen);
  auto types = dic.GetTypes();
  strctgen.GenerateDecls(types.begin(), types.end());
  for (auto func : dic.GetSubprograms()) {
    subgen.VisitSubprogram(func);
  }
  llvm::raw_null_ostream os;
  ast_unit->getASTContext().getTranslationUnitDecl()->print(os);
  return 0;
}
