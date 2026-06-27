setup() {
  LAB_DIR="$(cd "$(dirname "$BATS_TEST_FILENAME")/.." && pwd)"
  SOL="$LAB_DIR/solution.sh"
  export GIT_AUTHOR_NAME=t GIT_AUTHOR_EMAIL=t@t GIT_COMMITTER_NAME=t GIT_COMMITTER_EMAIL=t@t
  WORK="$(mktemp -d)"
  REPO="$WORK/repo"
  mkdir -p "$REPO"; ( cd "$REPO"
    git init -q -b main
    printf 'v1.0 features\n' > app.txt; git add app.txt; git commit -q -m "Release 1.0 features"
    git tag -a v1.0.0 -m "Release 1.0.0"
    printf 'csv export\n' >> app.txt; git add app.txt; git commit -q -m "Add CSV export"
    git tag -a v1.1.0 -m "Release 1.1.0"
    printf 'json export\n' >> app.txt; git add app.txt; git commit -q -m "WIP JSON export"
  )
}
teardown() { rm -rf "$WORK"; }

@test "v1.2.0 is an annotated tag" {
  bash "$SOL" "$REPO" >/dev/null
  run git -C "$REPO" cat-file -t v1.2.0
  [ "$output" = "tag" ]   # annotated tags are tag objects; lightweight are "commit"
}

@test "CHANGELOG.md exists and mentions 1.2.0" {
  bash "$SOL" "$REPO" >/dev/null
  [ -f "$REPO/CHANGELOG.md" ]
  grep -q '1.2.0' "$REPO/CHANGELOG.md"
}

@test "v1.1.1 is an annotated tag" {
  bash "$SOL" "$REPO" >/dev/null
  run git -C "$REPO" cat-file -t v1.1.1
  [ "$output" = "tag" ]
}

@test "the hotfix contains ONLY the fix relative to v1.1.0" {
  bash "$SOL" "$REPO" >/dev/null
  run git -C "$REPO" rev-list --count v1.1.0..v1.1.1
  [ "$output" -eq 1 ]
}

@test "the hotfix did NOT drag in unreleased main work" {
  bash "$SOL" "$REPO" >/dev/null
  # the WIP JSON line must not be present in the v1.1.1 tree
  run git -C "$REPO" show v1.1.1:app.txt
  ! echo "$output" | grep -q 'json export'
}

@test "the fix was merged forward into main" {
  bash "$SOL" "$REPO" >/dev/null
  run git -C "$REPO" log --format=%s main
  echo "$output" | grep -q 'Fix CSV escaping'
}
