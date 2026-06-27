# Lab 11 — Investigate a Failed CI Pipeline

**Lesson:** 11 · **Goal:** read a failing pipeline, find the real cause, fix it (don't bypass), go green.

## Goal
Diagnose a seeded CI failure (a failing test AND a lint error), fix both root causes, and make the required check pass legitimately.

## Setup — a project with a CI workflow and two seeded failures
```bash
mkdir -p /tmp/swexp-l11 && cd /tmp/swexp-l11
cat > gen.sh <<'GEN'
#!/usr/bin/env bash
set -e
rm -rf repo && mkdir repo && cd repo && git init -q
mkdir -p .github/workflows
cat > .github/workflows/ci.yml <<'YML'
name: CI
on: [push, pull_request]
jobs:
  test:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v4
      - uses: actions/setup-python@v5
        with: { python-version: "3.12" }
      - run: pip install pytest ruff
      - run: ruff check .
      - run: pytest -q
YML
# code with a BUG (off-by-one) and a LINT issue (unused import)
cat > calc.py <<'PY'
import os
def add(a, b):
    return a + b + 1
PY
cat > test_calc.py <<'PY'
from calc import add
def test_add():
    assert add(2, 3) == 5
PY
cat > local_ci.sh <<'SH'
#!/usr/bin/env bash
# Offline mirror of the CI workflow steps.
set -e
echo "== ruff ==" ; ruff check . || { echo "LINT FAILED"; exit 1; }
echo "== pytest ==" ; pytest -q || { echo "TESTS FAILED"; exit 1; }
echo "ALL GREEN"
SH
chmod +x local_ci.sh
git add -A && git commit -q -m "Add calc + CI (currently red)"
echo "repo ready (cd repo). CI is RED: one failing test + one lint error."
GEN
bash gen.sh && cd repo
```

## Part A — GitHub Actions (preferred)
Push to your GitHub repo and open a PR; the workflow runs automatically.
1. Open the failed run → failed job → expand the failed step. Read the **first** error, not the last.
2. There are two distinct failures: a **lint** error (`ruff`) and a **test** failure (`pytest`). Identify each step and its first error line.

## Part B — Offline (local mirror)
No GitHub Actions? Run the same checks locally:
```bash
pip install pytest ruff --break-system-packages -q   # if not present
./local_ci.sh        # reproduces the pipeline failures locally
```

## Tasks
1. **Diagnose:** name the failing step, the failure type, and the first error line for each of the two failures.
2. **Fix the root causes** (not the symptoms): correct the off-by-one in `add()`; remove the unused `import os`. Do **not** delete the test or disable ruff.
3. **Verify green:** re-run (`./local_ci.sh` or push) until both checks pass.
4. Reproduce one failure locally that you first saw in CI, to feel the "clean runner" point.

## Deliverable
The workflow file, the original failing output with the first error highlighted, your fix commits, and the passing result — plus a paragraph on what this CI protects `main` against and why bypassing a check is the wrong move.

## Cleanup
```bash
rm -rf /tmp/swexp-l11
```

## Check
`../solutions/lab-11-solution.md`.
