#!/usr/bin/env bash
# mayhem/test.sh — rellic functional oracle: decompile known LLVM modules with rellic-decomp (built
# by build.sh with the project's normal flags) and diff the C it prints against committed golden
# output (mayhem/test-data/golden). The inputs are upstream's tests/tools/decomp programs compiled to
# IR with clang-16 (plus upstream's own .ll tests); upstream's roundtrip suite needs a clang target
# and Python harness, so this is the same check made deterministic: known input -> known C.
set -uo pipefail
[ -n "${SOURCE_DATE_EPOCH:-}" ] || unset SOURCE_DATE_EPOCH
: "${SRC:=/mayhem}"
cd "$SRC"

emit_ctrf() {
  local tool="$1" passed="$2" failed="$3" skipped="${4:-0}" pending="${5:-0}" other="${6:-0}"
  local tests=$(( passed + failed + skipped + pending + other ))
  cat > "${CTRF_REPORT:-$SRC/ctrf-report.json}" <<JSON
{
  "results": {
    "tool": { "name": "$tool" },
    "summary": {
      "tests": $tests,
      "passed": $passed,
      "failed": $failed,
      "pending": $pending,
      "skipped": $skipped,
      "other": $other
    }
  }
}
JSON
  printf 'CTRF {"results":{"tool":{"name":"%s"},"summary":{"tests":%d,"passed":%d,"failed":%d,"pending":%d,"skipped":%d,"other":%d}}}\n' \
    "$tool" "$tests" "$passed" "$failed" "$pending" "$skipped" "$other"
  [ "$failed" -eq 0 ]
}

DECOMP="$SRC/mayhem/build-test/rellic-decomp"
DATA="$SRC/mayhem/test-data"
if [ ! -x "$DECOMP" ]; then
  echo "FATAL: $DECOMP missing — run mayhem/build.sh first" >&2
  emit_ctrf rellic-golden 0 1
  exit 1
fi
out="$(mktemp -d "${TMPDIR:-/tmp}/rellic-test.XXXXXX")"
trap 'rm -rf "$out"' EXIT

passed=0 failed=0
check() { # name input golden [flags...]
  local name="$1" in="$2" golden="$3"; shift 3
  rm -f "$out/$name.c"
  if "$DECOMP" --input "$in" --output "$out/$name.c" "$@" >"$out/$name.log" 2>&1 \
     && [ -s "$out/$name.c" ] && diff -u "$golden" "$out/$name.c" >"$out/$name.diff"; then
    passed=$((passed + 1)); echo "PASS $name"
  else
    failed=$((failed + 1)); echo "FAIL $name"
    tail -n 20 "$out/$name.log" "$out/$name.diff" 2>/dev/null
  fi
}

for in in "$DATA"/in/*.ll; do
  b="$(basename "$in" .ll)"
  check "$b" "$in" "$DATA/golden/$b.c"
done
check loop.noz3 "$DATA/in/loop.ll" "$DATA/golden/loop.noz3.c" --disable_z3

emit_ctrf rellic-golden "$passed" "$failed"
