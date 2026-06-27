# Lab 05 — Undo & Recover

**Lesson:** 05 · **Goal:** restore, unstage, revert (shared), reset modes (local only).

## Goal
Practice every safe undo and learn the revert-vs-reset rule by doing.

## Setup
```bash
mkdir -p /tmp/swexp-l05 && cd /tmp/swexp-l05
rm -rf repo && mkdir repo && cd repo && git init -q
echo "v1" > app.txt && git add app.txt && git commit -q -m "Add app v1"
echo "good feature" >> app.txt && git add app.txt && git commit -q -m "Add good feature"
echo "BROKEN change" >> app.txt && git add app.txt && git commit -q -m "Add broken change"
echo "repo ready: HEAD is a 'broken' commit on top of good history."
```

## Tasks
1. **Discard working-tree changes:** edit `app.txt`, then `git restore app.txt`; confirm the edit is gone.
2. **Unstage:** edit + `git add app.txt`, then `git restore --staged app.txt`; confirm the change is unstaged but still in the working tree.
3. **Revert the broken commit (treat as SHARED):**
   ```bash
   git revert HEAD --no-edit
   git log --oneline      # a NEW commit that undoes the broken one; history preserved
   ```
4. **Reset modes (LOCAL-ONLY branch):** make a scratch branch and observe each mode:
   ```bash
   git switch -c scratch
   echo "x" >> app.txt && git add app.txt && git commit -q -m "scratch commit"
   git reset --soft HEAD~1 && git status   # commit undone; change STAGED
   git commit -q -m "redo" 
   git reset --mixed HEAD~1 && git status  # commit undone; change UNSTAGED, kept
   git add app.txt && git commit -q -m "redo2"
   git reset --hard HEAD~1 && git status   # commit undone; change DISCARDED (clean)
   ```
   Record exactly what each mode did to: branch pointer, staging area, working tree.
5. **Stretch:** create a merge, then `git revert -m 1 <merge-sha>`; note why `-m` is required.

## Deliverable
Before/after `git log`/`status` for each operation, plus a short decision guide: given "shared vs local" and "how much to keep," which command and why. State the revert-vs-reset rule in your own words.

## Cleanup
```bash
rm -rf /tmp/swexp-l05
```

## Check
`../solutions/lab-05-solution.md`.
