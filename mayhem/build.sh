#!/usr/bin/env bash
# mayhem/build.sh — build rellic's fuzz harnesses (sanitized) and an unsanitized rellic-decomp
# for mayhem/test.sh. Runs as `mayhem` in /mayhem; re-runnable and offline (every dependency is a
# Debian package installed by mayhem/Dockerfile: LLVM/Clang 16 (from bookworm), Z3, glog, gflags).
set -euo pipefail
[ -n "${SOURCE_DATE_EPOCH:-}" ] || unset SOURCE_DATE_EPOCH

: "${SANITIZER_FLAGS=-fsanitize=address,undefined -fno-sanitize-recover=all -fno-omit-frame-pointer}"
: "${DEBUG_FLAGS:=-g -gdwarf-3}"
: "${CC:=clang}" ; : "${CXX:=clang++}" ; : "${LIB_FUZZING_ENGINE:=-fsanitize=fuzzer}"
: "${MAYHEM_JOBS:=$(nproc)}"
: "${COVERAGE_FLAGS=}"
: "${LLVM_PREFIX:=/usr/lib/llvm-16}"
export SANITIZER_FLAGS DEBUG_FLAGS CC CXX LIB_FUZZING_ENGINE MAYHEM_JOBS COVERAGE_FLAGS

SRC="${SRC:-/mayhem}"
cd "$SRC"
M="$SRC/mayhem"
common=(-G Ninja -S "$M"
  -DLLVM_DIR="$LLVM_PREFIX/lib/cmake/llvm" -DClang_DIR="$LLVM_PREFIX/lib/cmake/clang"
  -DCMAKE_BUILD_TYPE=Release)

# 1) Sanitized library + the libFuzzer harness (headergen) and its run-once reproducer.
#    -fsanitize=fuzzer-no-link puts SanCov edges in the library itself, not only the harness.
mkdir -p "$M/build-fuzz" "$M/build-afl"
$CC $SANITIZER_FLAGS $DEBUG_FLAGS -c "$STANDALONE_FUZZ_MAIN" -o "$M/build-fuzz/standalone_main.o"
$CXX $SANITIZER_FLAGS $DEBUG_FLAGS -c "$M/lsan_off.cc" -o "$M/build-fuzz/lsan_off.o"
fuzz_flags="$SANITIZER_FLAGS $DEBUG_FLAGS -O1 -fsanitize=fuzzer-no-link"
cmake "${common[@]}" -B "$M/build-fuzz" \
  -DCMAKE_C_FLAGS="$fuzz_flags" -DCMAKE_CXX_FLAGS="$fuzz_flags" \
  -DCMAKE_C_FLAGS_RELEASE="" -DCMAKE_CXX_FLAGS_RELEASE="" \
  -DRELLIC_FUZZ=ON -DRELLIC_AFL=OFF -DRELLIC_FUZZ_ENGINE="$LIB_FUZZING_ENGINE" \
  -DRELLIC_STANDALONE_OBJ="$M/build-fuzz/standalone_main.o" \
  -DRELLIC_LSAN_OFF_OBJ="$M/build-fuzz/lsan_off.o"
cmake --build "$M/build-fuzz" -j"$MAYHEM_JOBS" --target fuzz_headergen fuzz_headergen-standalone
install -m 0755 "$M/build-fuzz/fuzz_headergen" "$SRC/fuzz_headergen"
install -m 0755 "$M/build-fuzz/fuzz_headergen-standalone" "$SRC/fuzz_headergen-standalone"

# 2) The decompiler under AFL: library + file-input driver built with afl-clang-fast (same
#    sanitizers, DWARF 3). An AFL binary is its own reproducer outside afl-fuzz.
$CXX $SANITIZER_FLAGS $DEBUG_FLAGS -c "$M/lsan_off.cc" -o "$M/build-afl/lsan_off.o"
afl_flags="$SANITIZER_FLAGS $DEBUG_FLAGS -O1"
CC=afl-clang-fast CXX=afl-clang-fast++ AFL_QUIET=1 cmake "${common[@]}" -B "$M/build-afl" \
  -DCMAKE_C_FLAGS="$afl_flags" -DCMAKE_CXX_FLAGS="$afl_flags" \
  -DCMAKE_C_FLAGS_RELEASE="" -DCMAKE_CXX_FLAGS_RELEASE="" \
  -DRELLIC_FUZZ=OFF -DRELLIC_AFL=ON -DRELLIC_LSAN_OFF_OBJ="$M/build-afl/lsan_off.o"
AFL_QUIET=1 cmake --build "$M/build-afl" -j"$MAYHEM_JOBS" --target afl_decomp
install -m 0755 "$M/build-afl/afl_decomp" "$SRC/afl_decomp"

# 3) rellic-decomp with the project's normal flags, for the functional oracle (mayhem/test.sh).
cmake "${common[@]}" -B "$M/build-test" -DRELLIC_FUZZ=OFF \
  -DCMAKE_C_FLAGS="$COVERAGE_FLAGS" -DCMAKE_CXX_FLAGS="$COVERAGE_FLAGS" \
  -DCMAKE_EXE_LINKER_FLAGS="$COVERAGE_FLAGS"
cmake --build "$M/build-test" -j"$MAYHEM_JOBS" --target rellic-decomp
