setup() {
  LAB_DIR="$(cd "$(dirname "$BATS_TEST_FILENAME")/.." && pwd)"
  SOL="$LAB_DIR/solution.sh"
  export GIT_AUTHOR_NAME=t GIT_AUTHOR_EMAIL=t@t GIT_COMMITTER_NAME=t GIT_COMMITTER_EMAIL=t@t
  WORK="$(mktemp -d)"
  REPO="$WORK/repo"
  mkdir -p "$REPO"; ( cd "$REPO"
    git init -q -b main
    printf 'v1\n' > app.txt; git add app.txt; git commit -q -m "Add app v1"
    printf 'good feature\n' >> app.txt; git add app.txt; git commit -q -m "Add good feature"
    printf 'BROKEN change\n' >> app.txt; git add app.txt; git commit -q -m "Add broken change"
  )
  COUNT_BEFORE="$(git -C "$REPO" rev-list --count HEAD)"
}
teardown() { rm -rf "$WORK"; }

@test "the broken line is gone from the working file" {
  bash "$SOL" "$REPO" >/dev/null
  run git -C "$REPO" show HEAD:app.txt
  ! echo "$output" | grep -q 'BROKEN change'
}

@test "good feature line is preserved" {
  bash "$SOL" "$REPO" >/dev/null
  run git -C "$REPO" show HEAD:app.txt
  echo "$output" | grep -qx 'good feature'
}

@test "history is preserved (revert added a commit, did not erase one)" {
  bash "$SOL" "$REPO" >/dev/null
  run git -C "$REPO" rev-list --count HEAD
  [ "$output" -gt "$COUNT_BEFORE" ]
  # the broken commit is still in history
  run git -C "$REPO" log --format=%s
  echo "$output" | grep -q 'Add broken change'
}

@test "tree is clean" {
  bash "$SOL" "$REPO" >/dev/null
  run git -C "$REPO" status --porcelain
  [ -z "$output" ]
}
