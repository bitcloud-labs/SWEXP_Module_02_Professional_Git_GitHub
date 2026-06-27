# Lab 03 — Branching

**Lesson:** 03 · **Goal:** develop on a feature branch; keep `main` untouched; survive detached HEAD.

## Goal
Create and work on a properly named feature branch, prove `main` is unaffected, and intentionally enter and escape a detached-HEAD state.

## Setup
```bash
mkdir -p /tmp/swexp-l03 && cd /tmp/swexp-l03
rm -rf repo && mkdir repo && cd repo
git init -q
printf "def export_csv(rows):\n    return 'csv'\n" > export.py
git add export.py && git commit -q -m "Add CSV export"
echo "repo ready on main (cd /tmp/swexp-l03/repo)"
```

## Tasks
1. **Branch and switch:**
   ```bash
   git switch -c feature/json-export
   git branch            # confirm * is on feature/json-export
   ```
2. **Build the feature as ≥3 commits** (add a function, then tests, then docs), e.g.:
   ```bash
   printf "\ndef export_json(rows):\n    import json; return json.dumps(rows)\n" >> export.py
   git add export.py && git commit -q -m "Add JSON export function"
   echo "test_json: TODO" > tests.txt && git add tests.txt && git commit -q -m "Add JSON export test stub"
   echo "JSON export documented" > README.md && git add README.md && git commit -q -m "Document JSON export"
   ```
3. **Prove main is untouched:**
   ```bash
   git switch main
   grep export_json export.py    # should find NOTHING on main
   ls                            # tests.txt / README.md absent on main
   git switch feature/json-export
   ```
4. **Visualize:** `git log --oneline --graph --all --decorate` — locate `main`, your branch, and `HEAD`.
5. **Detached HEAD on purpose:** `git switch --detach HEAD~1`, read the warning, make a commit, then *rescue* it:
   ```bash
   git switch -c rescue/experiment   # saves the otherwise-orphaned commit
   git log --oneline -1
   ```

## Deliverable
`git log --oneline --graph --all` output, proof that `main` lacks the feature, and a 3–4 sentence explanation in your words of "a branch is a movable pointer" and why the team never develops on `main`.

## Cleanup
```bash
rm -rf /tmp/swexp-l03
```

## Check
`../solutions/lab-03-solution.md`.
