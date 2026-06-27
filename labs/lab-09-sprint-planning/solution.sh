#!/usr/bin/env bash
# Lab 09 — Plan the sprint (offline, file-based). See README.md.
# Usage: ./solution.sh <dir>
# Decompose the epic "make exports configurable" into well-formed, tracked issues — as files,
# so the planning discipline is checkable without a live GitHub board.
set -euo pipefail
dir="${1:?usage: solution.sh <dir>}"
cd "$dir"

# TODO 1: create an issues/ directory with AT LEAST 4 issue files named issue-1.md .. issue-N.md.
#         Each issue file MUST contain these four section headers (exactly), each followed by content:
#             # Title:        <an outcome-oriented title>
#             ## Context      <why this matters>
#             ## Acceptance Criteria
#                             <a bullet list of checkable criteria, lines starting with "- ">
#             ## Labels:      <e.g. type:feature, priority:high>
#         A good decomposition of "make exports configurable":
#           1. Add a --format flag accepting csv|json
#           2. Validate unknown format with a helpful error + non-zero exit
#           3. Document the default format in the README
#           4. Add tests for both formats
#         hint (per file):
#           mkdir -p issues
#           cat > issues/issue-1.md <<'EOF'
#           # Title: Add --format flag accepting csv|json
#           ## Context
#           Users need to choose the export format at run time.
#           ## Acceptance Criteria
#           - --format csv produces CSV
#           - --format json produces JSON
#           ## Labels: type:feature, priority:high
#           EOF

# TODO 2: create a SPRINT.md milestone file that lists each issue by its title (one per line),
#         grouping them under a "## Sprint 1" heading.
