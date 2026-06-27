# Lab 09 — Plan the Sprint

**Goal:** decompose a vague epic into well-formed, tracked issues — practicing the planning discipline offline as files.

## What you do
Complete [`solution.sh`](solution.sh). It takes a directory. Decompose the epic
*"make exports configurable"* into issues.

1. Create `issues/issue-1.md` … (at least **4** files). Each must contain these sections:
   - `# Title:` — an outcome-oriented title
   - `## Context` — why it matters
   - `## Acceptance Criteria` — a bullet list (lines starting with `- `)
   - `## Labels:` — including a `priority:` label
2. Create `SPRINT.md` with a `## Sprint 1` heading listing every issue title.

```bash
npx bats labs/lab-09-sprint-planning/tests
```

## Definition of done
- `npm test` for this lab is green; `npm run check` is clean.
- In your LMS notebook: do the GitHub version — a real "Sprint 1" milestone, labeled issues, a
  project board, and a PR whose description `Closes #n` to auto-close an issue.

## Submit
Commit and push. The autograder scores it automatically.
