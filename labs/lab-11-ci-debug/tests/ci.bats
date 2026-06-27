setup() {
  LAB_DIR="$(cd "$(dirname "$BATS_TEST_FILENAME")/.." && pwd)"
  SOL="$LAB_DIR/solution.sh"
  FIX="$LAB_DIR/fixtures"
  WORK="$(mktemp -d)"
  REPO="$WORK/repo"
  mkdir -p "$REPO"
  cp -r "$FIX/." "$REPO/"
}
teardown() { rm -rf "$WORK"; }

@test "the off-by-one is fixed: add(2,3) == 5" {
  bash "$SOL" "$REPO" >/dev/null
  run python3 -c "import sys; sys.path.insert(0,'$REPO'); from calc import add; print(add(2,3))"
  [ "$status" -eq 0 ]
  [ "$output" = "5" ]
}

@test "add(10,5) == 15 (not a hardcoded 5)" {
  bash "$SOL" "$REPO" >/dev/null
  run python3 -c "import sys; sys.path.insert(0,'$REPO'); from calc import add; print(add(10,5))"
  [ "$output" = "15" ]
}

@test "the unused import was removed (lint fix)" {
  bash "$SOL" "$REPO" >/dev/null
  run cat "$REPO/calc.py"
  ! echo "$output" | grep -Eq '^import os'
}

@test "the test file was not deleted or gutted" {
  bash "$SOL" "$REPO" >/dev/null
  [ -f "$REPO/test_calc.py" ]
  grep -q 'assert add(2, 3) == 5' "$REPO/test_calc.py"
}

@test "the CI workflow still declares the required checks" {
  bash "$SOL" "$REPO" >/dev/null
  WF="$REPO/.github/workflows/ci.yml"
  [ -f "$WF" ]
  grep -Eq '^name:' "$WF"
  grep -Eq '^on:' "$WF"
  grep -q 'ruff check' "$WF"
  grep -q 'pytest' "$WF"
}
