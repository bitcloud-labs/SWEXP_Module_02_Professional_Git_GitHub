#!/usr/bin/env bash
# Lab 11 — Investigate a failed CI pipeline. See README.md.
# Usage: ./solution.sh <repo>
# CI is RED for two reasons in calc.py:
#   1. a TEST failure: add() has an off-by-one  (return a + b + 1)  — should be a + b
#   2. a LINT failure: `import os` is unused
# Fix BOTH root causes. Do not delete the test or disable the linter.
set -euo pipefail
repo="${1:?usage: solution.sh <repo>}"
cd "$repo"

# TODO 1: fix the off-by-one so add(a, b) returns a + b.

# TODO 2: remove the unused `import os` line.

# After your edits calc.py should define add() returning exactly a + b, with no `import os`.
# hint: rewrite the file:
#   printf 'def add(a, b):\n    return a + b\n' > calc.py
