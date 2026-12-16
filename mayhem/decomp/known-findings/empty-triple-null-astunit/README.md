# Null `ASTUnit` dereference in `rellic::Decompile` on a module clang cannot target

**Reproducer:** `empty.ll` (zero bytes — a valid, empty LLVM module with no target triple).
`/mayhem/afl_decomp mayhem/decomp/known-findings/empty-triple-null-astunit/empty.ll` aborts with
UBSan `reference binding to null pointer of type 'clang::ASTUnit'` at `lib/Decompiler.cpp:91`.
`rellic-decomp --input empty.ll --output out.c` crashes the same way.

**Cause:** `Decompile` passes the module's target triple to
`clang::tooling::buildASTFromCodeWithArgs("", {"-target", triple, ...})` and dereferences the
returned `std::unique_ptr<ASTUnit>` (`rellic::DecompilationContext dec_ctx(*ast_unit)`) without a
null check. clang returns null whenever it rejects the triple (empty, `unknown`, any arch it does not
know): `error: unknown target triple 'unknown'`.

**Impact:** any input module whose triple clang rejects crashes the decompiler (NULL dereference,
CWE-476) instead of returning a `DecompilationError`.

**Fix:** `if (!ast_unit) return DecompilationError{std::move(module), nullptr, "cannot build AST for target"};`
after `buildASTFromCodeWithArgs` in `lib/Decompiler.cpp`.

This is why the decompiler targets are AFL file-input drivers: libFuzzer executes the empty input
before anything else, so a libFuzzer harness over `Decompile` stops on this bug at startup.
