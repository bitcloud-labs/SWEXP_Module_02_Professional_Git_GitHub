#!/usr/bin/env bash
# Lab 07 — Synchronize with the team. See README.md.
# Usage: ./solution.sh <clone>
# <clone> is your working clone. You have ONE local commit on main that is not on the
# remote. Meanwhile a teammate already pushed a DIFFERENT commit to origin/main, so a
# plain `git push` would be REJECTED (non-fast-forward). Integrate the remote work first,
# then push.
set -euo pipefail
clone="${1:?usage: solution.sh <clone>}"
cd "$clone"

# TODO 1: fetch the latest from origin.
#         hint: git fetch origin

# TODO 2: integrate origin/main into your local main so your branch contains BOTH the
#         teammate's commit and your own commit. (A merge is fine for this lab.)
#         hint: git merge origin/main --no-edit
#               (A merge commit is expected — the histories diverged.)

# TODO 3: push your now-fast-forwardable main to origin.
#         hint: git push origin main
