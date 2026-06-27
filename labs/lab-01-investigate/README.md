# Lab 01 — Investigate an Existing Repository

**Goal:** orient yourself in a multi-author repo and attribute a planted bug using read-only history tools.

## What you do
Complete [`solution.sh`](solution.sh). It takes a repo path. The history contains one
planted bug — a commit changed `calc.py`'s `add()` from `return a + b` to `return a + b + 1`.

1. Find the commit that **introduced** the bug and write its full 40-char SHA to `answer.txt`.
2. Write that commit's **author name** to `culprit.txt`.

Use `git log -S'<string>'` (the "pickaxe"), `git show`, `git blame`, `git diff` — all read-only.

```bash
npx bats labs/lab-01-investigate/tests
# or everything: npm test
```

## Definition of done
- `npm test` for this lab is green; `npm run check` (shell syntax) is clean.
- In your LMS notebook: paste the `git log -S` output and explain how `-S` differs from `git blame`.

## Submit
Commit and push. The autograder scores it automatically.
