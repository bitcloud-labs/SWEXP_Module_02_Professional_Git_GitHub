setup() {
  LAB_DIR="$(cd "$(dirname "$BATS_TEST_FILENAME")/.." && pwd)"
  SOL="$LAB_DIR/solution.sh"
  export GIT_AUTHOR_NAME=t GIT_AUTHOR_EMAIL=t@t GIT_COMMITTER_NAME=t GIT_COMMITTER_EMAIL=t@t
  WORK="$(mktemp -d)"
  ORIGIN="$WORK/origin.git"
  CLONE="$WORK/you"
  git init -q --bare -b main "$ORIGIN"
  # seed origin via a temp clone
  git clone -q "$ORIGIN" "$WORK/seed"
  ( cd "$WORK/seed"
    printf 'line1\n' > app.txt; git add app.txt; git commit -q -m "Initial"
    git push -q -u origin main )
  # your clone
  git clone -q "$ORIGIN" "$CLONE"
  # teammate pushes a commit to origin while you work
  ( cd "$WORK/seed"
    printf 'teammate change\n' >> app.txt; git add app.txt; git commit -q -m "Teammate change"
    git push -q origin main )
  # you make your own local commit (diverged → plain push would be rejected)
  ( cd "$CLONE"
    printf 'your change\n' > notes.txt; git add notes.txt; git commit -q -m "Your change" )
  rm -rf "$WORK/seed"
}
teardown() { rm -rf "$WORK"; }

@test "local main contains the teammate commit after sync" {
  bash "$SOL" "$CLONE" >/dev/null
  run git -C "$CLONE" log --format=%s main
  echo "$output" | grep -q 'Teammate change'
}

@test "local main still contains your commit" {
  bash "$SOL" "$CLONE" >/dev/null
  run git -C "$CLONE" log --format=%s main
  echo "$output" | grep -q 'Your change'
}

@test "origin/main now has your commit (push succeeded)" {
  bash "$SOL" "$CLONE" >/dev/null
  run git -C "$CLONE" log --format=%s origin/main
  echo "$output" | grep -q 'Your change'
  echo "$output" | grep -q 'Teammate change'
}

@test "local main and origin/main are in sync" {
  bash "$SOL" "$CLONE" >/dev/null
  local_sha="$(git -C "$CLONE" rev-parse main)"
  remote_sha="$(git -C "$CLONE" rev-parse origin/main)"
  [ "$local_sha" = "$remote_sha" ]
}
