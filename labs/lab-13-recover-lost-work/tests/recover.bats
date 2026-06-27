setup() {
  LAB_DIR="$(cd "$(dirname "$BATS_TEST_FILENAME")/.." && pwd)"
  SOL="$LAB_DIR/solution.sh"
  export GIT_AUTHOR_NAME=t GIT_AUTHOR_EMAIL=t@t GIT_COMMITTER_NAME=t GIT_COMMITTER_EMAIL=t@t
  WORK="$(mktemp -d)"
  REPO="$WORK/repo"
  mkdir -p "$REPO"; ( cd "$REPO"
    git init -q -b main
    printf 'base\n' > app.txt; git add app.txt; git commit -q -m "Base"
    printf 'feature one\n' >> app.txt; git add app.txt; git commit -q -m "Add feature one"
    printf 'feature two\n' >> app.txt; git add app.txt; git commit -q -m "Add feature two"
    printf 'feature three\n' >> app.txt; git add app.txt; git commit -q -m "Add feature three"
    git reset --hard -q HEAD~3    # DISASTER: three commits orphaned
  )
  MAIN_BEFORE="$(git -C "$REPO" rev-parse main)"
}
teardown() { rm -rf "$WORK"; }

@test "a 'recovered' branch now exists" {
  bash "$SOL" "$REPO" >/dev/null
  git -C "$REPO" show-ref --verify --quiet refs/heads/recovered
}

@test "recovered branch tip is 'Add feature three'" {
  bash "$SOL" "$REPO" >/dev/null
  run git -C "$REPO" log -1 --format=%s recovered
  [ "$output" = "Add feature three" ]
}

@test "all three recovered commits are back on the branch" {
  bash "$SOL" "$REPO" >/dev/null
  subs="$(git -C "$REPO" log --format=%s recovered)"
  echo "$subs" | grep -q 'Add feature one'
  echo "$subs" | grep -q 'Add feature two'
  echo "$subs" | grep -q 'Add feature three'
}

@test "recovered content matches the original" {
  bash "$SOL" "$REPO" >/dev/null
  run git -C "$REPO" show recovered:app.txt
  printf '%s\n' "$output" | grep -qx 'feature three'
}

@test "main was not disturbed" {
  bash "$SOL" "$REPO" >/dev/null
  run git -C "$REPO" rev-parse main
  [ "$output" = "$MAIN_BEFORE" ]
}
