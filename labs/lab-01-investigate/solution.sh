#!/usr/bin/env bash
# Lab 01 — Investigate an existing repository. See README.md.
# Usage: ./solution.sh <repo>
# The repo's history contains one planted bug: a commit changed calc.py's add()
# from "a + b" to "a + b + 1". Use read-only history tools to attribute it.
set -euo pipefail
repo="${1:?usage: solution.sh <repo>}"
cd "$repo"

# TODO 1: find the commit that INTRODUCED the broken line `return a + b + 1`
#         and write its full 40-char SHA (alone, no extra text) to ./answer.txt
#         hint: git log -S'a + b + 1' --oneline    (the "pickaxe" finds it)
#               git log -S'a + b + 1' --format=%H | tail -1  > answer.txt

# TODO 2: write the AUTHOR NAME of that buggy commit to ./culprit.txt
#         hint: git show -s --format=%an <sha> > culprit.txt
