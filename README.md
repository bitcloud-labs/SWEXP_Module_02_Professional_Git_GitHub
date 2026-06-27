# SWEXP Module 2 — Professional Git & GitHub

> **Software Engineering Experience Program**
> You are not taking a course. You have joined an engineering team as a Junior Software Engineer on
> *Project Forge*, and this module is your rotation owning the team's **source control and delivery
> workflow** — branching, reviewed pull requests, protected branches, CI gates, incident response,
> history hygiene, and disciplined releases.

---

## What This Module Is

This repository is an **interactive, autograded starter workspace**. Instead of reading about Git,
you *do* Git: each lab hands you a realistic repository scenario and asks you to complete a small
shell script (`solution.sh`) that performs the right Git operations. A test harness builds a fresh
throwaway repo, runs your script against it, and checks the resulting Git **state** — branches,
commits, tags, ignored files, scrubbed history. When the tests are green, you've demonstrated the
skill for real.

The lessons, deep dives, and reflection prompts live in your **LMS notebook**. This repo is where
you build the muscle memory and where the autograder scores your work.

## How You Work Here

```
1. Open a lab folder under labs/ (start at lab-01-investigate).
2. Read its README.md — it states exactly what the solution.sh must do.
3. Edit solution.sh, replacing each # TODO with real Git commands.
4. Run the tests:   npm test           (everything)
                    npx bats labs/<lab>/tests   (one lab)
5. Iterate until green. Then move to the next lab.
6. Finish with assignments/capstone.
```

Each `solution.sh`:
- starts as a stub with only `# TODO`s — **a fresh checkout fails the tests on purpose**;
- takes the target repo/directory as its first argument (`$1`) and operates inside it, so every
  test runs in isolation;
- uses `#!/usr/bin/env bash` and `set -euo pipefail`.

**The golden rule:** never run a Git command — or paste one from an AI — that you cannot explain.
That matters most for the history-changing labs (`reset`, `rebase`, `filter-branch`, recovery).

## Scoring

```bash
npm install          # one time — installs the bats test runner
npm test             # run every lab's tests
npm run check        # shell-syntax gate (bash -n) on every solution.sh
npm run grade        # full autograde: per-exercise score + Markdown report
```

`npm run grade` prints a score table and writes `grade-report.md`. The same grader runs in CI on
every push and pull request (`.github/workflows/autograde.yml`) and comments your score on the PR.
You're done when every exercise is green and the syntax gate is clean.

## Exercises

| Exercise | Skill | Gradable core |
|----------|-------|---------------|
| `labs/lab-01-investigate` | Repository investigation | Attribute a planted bug via `git log -S` / blame |
| `labs/lab-02-commit-staging` | Committing & staging | Clean commit; `.gitignore` keeps a secret + artifact out |
| `labs/lab-03-branching` | Branching | Feature branch one commit ahead; `main` untouched |
| `labs/lab-04-merging` | Merging & conflicts | Resolve a real conflict; merge commit, no markers |
| `labs/lab-05-undo-recover` | Undo & recover | Revert a bad commit (history preserved) |
| `labs/lab-07-sync` | Synchronization | Integrate a moved `origin/main`, then push |
| `labs/lab-09-sprint-planning` | Planning | Author well-formed issues + a sprint milestone |
| `labs/lab-10-governance` | Repository governance | CODEOWNERS routing + a `pre-receive` branch guard |
| `labs/lab-11-ci-debug` | CI/CD | Fix the test bug + the lint error so CI goes green |
| `labs/lab-12-rewrite-history` | History rewriting | Squash/reword/drop into clean local history |
| `labs/lab-13-recover-lost-work` | Data recovery | Recover orphaned commits via `git reflog` |
| `labs/lab-14-security-incident` | Incident response | Scrub a leaked secret from all history + prevent |
| `labs/lab-16-release` | Release engineering | Annotated SemVer tag, changelog, hotfix from a tag |
| `assignments/capstone` | Integrated delivery | A full Sprint-1 git core: structure → branch → merge → release |

> **Live-GitHub work** (real SSH remotes, pull requests, branch protection settings, CI runs, forks)
> can't be checked by an offline grader. Those steps — and lessons 0, 6, 8, and 15 — are completed
> and evidenced in your **LMS notebook**; the labs above grade the local Git craft that underpins them.

## Repository Layout

```
.
├── README.md                  ← you are here
├── package.json               ← test / check / grade scripts (bats)
├── scripts/grade.mjs          ← autograder (per-exercise TAP + syntax gate)
├── .github/workflows/         ← CI autograde workflow
├── .devcontainer/             ← zero-setup Codespaces / Dev Containers env
├── labs/<lab>/                ← README.md + solution.sh (+ fixtures) + tests/*.bats
├── assignments/               ← capstone/ + submission templates
└── resources/                 ← cheatsheet, branching/commit/PR guides, glossary, templates
```

## Getting Started

1. Open this repo in a Dev Container or Codespace (`.devcontainer/` gives you Git, Node, Python, and
   the `gh` CLI), or just ensure Git ≥ 2.30 and Node ≥ 20 locally.
2. `npm install`.
3. Open `labs/lab-01-investigate/README.md` and complete its `solution.sh`.
4. `npm test` until green, then move on. Keep `resources/git-command-cheatsheet.md` open as you work.
