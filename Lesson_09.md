# Lesson 09 — Plan the Sprint

> **Role:** Junior Software Engineer · **Competency:** Planning & Issue Tracking · **Track:** COLLAB · **Est. time:** 2–3 hours

---

## 🎫 Engineering Ticket

```
TICKET:      COLLAB-2040
TITLE:       Turn a feature request into a planned, tracked sprint
PRIORITY:    P2
TYPE:        Planning
DESCRIPTION: A stakeholder filed a vague request: "make exports configurable."
             Break it into well-formed issues, label and size them, attach them
             to a milestone/board, and link them to the branches and PRs that
             will close them. Make the work visible and trackable.

ACCEPTANCE CRITERIA:
  - The request is decomposed into clear, actionable issues
  - Issues are labeled, prioritized, and grouped on a board/milestone
  - Issues link to branches/PRs; PRs auto-close issues on merge
  - The plan is legible to someone who wasn't in the room
```

## 🏢 Business Context

Engineering work that isn't tracked is work that gets dropped, duplicated, or forgotten. Issues and boards are how a team turns fuzzy intentions into a shared, prioritized plan — and how managers and stakeholders see progress without interrupting you. Good issue hygiene is how individual coding becomes coordinated delivery.

## 🎯 Learning Objectives

- Decompose a vague request into well-formed, actionable issues
- Use labels, assignees, priorities, and milestones to organize work
- Connect issues to branches and PRs (and auto-close via keywords)
- Use a board (Kanban-style) to make flow visible

## 📚 Technical Deep Dive

**A well-formed issue** has a clear title (outcome-oriented), a description with context and acceptance criteria, a size/priority, and labels. "Make exports configurable" is an *epic*; it decomposes into issues like "Add `--format` flag (csv|json)", "Validate unknown format with a helpful error", "Document export formats in README."

**Labels** encode type and state: `type:feature`, `type:bug`, `good-first-issue`, `priority:high`, `needs-design`. Keep the taxonomy small and meaningful.

**Milestones / boards.** A milestone groups issues toward a target (a sprint or release). A project board shows issues moving across columns (Todo → In progress → In review → Done), making bottlenecks visible.

**Linking issues to code.** Reference issues from commits and PRs (`#42`). Magic keywords in a PR description — `Closes #42`, `Fixes #42`, `Resolves #42` — automatically close the issue when the PR merges, keeping the plan and the code in sync with zero manual bookkeeping.

### Common gotchas
- Issues that are restatements of the epic ("make it configurable") — not actionable.
- No acceptance criteria, so "done" is a matter of opinion.
- Forgetting to link PRs to issues, so the board lies about reality.

## 🧪 Hands-on Labs

Work through **`labs/lab-09-sprint-planning.md`**. You'll decompose the provided epic into issues on your GitHub repo (or, offline, in a structured `ISSUES.md` + `BOARD.md` following the same discipline), label and group them into a milestone/board, and wire a PR to auto-close an issue.

## 🔍 Engineering Investigation

Create an issue, branch named for it, and a PR whose description says `Closes #<n>`. Merge the PR (into a test branch if needed) and confirm the issue closed automatically. Record the exact keyword behavior and which keywords work. Examine your board: does its state match the actual code state?

## 🤖 AI Engineering Exercise

Give an AI the vague epic and ask it to decompose it into issues with acceptance criteria. **Verify** the decomposition is genuinely actionable and non-overlapping; AIs tend to produce plausible-sounding but redundant or vague issues. **Edit** for clarity and **log** what you changed. You own the plan; the AI brainstorms it.

## 📝 Assignment

Decompose the epic into at least four well-formed issues (title, context, acceptance criteria, labels, priority), group them into a milestone/board, and demonstrate one auto-close link from a PR. Submit the issue list and a snapshot of the board with a note on your prioritization reasoning.

## 🚀 Stretch Goal

Create issue templates (`.github/ISSUE_TEMPLATE/`) for bugs and features so future issues are well-formed by default. Explain how templates reduce planning overhead.

## ✅ Definition of Done

- [ ] Epic decomposed into ≥4 actionable issues with acceptance criteria
- [ ] Issues labeled, prioritized, and grouped on a milestone/board
- [ ] At least one PR→issue auto-close demonstrated
- [ ] Plan is legible to an outsider
- [ ] AI decomposition verified, edited, and logged

## 🪞 Reflection

What turns a vague request into work a team can actually execute? How does linking code to issues change what the board can tell you?
