setup() {
  LAB_DIR="$(cd "$(dirname "$BATS_TEST_FILENAME")/.." && pwd)"
  SOL="$LAB_DIR/solution.sh"
  export GIT_AUTHOR_NAME=t GIT_AUTHOR_EMAIL=t@t GIT_COMMITTER_NAME=t GIT_COMMITTER_EMAIL=t@t
  export FILTER_BRANCH_SQUELCH_WARNING=1
  KEY='AKIAFAKEFAKEFAKE1234'
  WORK="$(mktemp -d)"
  REPO="$WORK/repo"
  mkdir -p "$REPO"; ( cd "$REPO"
    git init -q -b main
    printf '# Forge service\n' > README.md; git add README.md; git commit -q -m "Initial"
    printf 'DB_HOST=localhost\nAWS_ACCESS_KEY_ID=%s\n' "$KEY" > config.env
    git add config.env; git commit -q -m "Add service config"
    printf 'PORT=8080\n' >> config.env; git add config.env; git commit -q -m "Add port"
    printf 'feature\n' > app.py; git add app.py; git commit -q -m "Add app"
  )
  # sanity: the secret really is in history before we run the solution
  git -C "$REPO" log -S"$KEY" --format=%H | grep -q . || skip "fixture broken"
}
teardown() { rm -rf "$WORK"; }

@test "the secret is gone from ALL history (pickaxe finds zero matches)" {
  bash "$SOL" "$REPO" >/dev/null
  run git -C "$REPO" log --all -S'AKIAFAKEFAKEFAKE1234' --format=%H
  [ -z "$output" ]
}

@test "no blob in the repo still contains the key" {
  bash "$SOL" "$REPO" >/dev/null
  run git -C "$REPO" grep -I -e 'AKIAFAKEFAKEFAKE1234' $(git -C "$REPO" rev-list --all)
  [ "$status" -ne 0 ]
}

@test "config.env is now gitignored" {
  bash "$SOL" "$REPO" >/dev/null
  git -C "$REPO" check-ignore -q config.env
}

@test "a pre-commit hook is installed and executable" {
  bash "$SOL" "$REPO" >/dev/null
  [ -x "$REPO/.git/hooks/pre-commit" ]
}

@test "the pre-commit hook blocks a staged AWS key" {
  bash "$SOL" "$REPO" >/dev/null
  run bash -c "cd \"$REPO\" && printf 'AWS_ACCESS_KEY_ID=AKIAFAKEFAKEFAKE1234\n' > leak.txt && git add leak.txt && .git/hooks/pre-commit"
  [ "$status" -ne 0 ]
}
