#!/usr/bin/env bash
# Capstone — FORGE-9000: run a complete Sprint 1 (autogradable local core). See README.md.
# Usage: ./solution.sh <repo>
# This ties together the module: structure, governance, clean feature work on a branch,
# keeping secrets out of history, and a SemVer release. The live-GitHub parts (real PRs,
# branch protection, CI) are completed in your LMS notebook; this core proves the git craft.
set -euo pipefail
repo="${1:?usage: solution.sh <repo>}"
cd "$repo"   # an empty, already-initialized git repo on branch main

# TODO 1 — Structure & governance:
#   - create src/ and tests/ directories (with a tracked file each is fine)
#   - write README.md describing the export tool
#   - write .gitignore that ignores  secrets.env  and  build/
#   - write .github/CODEOWNERS routing  *.yml  to  @platform-team
#   Stage these and commit on main with subject:  Initialize Forge export project
#   hint:
#     mkdir -p src tests .github
#     printf 'def export_csv(rows):\n    return "csv"\n' > src/export.py
#     printf 'test: TODO\n' > tests/test_export.py
#     printf '# Forge Export Tool\nConfigurable data-export service.\n' > README.md
#     printf 'secrets.env\nbuild/\n' > .gitignore
#     printf '*.yml   @platform-team\n' > .github/CODEOWNERS
#     git add -A && git commit -m "Initialize Forge export project"

# TODO 2 — Secret hygiene:
#   - create secrets.env containing a fake key  (it must NEVER be tracked)
#   hint: printf 'API_KEY=sk-fake-do-not-commit\n' > secrets.env   # gitignored, not added

# TODO 3 — Feature work on a branch (never on main):
#   - create branch  feature/json-export
#   - add a JSON export function in src/export.py and commit with subject:  Add JSON export
#   hint:
#     git switch -c feature/json-export
#     printf '\ndef export_json(rows):\n    import json\n    return json.dumps(rows)\n' >> src/export.py
#     git add src/export.py && git commit -m "Add JSON export"

# TODO 4 — Integrate the feature back to main (merge), then release:
#   - merge feature/json-export into main
#   - cut an ANNOTATED tag  v1.0.0  on main
#   hint:
#     git switch main
#     git merge --no-edit feature/json-export
#     git tag -a v1.0.0 -m "Release 1.0.0: csv + json export"
