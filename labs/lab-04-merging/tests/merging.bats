setup() {
  LAB_DIR="$(cd "$(dirname "$BATS_TEST_FILENAME")/.." && pwd)"
  SOL="$LAB_DIR/solution.sh"
  export GIT_AUTHOR_NAME=t GIT_AUTHOR_EMAIL=t@t GIT_COMMITTER_NAME=t GIT_COMMITTER_EMAIL=t@t
  WORK="$(mktemp -d)"
  REPO="$WORK/repo"
  mkdir -p "$REPO"; ( cd "$REPO"
    git init -q -b main
    printf 'title: Forge\nstatus: draft\n' > meta.yaml
    git add meta.yaml; git commit -q -m "Initial meta"
    git switch -q -c feature/set-published
    printf 'title: Forge\nstatus: published\n' > meta.yaml
    git add meta.yaml; git commit -q -m "Mark published"
    git switch -q main
    printf 'title: Forge\nstatus: review\n' > meta.yaml
    git add meta.yaml; git commit -q -m "Mark in review"
  )
}
teardown() { rm -rf "$WORK"; }

@test "HEAD is a merge commit (two parents)" {
  bash "$SOL" "$REPO" >/dev/null
  run git -C "$REPO" rev-list --parents -n1 HEAD
  # "<merge> <parent1> <parent2>" => 3 fields
  set -- $output
  [ "$#" -eq 3 ]
}

@test "meta.yaml resolved to status: published" {
  bash "$SOL" "$REPO" >/dev/null
  run git -C "$REPO" show HEAD:meta.yaml
  echo "$output" | grep -qx 'status: published'
}

@test "no conflict markers remain in meta.yaml" {
  bash "$SOL" "$REPO" >/dev/null
  run git -C "$REPO" show HEAD:meta.yaml
  ! echo "$output" | grep -Eq '^(<<<<<<<|=======|>>>>>>>)'
}

@test "tree is clean (merge fully committed, not mid-conflict)" {
  bash "$SOL" "$REPO" >/dev/null
  run git -C "$REPO" status --porcelain
  [ -z "$output" ]
  [ ! -f "$REPO/.git/MERGE_HEAD" ]
}
