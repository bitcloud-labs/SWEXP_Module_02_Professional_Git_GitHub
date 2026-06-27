#!/usr/bin/env bash
# Lab 12 — Rewrite history professionally. See README.md.
# Usage: ./solution.sh <repo>
# Branch feature/export has 5 messy, NEVER-pushed commits on top of "Add README" (on main):
#   wip / wip2 / oops debug print / add jsonn (typo) / tests
# Curate them into clean history. This is local-only history — safe to rewrite.
#
# Target end state of feature/export (after the README base commit), in order:
#   1. "Add export function"   (the two wip commits squashed; export.py ends as: def export(): return 'csv')
#   2. "Add JSON support"      (the "# json support" line; the typo'd message reworded)
#   3. "tests"                 (tests.txt)
# AND: the stray  print('DEBUG')  line must be GONE from export.py.
set -euo pipefail
repo="${1:?usage: solution.sh <repo>}"
cd "$repo"
git switch -q feature/export

# TODO: produce the clean target history above. You may use `git rebase -i`
#       (with GIT_SEQUENCE_EDITOR / GIT_EDITOR set non-interactively) OR reset back to the
#       base and re-commit cleanly — your choice, as long as the END STATE matches.
#
# A straightforward reset-and-recommit recipe:
#   git reset -q --mixed main          # drop the messy commits; keep the working tree, unstage all
#   # rebuild export.py WITHOUT the DEBUG line, then make the three clean commits:
#   printf "def export(): return 'csv'\n" > export.py
#   git add export.py && git commit -q -m "Add export function"
#   printf "# json support\n" >> export.py
#   git add export.py && git commit -q -m "Add JSON support"
#   git add tests.txt && git commit -q -m "tests"
