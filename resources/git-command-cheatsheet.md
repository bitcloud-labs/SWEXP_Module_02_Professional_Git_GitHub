# Git Command Cheatsheet (by lesson)

> Prefer `git switch`/`git restore` over the older `git checkout`. Disable the pager for scripts with `git --no-pager ...` or `GIT_PAGER=cat`. Pass `HEAD` to `git shortlog -sn HEAD` so it reads the branch.

## L0 — Setup & model
| Command | Does |
|---------|------|
| `git init` | start a repo |
| `git config --global user.name/.email` | set identity |
| `git status` | what's untracked / staged / committed |
| `git cat-file -p HEAD` | inspect a commit object |

## L1 — Investigate
| Command | Does |
|---------|------|
| `git log --oneline --graph --decorate` | shaped history |
| `git show <ref>` | one commit's metadata + diff |
| `git blame <file>` | per-line last-change attribution |
| `git diff [--staged] [A B]` | compare states |
| `git shortlog -sn HEAD` | commits per author |
| `git log -S"text"` | pickaxe: commits that changed a string |

## L2 — Commit & stage
| Command | Does |
|---------|------|
| `git add [-p] <file>` | stage (interactively) |
| `git restore --staged <file>` | unstage |
| `git commit -m "..."` | record a snapshot |
| `git commit --amend` | edit the last (un-shared) commit |

## L3 — Branch
| Command | Does |
|---------|------|
| `git switch -c <name>` | create + switch |
| `git switch <name>` | switch |
| `git branch [-d/-D] <name>` | list / delete |

## L4 — Merge
| Command | Does |
|---------|------|
| `git merge <branch>` | merge (FF or merge commit) |
| `git merge --no-ff <branch>` | force a merge commit |
| `git merge --abort` | bail out of a conflicted merge |

## L5 — Undo
| Command | Does |
|---------|------|
| `git restore <file>` | discard working-tree change |
| `git revert <sha>` | safe undo (new commit) — for shared |
| `git reset --soft/--mixed/--hard <ref>` | move branch ptr — local only |

## L6–L7 — Remotes & sync
| Command | Does |
|---------|------|
| `git remote add origin <url>` / `git remote -v` | configure / inspect |
| `git push -u origin <branch>` | push + set tracking |
| `git fetch` | update tracking branches only |
| `git pull --rebase` / `--no-rebase` | integrate (linear / merge) |
| `git push --force-with-lease` | safer force (own branch only) |

## L8–L9 — PRs & planning
| Command / action | Does |
|---------|------|
| `git push -u origin feature/...` | publish a branch for a PR |
| `git request-pull main origin <branch>` | offline PR summary |
| PR keyword `Closes #n` | auto-close the issue on merge |

## L10–L11 — Governance & CI
| Command / action | Does |
|---------|------|
| branch protection rules | require PR + review + checks |
| `.github/CODEOWNERS` | auto-route reviews by path |
| `.github/workflows/*.yml` | define CI jobs/steps |

## L12–L13 — Rewrite & recover
| Command | Does |
|---------|------|
| `git rebase -i HEAD~N` | squash/reword/drop/reorder (un-shared!) |
| `git rebase --abort` | bail out of a rebase |
| `git reflog` | every position HEAD has held |
| `git cherry-pick <sha>` | copy a commit onto current branch |

## L14 — Security
| Command | Does |
|---------|------|
| `git log -p -S'secret'` | find every commit touching a string |
| `git filter-repo --invert-paths --path <f>` | purge a file from all history |

## L16 — Release
| Command | Does |
|---------|------|
| `git tag -a vX.Y.Z -m "..."` | annotated release tag |
| `git push origin vX.Y.Z` | push the tag (not automatic) |
| `git log --oneline A..B` | commits between two points/tags |
