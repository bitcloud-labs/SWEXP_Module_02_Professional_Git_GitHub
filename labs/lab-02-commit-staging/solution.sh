#!/usr/bin/env bash
# Lab 02 — Commit & staging craft. See README.md.
# Usage: ./solution.sh <repo>
# The repo (on main) has: export.py + config.yaml (track these),
# secrets.env (a secret) and build/out.bin (a generated artifact) — keep these OUT of history.
set -euo pipefail
repo="${1:?usage: solution.sh <repo>}"
cd "$repo"

# TODO 1: write a .gitignore so secrets.env, the build/ directory, and __pycache__/ are ignored.
#         hint: printf 'secrets.env\nbuild/\n__pycache__/\n' > .gitignore

# TODO 2: stage ONLY export.py, config.yaml and .gitignore (NOT the secret or the artifact),
#         then commit with EXACTLY this subject line:
#             Add export skeleton and config
#         hint: git add export.py config.yaml .gitignore
#               git commit -m "Add export skeleton and config"
