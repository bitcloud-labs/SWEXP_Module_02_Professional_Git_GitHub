#!/usr/bin/env bash
# Lab 03 — Branching. See README.md.
# Usage: ./solution.sh <repo>
# The repo is on main with one commit (export.py). Develop a feature on a branch;
# never touch main.
set -euo pipefail
repo="${1:?usage: solution.sh <repo>}"
cd "$repo"

# TODO 1: create and switch to a branch named exactly:  feature/json-export
#         hint: git switch -c feature/json-export

# TODO 2: on that branch, add an export_json function to export.py and commit it
#         with subject "Add JSON export function".
#         hint: printf '\ndef export_json(rows):\n    import json\n    return json.dumps(rows)\n' >> export.py
#               git add export.py
#               git commit -m "Add JSON export function"

# Do NOT switch back to main or commit anything to main. main must stay exactly as it was.
