#!/usr/bin/env bash
# Lab 05 — Undo & recover. See README.md.
# Usage: ./solution.sh <repo>
# HEAD is a "broken" commit (it appended a line "BROKEN change" to app.txt) on top of
# good history. Treat this branch as SHARED: undo it with a NEW commit (revert), so
# history is preserved — never rewrite shared history.
set -euo pipefail
repo="${1:?usage: solution.sh <repo>}"
cd "$repo"

# TODO: revert the broken HEAD commit. This must create a NEW commit that undoes it,
#       leaving the broken commit in history (do NOT use reset on shared history).
#       After this, app.txt must no longer contain the "BROKEN change" line.
#       hint: git revert HEAD --no-edit
