setup() {
  LAB_DIR="$(cd "$(dirname "$BATS_TEST_FILENAME")/.." && pwd)"
  SOL="$LAB_DIR/solution.sh"
  export GIT_AUTHOR_NAME=t GIT_AUTHOR_EMAIL=t@t GIT_COMMITTER_NAME=t GIT_COMMITTER_EMAIL=t@t
  WORK="$(mktemp -d)"
  REPO="$WORK/repo"
  mkdir -p "$REPO"; ( cd "$REPO"
    git init -q -b main
    printf '# Export feature\n' > README.md; git add README.md; git commit -q -m "Add README"
    git switch -q -c feature/export
    printf 'def export(): pass\n' > export.py; git add export.py; git commit -q -m "wip"
    printf "def export(): return 'csv'\n" > export.py; git add export.py; git commit -q -m "wip2"
    printf "print('DEBUG')\n" >> export.py; git add export.py; git commit -q -m "oops debug print"
    printf '# json support\n' >> export.py; git add export.py; git commit -q -m "add jsonn"
    printf 'test: ok\n' > tests.txt; git add tests.txt; git commit -q -m "tests"
  )
}
teardown() { rm -rf "$WORK"; }

@test "feature/export has exactly 3 commits on top of main" {
  bash "$SOL" "$REPO" >/dev/null
  run git -C "$REPO" rev-list --count main..feature/export
  [ "$output" -eq 3 ]
}

@test "the clean commit subjects are present and the messy ones are gone" {
  bash "$SOL" "$REPO" >/dev/null
  subs="$(git -C "$REPO" log --format=%s main..feature/export)"
  echo "$subs" | grep -qx 'Add export function'
  echo "$subs" | grep -qx 'Add JSON support'
  echo "$subs" | grep -qx 'tests'
  ! echo "$subs" | grep -qiE '^wip'
  ! echo "$subs" | grep -qi 'debug'
  ! echo "$subs" | grep -qx 'add jsonn'
}

@test "the stray DEBUG print is gone from export.py" {
  bash "$SOL" "$REPO" >/dev/null
  run git -C "$REPO" show feature/export:export.py
  ! echo "$output" | grep -q 'DEBUG'
}

@test "export.py keeps the real content (csv export + json support)" {
  bash "$SOL" "$REPO" >/dev/null
  run git -C "$REPO" show feature/export:export.py
  echo "$output" | grep -q "return 'csv'"
  echo "$output" | grep -q '# json support'
}

@test "tests.txt survived the rewrite" {
  bash "$SOL" "$REPO" >/dev/null
  run git -C "$REPO" show feature/export:tests.txt
  [ "$status" -eq 0 ]
}
