setup() {
  LAB_DIR="$(cd "$(dirname "$BATS_TEST_FILENAME")/.." && pwd)"
  SOL="$LAB_DIR/solution.sh"
  export GIT_AUTHOR_NAME=t GIT_AUTHOR_EMAIL=t@t GIT_COMMITTER_NAME=t GIT_COMMITTER_EMAIL=t@t
  WORK="$(mktemp -d)"
  REPO="$WORK/repo"
  mkdir -p "$REPO"; ( cd "$REPO"
    git init -q -b main
    printf 'def add(a, b):\n    return a + b\n' > calc.py
    git add calc.py; git commit -q -m "Add calc.add"
    printf 'def add(a, b):\n    return a + b\n\ndef sub(a, b):\n    return a - b\n' > calc.py
    git -c user.name=alice -c user.email=a@a add calc.py
    GIT_AUTHOR_NAME=alice GIT_AUTHOR_EMAIL=a@a git commit -q -m "Add calc.sub"
    # the PLANTED BUG: add() gains an off-by-one
    printf 'def add(a, b):\n    return a + b + 1\n\ndef sub(a, b):\n    return a - b\n' > calc.py
    git add calc.py
    GIT_AUTHOR_NAME=mallory GIT_AUTHOR_EMAIL=m@m git commit -q -m "Refactor calc"
    printf '# calc\nUtility math.\n' > README.md
    git add README.md
    GIT_AUTHOR_NAME=alice GIT_AUTHOR_EMAIL=a@a git commit -q -m "Add README"
    # capture truth for the assertions
    git log -S'a + b + 1' --format=%H | tail -1 > "$WORK/expected_sha"
  )
  BUG_SHA="$(cat "$WORK/expected_sha")"
}
teardown() { rm -rf "$WORK"; }

@test "answer.txt holds the SHA that introduced the bug" {
  bash "$SOL" "$REPO" >/dev/null
  [ -f "$REPO/answer.txt" ]
  run cat "$REPO/answer.txt"
  printf '%s' "$output" | grep -qx "$BUG_SHA"
}

@test "culprit.txt names the author of the buggy commit (mallory)" {
  bash "$SOL" "$REPO" >/dev/null
  [ -f "$REPO/culprit.txt" ]
  run cat "$REPO/culprit.txt"
  printf '%s' "$output" | grep -qx "mallory"
}
