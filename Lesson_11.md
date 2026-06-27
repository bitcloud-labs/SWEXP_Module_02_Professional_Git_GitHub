# Lesson 11 — Investigate a Failed CI Pipeline

> **Role:** Junior Software Engineer · **Competency:** CI/CD · **Track:** CI · **Est. time:** 3–4 hours

---

## 🎫 Engineering Ticket

```
TICKET:      CI-4001
TITLE:       Your PR is red — diagnose and fix the failing pipeline
PRIORITY:    P1 — blocks merge
TYPE:        CI/CD
DESCRIPTION: The required CI check on your pull request is failing, so it can't
             merge (per the protection you set up in GOV-3001). Read the
             pipeline, find the real cause of the failure, fix it, and make the
             check green — without disabling the check to "make it pass."

ACCEPTANCE CRITERIA:
  - You can read a CI workflow file and understand its stages
  - You can locate the actual failing step from the logs (not guess)
  - The pipeline passes because the problem is fixed, not bypassed
  - You can explain what CI is protecting against
```

## 🏢 Business Context

Continuous Integration is the safety net that makes branch protection meaningful: every change is automatically built and tested before it can merge. When CI is red, it's telling you the change isn't safe yet. The professional response is to *read the failure and fix the cause* — never to delete the test or weaken the check to get unblocked.

## 🎯 Learning Objectives

- Read a GitHub Actions workflow (`.github/workflows/*.yml`) and its triggers/jobs/steps
- Locate the failing step from pipeline logs
- Distinguish failure types: lint, test, build, flaky/environment
- Fix the root cause and confirm the check goes green

## 📚 Technical Deep Dive

**A GitHub Actions workflow** is YAML in `.github/workflows/`. Core structure:

```
name: CI
on:                      # triggers
  pull_request:
  push:
    branches: [ main ]
jobs:
  test:                  # a job runs on a fresh runner
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v4
      - run: pip install -r requirements.txt
      - run: ruff check .       # lint
      - run: pytest -q          # tests
```

- **Triggers (`on`)** decide when it runs (on PRs, on pushes to `main`, on a schedule).
- **Jobs** run in parallel by default on fresh, isolated runners — "works on my machine" failures often mean a dependency or file the runner doesn't have.
- **Steps** run in order; the *first failing step* fails the job. Read top-to-bottom and stop at the first red ✗.

**Reading a failure.** Open the failed run → the failed job → expand the failed step. The real error is usually near the *first* error line, not the last. A non-zero exit code fails the step. Re-read the command that ran and reproduce it locally to confirm.

**Failure taxonomy:**

| Type | Signal | Fix |
|------|--------|-----|
| Lint | style/format violation | fix the code (or config), don't delete the linter |
| Test | assertion failed | fix the code or the (wrong) test, understanding which |
| Build | compile/dependency error | resolve the dependency/version |
| Flaky/env | passes on re-run, time/network | stabilize the test; don't paper over it |

> **Anti-pattern:** making CI pass by deleting the failing test, `continue-on-error: true`, or removing the required check. That defeats the entire purpose. Fix the cause.

### Common gotchas
- Reading the *last* log line instead of the *first* error.
- "It works locally" — the runner is clean; you likely rely on an untracked file or local state.
- Disabling the check to merge, shipping the bug CI caught.

## 🧪 Hands-on Labs

Work through **`labs/lab-11-ci-debug.md`**. You'll add a provided CI workflow to your repo, push a branch that the generator has seeded with a failing test and a lint error, read the run logs to locate each cause, fix both, and watch the check turn green. An offline version runs the same checks locally via a script so you can practice without GitHub.

## 🔍 Engineering Investigation

When the pipeline fails, identify: which job failed, which step, and the first error line. Reproduce that exact step locally and confirm you get the same failure. Fix one cause at a time and re-run, noting how the pipeline result changes. Record the difference between the symptom (red check) and each root cause.

## 🤖 AI Engineering Exercise

Paste the CI log to an AI and ask "why did this fail?" **Verify** by reproducing locally — AIs frequently latch onto the wrong (last) error or invent a fix for a different problem. **Log** the cases where the AI misdiagnosed and how local reproduction set you straight. CI logs are evidence; the AI is a hypothesis generator.

## 📝 Assignment

Fix the seeded pipeline so the required check passes legitimately. Submit: the workflow file, the original failing log (with the first error highlighted), your fixes as commits, and the passing run. Include a paragraph on what this CI is protecting `main` against.

## 🚀 Stretch Goal

Add a new CI step (e.g. a coverage threshold or a second job matrix across versions) and make it a *required* check in branch protection. Explain how CI and governance reinforce each other.

## ✅ Definition of Done

- [ ] Can read the workflow and explain triggers/jobs/steps
- [ ] Located the actual failing step from logs and reproduced it locally
- [ ] Fixed the root cause; check is green — not bypassed
- [ ] Can explain what CI protects against
- [ ] AI misdiagnosis caught via local reproduction and logged

## 🪞 Reflection

Why is "make the check pass" the wrong goal and "fix what the check caught" the right one? What does a clean runner teach you about hidden dependencies in your work?
