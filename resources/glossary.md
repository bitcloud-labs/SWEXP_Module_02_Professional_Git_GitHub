# Glossary

**Working tree** — the files you see and edit on disk.

**Staging area / index** — the proposed contents of your next commit; populated by `git add`.

**Commit** — an immutable snapshot of the tracked tree plus metadata (author, date, message, parent[s]), named by a hash. *Not* a diff — diffs are computed between commits.

**HEAD** — a pointer to your current location in history, usually via the current branch.

**Branch** — a lightweight, movable pointer to a commit. Committing advances it.

**Detached HEAD** — HEAD pointing at a commit directly rather than a branch; new commits belong to no branch and can be lost if you don't branch.

**Remote** — a named reference to another copy of the repo (commonly `origin`).

**Remote-tracking branch** (`origin/main`) — your local cache of where a remote branch was at last sync.

**Upstream / tracking branch** — the remote branch your local branch is configured to push/pull against.

**Fast-forward** — moving a branch pointer forward with no merge commit, possible when there's no divergence.

**Three-way merge / merge commit** — combining two diverged lines using their common ancestor; produces a commit with two parents.

**Conflict** — overlapping changes Git won't auto-resolve; marked with `<<<<<<< ======= >>>>>>>` for you to resolve.

**Rebase** — replaying commits onto a new base, producing new commit hashes; makes linear history but rewrites it.

**Reflog** — a local log of every position HEAD/branches have held; the safety net for recovering "lost" commits.

**Cherry-pick** — copying a specific commit onto the current branch as a new commit.

**Tag** — a fixed pointer to a commit. *Annotated* tags store metadata and are used for releases.

**Fork** — a server-side copy of a repo under your account, used to contribute without write access to the original (`upstream`).

**Pull request (PR)** — a platform request to merge a branch, carrying a diff, discussion, reviews, and checks.

**CODEOWNERS** — a file mapping paths to owners who are auto-requested (and can be required) as reviewers.

**Branch protection** — platform rules gating a branch (require PR, reviews, passing checks).

**CI (Continuous Integration)** — automated build/test on every change, often required before merge.

**SemVer** — MAJOR.MINOR.PATCH versioning: breaking / feature / fix.

**Bare repository** — a repo with no working tree; what a server-side remote is.

**Pickaxe (`-S`)** — `git log -S"text"` finds commits that changed the count of a string — ideal for tracking when a line appeared or vanished.
