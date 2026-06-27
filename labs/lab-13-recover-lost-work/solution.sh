#!/usr/bin/env bash
# Lab 13 — Recover the lost work. See README.md.
# Usage: ./solution.sh <repo>
# A bad `git reset --hard HEAD~3` threw away three commits (feature one/two/three).
# git log shows only "Base" — but the commits are NOT gone; the reflog still points at them.
# Recover them non-destructively onto a NEW branch called  recovered.
set -euo pipefail
repo="${1:?usage: solution.sh <repo>}"
cd "$repo"

# TODO: find the orphaned tip ("Add feature three") in the reflog and create a branch
#       named  recovered  pointing at it, WITHOUT moving or disturbing main.
#       hint: sha="$(git reflog --format='%H %gs' | awk '/Add feature three/{print $1; exit}')"
#             # or grab the commit just before the reset:  git rev-parse 'HEAD@{1}'
#             git branch recovered "$sha"
