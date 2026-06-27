#!/usr/bin/env bash
# Lab 14 — Respond to a repository security incident. See README.md.
# Usage: ./solution.sh <repo>
# A FAKE AWS key (AKIAFAKEFAKEFAKE1234) was committed in config.env across several commits.
# Respond in the correct order: rotate FIRST (simulated/documented), then scrub history,
# then prevent recurrence. This script handles the technical containment.
#
# In a real incident you ROTATE the credential first (revoke + reissue in the provider console),
# because scrubbing history does NOT un-leak what was already pushed. Document that step.
set -euo pipefail
repo="${1:?usage: solution.sh <repo>}"
cd "$repo"

# TODO 1: scrub the secret from ALL history so the pickaxe finds ZERO matches.
#         Removing the leaked file from every commit is the cleanest approach.
#         Built-in option (no extra install required):
#           git filter-branch --force --index-filter \
#             'git rm --cached --ignore-unmatch config.env' \
#             --prune-empty --tag-name-filter cat -- --all
#         (git-filter-repo is preferred in real life; filter-branch works everywhere.)

# TODO 2: prevent recurrence — ignore the file going forward.
#         hint: printf 'config.env\n' >> .gitignore
#               git add .gitignore && git commit -q -m "Ignore secrets config"

# TODO 3: add an EXECUTABLE pre-commit hook at .git/hooks/pre-commit that BLOCKS a staged AWS
#         key pattern (AKIA followed by 16 uppercase/alnum chars).
#         hint:
#           cat > .git/hooks/pre-commit <<'HOOK'
#           #!/usr/bin/env bash
#           if git diff --cached | grep -Eq 'AKIA[A-Z0-9]{16}'; then
#             echo "BLOCKED: possible AWS key in staged changes." >&2
#             exit 1
#           fi
#           HOOK
#           chmod +x .git/hooks/pre-commit
