setup() {
  LAB_DIR="$(cd "$(dirname "$BATS_TEST_FILENAME")/.." && pwd)"
  SOL="$LAB_DIR/solution.sh"
  export GIT_AUTHOR_NAME=t GIT_AUTHOR_EMAIL=t@t GIT_COMMITTER_NAME=t GIT_COMMITTER_EMAIL=t@t
  WORK="$(mktemp -d)"
  REPO="$WORK/repo"
  mkdir -p "$REPO"; ( cd "$REPO"
    git init -q -b main
    git commit -q --allow-empty -m "Initial commit"
    printf 'def export_csv(rows):\n    pass\n' > export.py
    printf 'format: csv\n' > config.yaml
    printf 'API_KEY=sk-do-not-commit-me-1234567890\n' > secrets.env
    mkdir -p build; printf 'generated\n' > build/out.bin
  )
}
teardown() { rm -rf "$WORK"; }

@test "commit subject is exactly the required message" {
  bash "$SOL" "$REPO" >/dev/null
  run git -C "$REPO" log -1 --format=%s
  [ "$output" = "Add export skeleton and config" ]
}

@test "export.py and config.yaml are tracked" {
  bash "$SOL" "$REPO" >/dev/null
  run git -C "$REPO" ls-files
  echo "$output" | grep -qx 'export.py'
  echo "$output" | grep -qx 'config.yaml'
}

@test "secrets.env is NOT tracked and IS ignored" {
  bash "$SOL" "$REPO" >/dev/null
  run git -C "$REPO" ls-files
  ! echo "$output" | grep -q 'secrets.env'
  git -C "$REPO" check-ignore -q secrets.env
}

@test "build artifact is NOT tracked and IS ignored" {
  bash "$SOL" "$REPO" >/dev/null
  run git -C "$REPO" ls-files
  ! echo "$output" | grep -q 'build/out.bin'
  git -C "$REPO" check-ignore -q build/out.bin
}

@test "working tree is clean after the commit (nothing dangling)" {
  bash "$SOL" "$REPO" >/dev/null
  run git -C "$REPO" status --porcelain
  [ -z "$output" ]
}
