# Lab 09 — Plan the Sprint

**Lesson:** 09 · **Goal:** decompose an epic into tracked issues; link a PR that auto-closes one.

## Goal
Turn the vague epic *"make exports configurable"* into well-formed, labeled, prioritized issues on a board/milestone, and demonstrate PR→issue auto-close.

## Part A — GitHub (preferred)
1. **Create a milestone** "Sprint 1" on your repo.
2. **Create ≥4 issues**, each with: outcome-oriented title, context, **acceptance criteria**, labels (`type:feature`, `priority:high`…), and the milestone. Example decomposition:
   - Add `--format` flag accepting `csv|json`
   - Validate unknown format with a helpful error + non-zero exit
   - Default format documented in README
   - Add tests for both formats
3. **Board:** add a project board (Todo / In progress / In review / Done) and place the issues.
4. **Auto-close:** branch for one issue, open a PR whose description includes `Closes #<n>`, merge it (into a test branch if `main` is protected), and confirm the issue closes itself.

## Part B — Offline fallback (same discipline, in files)
Keep the planning rigor without the platform:
```bash
mkdir -p /tmp/swexp-l09 && cd /tmp/swexp-l09 && git init -q
```
Create `ISSUES.md` with one block per issue:
```markdown
### #1 Add --format flag (csv|json)
- Type: feature   Priority: high   Milestone: Sprint 1
- Context: exports are CSV-only; users need JSON.
- Acceptance criteria:
  - [ ] `--format json` emits valid JSON
  - [ ] `--format csv` unchanged (default)
  - [ ] unknown value errors clearly, exits non-zero
```
Create `BOARD.md` with Todo/In progress/In review/Done columns listing issue numbers. Commit both. Simulate auto-close by checking the box and moving the card when you "merge."

## Tasks
- Produce ≥4 actionable, non-overlapping issues with acceptance criteria.
- Group them into a milestone/board.
- Demonstrate one auto-close link (GitHub) or its documented equivalent (offline).

## Deliverable
The issue list and board snapshot (or `ISSUES.md` + `BOARD.md`), plus a note on your prioritization reasoning.

## Cleanup
```bash
rm -rf /tmp/swexp-l09
```

## Check
`../solutions/lab-09-solution.md`.
