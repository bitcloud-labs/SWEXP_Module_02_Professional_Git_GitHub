#!/usr/bin/env bash
# Lab 04 — Merging & conflict resolution. See README.md.
# Usage: ./solution.sh <repo>
# The repo is on main. main set "status: review"; branch feature/set-published set
# "status: published". Merging will CONFLICT on meta.yaml. Resolve it so the final
# state is "status: published", with NO conflict markers left behind.
set -euo pipefail
repo="${1:?usage: solution.sh <repo>}"
cd "$repo"

# TODO 1: merge feature/set-published into main. It will conflict on meta.yaml.
#         hint: git merge --no-edit feature/set-published   # exits non-zero on conflict; that's expected
#               (wrap in `|| true` so the script continues to the resolution step)

# TODO 2: resolve meta.yaml so it contains the intended final state:
#             title: Forge
#             status: published
#         with NO <<<<<<<, =======, or >>>>>>> markers anywhere.
#         hint: printf 'title: Forge\nstatus: published\n' > meta.yaml

# TODO 3: stage the resolved file and complete the merge commit.
#         hint: git add meta.yaml
#               git commit --no-edit
