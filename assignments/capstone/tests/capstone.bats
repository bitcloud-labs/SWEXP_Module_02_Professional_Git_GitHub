setup() {
  LAB_DIR="$(cd "$(dirname "$BATS_TEST_FILENAME")/.." && pwd)"
  SOL="$LAB_DIR/solution.sh"
  export GIT_AUTHOR_NAME=t GIT_AUTHOR_EMAIL=t@t GIT_COMMITTER_NAME=t GIT_COMMITTER_EMAIL=t@t
  WORK="$(mktemp -d)"
  REPO="$WORK/repo"
  mkdir -p "$REPO"; ( cd "$REPO"; git init -q -b main )
}
teardown() { rm -rf "$WORK"; }

@test "project is structured: src/ and tests/ are tracked" {
  bash "$SOL" "$REPO" >/dev/null
  run git -C "$REPO" ls-files
  echo "$output" | grep -q '^src/'
  echo "$output" | grep -q '^tests/'
  echo "$output" | grep -qx 'README.md'
}

@test "the first commit on main has the required subject" {
  bash "$SOL" "$REPO" >/dev/null
  run git -C "$REPO" log --format=%s --reverse main
  echo "$output" | head -1 | grep -qx 'Initialize Forge export project'
}

@test "CODEOWNERS routes YAML to an owner" {
  bash "$SOL" "$REPO" >/dev/null
  [ -f "$REPO/.github/CODEOWNERS" ]
  grep -Eq '^\*\.yml[[:space:]]+@[A-Za-z0-9_-]+' "$REPO/.github/CODEOWNERS"
}

@test "the secret is ignored and never tracked" {
  bash "$SOL" "$REPO" >/dev/null
  run git -C "$REPO" ls-files
  ! echo "$output" | grep -q 'secrets.env'
  git -C "$REPO" check-ignore -q secrets.env
}

@test "build artifacts are ignored" {
  bash "$SOL" "$REPO" >/dev/null
  git -C "$REPO" check-ignore -q build/anything.bin
}

@test "the JSON feature was developed on feature/json-export" {
  bash "$SOL" "$REPO" >/dev/null
  git -C "$REPO" show-ref --verify --quiet refs/heads/feature/json-export
  run git -C "$REPO" log --format=%s feature/json-export
  echo "$output" | grep -qx 'Add JSON export'
}

@test "the feature was merged into main (export_json present on main)" {
  bash "$SOL" "$REPO" >/dev/null
  run git -C "$REPO" show main:src/export.py
  echo "$output" | grep -q 'export_json'
}

@test "main is tagged v1.0.0 (annotated) and reachable" {
  bash "$SOL" "$REPO" >/dev/null
  run git -C "$REPO" cat-file -t v1.0.0
  [ "$output" = "tag" ]
  run git -C "$REPO" merge-base --is-ancestor v1.0.0 main
  [ "$status" -eq 0 ]
}

@test "working tree is clean" {
  bash "$SOL" "$REPO" >/dev/null
  run git -C "$REPO" status --porcelain
  [ -z "$output" ]
}
