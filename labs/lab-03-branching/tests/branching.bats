setup() {
  LAB_DIR="$(cd "$(dirname "$BATS_TEST_FILENAME")/.." && pwd)"
  SOL="$LAB_DIR/solution.sh"
  export GIT_AUTHOR_NAME=t GIT_AUTHOR_EMAIL=t@t GIT_COMMITTER_NAME=t GIT_COMMITTER_EMAIL=t@t
  WORK="$(mktemp -d)"
  REPO="$WORK/repo"
  mkdir -p "$REPO"; ( cd "$REPO"
    git init -q -b main
    printf "def export_csv(rows):\n    return 'csv'\n" > export.py
    git add export.py; git commit -q -m "Add CSV export"
  )
  MAIN_BEFORE="$(git -C "$REPO" rev-parse main)"
}
teardown() { rm -rf "$WORK"; }

@test "branch feature/json-export exists" {
  bash "$SOL" "$REPO" >/dev/null
  git -C "$REPO" show-ref --verify --quiet refs/heads/feature/json-export
}

@test "feature branch is exactly one commit ahead of main" {
  bash "$SOL" "$REPO" >/dev/null
  run git -C "$REPO" rev-list --count main..feature/json-export
  [ "$output" -eq 1 ]
}

@test "the new commit has the required subject" {
  bash "$SOL" "$REPO" >/dev/null
  run git -C "$REPO" log -1 --format=%s feature/json-export
  [ "$output" = "Add JSON export function" ]
}

@test "main was left untouched" {
  bash "$SOL" "$REPO" >/dev/null
  run git -C "$REPO" rev-parse main
  [ "$output" = "$MAIN_BEFORE" ]
  run git -C "$REPO" show main:export.py
  ! echo "$output" | grep -q 'export_json'
}
