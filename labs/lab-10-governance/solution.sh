#!/usr/bin/env bash
# Lab 10 — Protect the production branch (offline core). See README.md.
# Usage: ./solution.sh <repo>
# On GitHub you'd click "branch protection". Here you build the same CONCEPTS as files you can
# grade: a CODEOWNERS routing file, and a server-side pre-receive hook that blocks direct
# pushes to main.
set -euo pipefail
repo="${1:?usage: solution.sh <repo>}"
cd "$repo"

# TODO 1: create .github/CODEOWNERS that routes review of sensitive paths to an owner.
#         It MUST contain a rule for the billing path and a rule for YAML files:
#             /billing/**   @platform-team
#             *.yml         @platform-team
#         hint: mkdir -p .github
#               printf '/billing/**   @platform-team\n*.yml         @platform-team\n' > .github/CODEOWNERS

# TODO 2: create an EXECUTABLE hook at hooks/pre-receive that rejects pushes to refs/heads/main
#         (exit 1 with a policy message) but allows any other ref (exit 0).
#         The hook reads lines "<old> <new> <ref>" on stdin (standard pre-receive contract).
#         hint:
#           mkdir -p hooks
#           cat > hooks/pre-receive <<'HOOK'
#           #!/usr/bin/env bash
#           while read -r old new ref; do
#             if [ "$ref" = "refs/heads/main" ]; then
#               echo "POLICY: direct pushes to main are blocked. Open a PR." >&2
#               exit 1
#             fi
#           done
#           HOOK
#           chmod +x hooks/pre-receive
