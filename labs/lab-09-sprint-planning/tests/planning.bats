setup() {
  LAB_DIR="$(cd "$(dirname "$BATS_TEST_FILENAME")/.." && pwd)"
  SOL="$LAB_DIR/solution.sh"
  WORK="$(mktemp -d)"
}
teardown() { rm -rf "$WORK"; }

@test "at least 4 issue files exist" {
  bash "$SOL" "$WORK" >/dev/null
  run bash -c "ls \"$WORK\"/issues/issue-*.md 2>/dev/null | wc -l"
  [ "$output" -ge 4 ]
}

@test "every issue has all four required sections" {
  bash "$SOL" "$WORK" >/dev/null
  for f in "$WORK"/issues/issue-*.md; do
    grep -q '^# Title:' "$f"
    grep -q '^## Context' "$f"
    grep -q '^## Acceptance Criteria' "$f"
    grep -q '^## Labels:' "$f"
  done
}

@test "every issue lists at least one acceptance-criteria bullet" {
  bash "$SOL" "$WORK" >/dev/null
  for f in "$WORK"/issues/issue-*.md; do
    # at least one bullet line appearing after the Acceptance Criteria header
    run bash -c "awk '/^## Acceptance Criteria/{a=1;next} /^## /{a=0} a && /^- /{c++} END{print c+0}' \"$f\""
    [ "$output" -ge 1 ]
  done
}

@test "every issue declares a priority label" {
  bash "$SOL" "$WORK" >/dev/null
  for f in "$WORK"/issues/issue-*.md; do
    grep -Eq '^## Labels:.*priority:' "$f"
  done
}

@test "SPRINT.md milestone references every issue title" {
  bash "$SOL" "$WORK" >/dev/null
  [ -f "$WORK/SPRINT.md" ]
  grep -q '## Sprint 1' "$WORK/SPRINT.md"
  for f in "$WORK"/issues/issue-*.md; do
    title="$(sed -n 's/^# Title: *//p' "$f" | head -1)"
    grep -qF "$title" "$WORK/SPRINT.md"
  done
}
