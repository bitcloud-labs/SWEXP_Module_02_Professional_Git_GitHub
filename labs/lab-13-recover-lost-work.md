# Lab 13 — Recover the Lost Work

**Lesson:** 13 · **Goal:** find and restore "lost" commits with `git reflog`; cherry-pick a single commit.

## Goal
Reproduce a scary "I destroyed my commits" situation and recover the work three ways, proving it matches the original.

## Setup — make commits, then "lose" them
```bash
mkdir -p /tmp/swexp-l13 && cd /tmp/swexp-l13
cat > gen.sh <<'GEN'
#!/usr/bin/env bash
set -e
rm -rf repo && mkdir repo && cd repo && git init -q
echo "base" > app.txt && git add app.txt && git commit -q -m "Base"
echo "feature one" >> app.txt && git add app.txt && git commit -q -m "Add feature one"
echo "feature two" >> app.txt && git add app.txt && git commit -q -m "Add feature two"
echo "feature three" >> app.txt && git add app.txt && git commit -q -m "Add feature three"
# DISASTER: a bad hard reset throws away the last three commits
git reset --hard HEAD~3
echo "Three commits appear GONE (git log shows only Base). They are recoverable. cd repo"
GEN
bash gen.sh && cd repo
git --no-pager log --oneline     # only "Base" is visible
```

## Tasks
1. **Don't panic — look:**
   ```bash
   git reflog        # every position HEAD held; find the SHA of "Add feature three"
   ```
2. **Recover non-destructively (preferred):**
   ```bash
   git switch -c recovered <sha-of-feature-three>
   git log --oneline    # all three commits are back on this branch
   diff <(git show recovered:app.txt) <(echo -e "base\nfeature one\nfeature two\nfeature three")  # prove content matches
   ```
3. **Recover by reset (when you're sure):** on a throwaway branch, `git reset --hard <sha>` and confirm.
4. **Cherry-pick one commit:** create a fresh branch from `Base` and `git cherry-pick <sha-of-feature-two>` — pull just that one change across.
5. Note what is genuinely unrecoverable (uncommitted, unstashed changes blown away by `reset --hard`).

## Deliverable
Your `git reflog` excerpt with the identified SHA, proof the recovered branch matches the original content, and a **recovery runbook**: symptom → don't panic → `git reflog` → identify SHA → restore (branch-first) → verify.

## Cleanup
```bash
rm -rf /tmp/swexp-l13
```

## Check
`../solutions/lab-13-solution.md`.
