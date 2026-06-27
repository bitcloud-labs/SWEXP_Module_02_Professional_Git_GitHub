# Lab 12 — Rewrite History Professionally

**Lesson:** 12 · **Goal:** curate a messy *local-only* branch into clean commits via interactive rebase — safely.

## Goal
Squash WIP commits, reword unclear messages, drop a debug commit, and reorder for logical flow, then recover from an aborted rebase. **Local history only.**

## Setup — a deliberately messy branch
```bash
mkdir -p /tmp/swexp-l12 && cd /tmp/swexp-l12
cat > gen.sh <<'GEN'
#!/usr/bin/env bash
set -e
rm -rf repo && mkdir repo && cd repo && git init -q
echo "# Export feature" > README.md && git add README.md && git commit -q -m "Add README"
git switch -q -c feature/export
echo "def export(): pass" > export.py && git add export.py && git commit -q -m "wip"
echo "def export(): return 'csv'" > export.py && git add export.py && git commit -q -m "wip2"
echo "print('DEBUG')" >> export.py && git add export.py && git commit -q -m "oops debug print"
echo "# json support" >> export.py && git add export.py && git commit -q -m "add jsonn"   # typo in msg
echo "test: ok" > tests.txt && git add tests.txt && git commit -q -m "tests"
echo "Branch feature/export has 5 messy commits (NEVER pushed). cd repo"
GEN
bash gen.sh && cd repo
git --no-pager log --oneline
```

## Tasks
1. **Plan first.** Record the current `git log --oneline` and the tip SHA. Decide your target: e.g. squash the two `wip`s into one "Add export function", drop the debug commit, reword "add jsonn" → "Add JSON support", keep "tests".
2. **Interactive rebase** over the branch commits:
   ```bash
   GIT_SEQUENCE_EDITOR=: git rebase -i HEAD~5   # opens the todo; edit per your plan
   ```
   (Use your real editor; replace `pick` with `squash`/`fixup`/`reword`/`drop` and reorder lines as needed. The first commit must stay `pick`.)
3. **Remove the debug line** if it survived (during an `edit`/`squash` stop) so the result actually works.
4. **Verify:** `git log --oneline` is now clean and logical; the code has no stray `DEBUG` print.
5. **Recovery drill:** start another `rebase -i`, make a mess, then `git rebase --abort` and confirm you're back. Then find your pre-rebase tip with `git reflog` and explain how you'd restore it.

## Deliverable
Before/after `git log --oneline`, a note on each rebase action and why, and the cardinal rule in your own words (only rewrite un-shared history; rewriting changes every SHA from that point on).

## Cleanup
```bash
rm -rf /tmp/swexp-l12
```

## Check
`../solutions/lab-12-solution.md`.
