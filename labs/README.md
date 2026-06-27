# Labs — Professional Git & GitHub

Hands-on labs for each lesson. Every lab is **reproducible and safe**: where a scenario is needed, the lab ships a copy-paste **generator** (a small Bash script) that builds the sandbox repository locally. You can regenerate any scenario as many times as you like.

## How to Use a Lab

1. Read the matching lesson first (`Lesson_NN.md`).
2. Run the lab's **Setup** generator to build the sandbox in a throwaway directory.
3. Work the **Tasks**.
4. Produce the **Deliverable** for your notebook.
5. Check your approach against the matching `solutions/lab-NN-solution.md`.

## Ground Rules

- **Work in a throwaway directory.** Generators create repos under `/tmp` or a `sandbox/` folder you can delete. Never run them inside this curriculum repo.
- **Local-first.** Most labs run entirely offline using local repositories — including a *local bare repo standing in for "origin"* so you can practice remotes, pushing, and rejected-push recovery without a network. GitHub-specific labs (PRs, branch protection, CI, forks) include guided steps for your own GitHub account **and** an offline fallback.
- **Never paste a command you don't understand** — especially history-rewriting ones (Lessons 12, 14).

## Prerequisites

- Git ≥ 2.30 (`git --version`), configured per Lesson 0.
- For the GitHub-based labs (6, 8, 9, 10, 11, 15): a GitHub account and SSH or token auth from Lesson 6.
- Lesson 14 uses `git filter-repo` (install steps are in that lab).

## Lab Index

| # | Lab | Mode |
|---|-----|------|
| 0 | `lab-00-environment.md` | local |
| 1 | `lab-01-repo-investigation.md` | local (generator) |
| 2 | `lab-02-commit-staging.md` | local (generator) |
| 3 | `lab-03-branching.md` | local (generator) |
| 4 | `lab-04-merging.md` | local (generator) |
| 5 | `lab-05-undo-recover.md` | local (generator) |
| 6 | `lab-06-remotes.md` | local bare repo + GitHub |
| 7 | `lab-07-sync.md` | local bare repo (generator) |
| 8 | `lab-08-pull-request.md` | GitHub + local fallback |
| 9 | `lab-09-sprint-planning.md` | GitHub + offline fallback |
| 10 | `lab-10-branch-protection.md` | GitHub + hook simulation |
| 11 | `lab-11-ci-debug.md` | GitHub Actions + local fallback |
| 12 | `lab-12-rewrite-history.md` | local (generator) |
| 13 | `lab-13-recover-lost-work.md` | local (generator) |
| 14 | `lab-14-security-incident.md` | local (generator) |
| 15 | `lab-15-scaling.md` | GitHub fork + local simulation |
| 16 | `lab-16-release.md` | local (generator) |
