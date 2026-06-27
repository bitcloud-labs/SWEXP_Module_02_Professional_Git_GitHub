# Lab 11 — Investigate a Failed CI Pipeline

**Goal:** read a red pipeline, find the real causes, and fix them (don't bypass the checks).

## What you do
Complete [`solution.sh`](solution.sh). It takes a repo path (copied from `fixtures/`). CI is red
for two reasons in `calc.py`:

1. a **test** failure — `add()` has an off-by-one (`return a + b + 1`); it should be `a + b`.
2. a **lint** failure — `import os` is unused.

Fix **both** root causes. Do not delete the test or disable the linter.

```bash
npx bats labs/lab-11-ci-debug/tests
```

## Definition of done
- `npm test` for this lab is green; `npm run check` is clean.
- In your LMS notebook: open the failed run, read the **first** error (not the last), and write a
  paragraph on what this CI protects `main` against and why bypassing a check is the wrong move.

## Submit
Commit and push. The autograder scores it automatically.
