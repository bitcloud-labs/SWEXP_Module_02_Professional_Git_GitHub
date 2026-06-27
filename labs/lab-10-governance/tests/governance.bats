setup() {
  LAB_DIR="$(cd "$(dirname "$BATS_TEST_FILENAME")/.." && pwd)"
  SOL="$LAB_DIR/solution.sh"
  export GIT_AUTHOR_NAME=t GIT_AUTHOR_EMAIL=t@t GIT_COMMITTER_NAME=t GIT_COMMITTER_EMAIL=t@t
  WORK="$(mktemp -d)"
  REPO="$WORK/repo"
  mkdir -p "$REPO"; ( cd "$REPO"; git init -q -b main; git commit -q --allow-empty -m "init" )
}
teardown() { rm -rf "$WORK"; }

@test "CODEOWNERS routes the billing path to an owner" {
  bash "$SOL" "$REPO" >/dev/null
  [ -f "$REPO/.github/CODEOWNERS" ]
  grep -Eq '^/billing/\*\*[[:space:]]+@[A-Za-z0-9_-]+' "$REPO/.github/CODEOWNERS"
}

@test "CODEOWNERS routes YAML files to an owner" {
  bash "$SOL" "$REPO" >/dev/null
  grep -Eq '^\*\.yml[[:space:]]+@[A-Za-z0-9_-]+' "$REPO/.github/CODEOWNERS"
}

@test "pre-receive hook is executable" {
  bash "$SOL" "$REPO" >/dev/null
  [ -x "$REPO/hooks/pre-receive" ]
}

@test "hook BLOCKS a push to refs/heads/main" {
  bash "$SOL" "$REPO" >/dev/null
  run bash -c "printf 'aaa bbb refs/heads/main\n' | \"$REPO/hooks/pre-receive\""
  [ "$status" -ne 0 ]
}

@test "hook ALLOWS a push to a feature branch" {
  bash "$SOL" "$REPO" >/dev/null
  run bash -c "printf 'aaa bbb refs/heads/feature/x\n' | \"$REPO/hooks/pre-receive\""
  [ "$status" -eq 0 ]
}
