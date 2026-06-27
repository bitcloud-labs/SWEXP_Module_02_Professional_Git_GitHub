#!/usr/bin/env bash
# Lab 16 — Release day. See README.md.
# Usage: ./solution.sh <repo>
# Tags v1.0.0 and v1.1.0 exist. main has one unreleased WIP commit after v1.1.0.
# Cut a MINOR release, write a changelog, then ship a hotfix from the SHIPPED v1.1.0 tag
# (not tip-of-main) and merge it forward.
set -euo pipefail
repo="${1:?usage: solution.sh <repo>}"
cd "$repo"
git switch -q main

# TODO 1: cut v1.2.0 as an ANNOTATED tag on the current main tip (the WIP is the new feature).
#         hint: git tag -a v1.2.0 -m "Release 1.2.0: JSON export"

# TODO 2: write a CHANGELOG.md (Keep-a-Changelog style, newest first) and commit it on main.
#         hint:
#           cat > CHANGELOG.md <<'MD'
#           # Changelog
#
#           ## [1.2.0]
#           ### Added
#           - JSON export
#           MD
#           git add CHANGELOG.md && git commit -q -m "Add changelog for 1.2.0"

# TODO 3: ship a hotfix from the v1.1.0 TAG (a prod bug on the shipped line), then tag v1.1.1.
#         The hotfix branch must contain ONLY the fix relative to v1.1.0. Put the fix in its own
#         file (csv_fix.txt) so it cherry-picks forward cleanly.
#         hint:
#           git switch -q -c hotfix/1.1.1 v1.1.0
#           printf 'correct CSV escaping\n' > csv_fix.txt
#           git add csv_fix.txt && git commit -q -m "Fix CSV escaping"
#           git tag -a v1.1.1 -m "Hotfix 1.1.1: correct CSV escaping"

# TODO 4: merge the fix FORWARD into main so it isn't lost (cherry-pick is fine).
#         hint: fix="$(git rev-parse hotfix/1.1.1)"
#               git switch -q main
#               git cherry-pick "$fix"
