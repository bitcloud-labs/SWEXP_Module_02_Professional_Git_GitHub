# Lesson 08 — Open Your First Pull Request

> **Role:** Junior Software Engineer · **Competency:** Pull Requests & Code Review · **Track:** COLLAB · **Est. time:** 3–4 hours

---

## 🎫 Engineering Ticket

```
TICKET:      COLLAB-2028
TITLE:       Ship the JSON-export feature via a reviewed pull request
PRIORITY:    P2
TYPE:        Collaboration
DESCRIPTION: Code does not reach main directly — it goes through a pull request
             so a teammate can review it. Push your feature branch, open a PR
             with a clear description, respond to review feedback, and get it
             merged. Then review a teammate's PR yourself.

ACCEPTANCE CRITERIA:
  - A feature branch is pushed and a PR opened against main
  - The PR description explains what, why, and how to test
  - Review feedback is addressed with follow-up commits
  - You give a constructive review on someone else's PR
```

## 🏢 Business Context

The pull request is where engineering culture lives: it's how knowledge spreads, how quality is enforced, and how decisions get a paper trail. A good PR description saves the reviewer (and future you) enormous time. Learning to give *and receive* review well is one of the highest-leverage professional skills in this module.

## 🎯 Learning Objectives

- Push a branch and open a pull request against `main`
- Write a PR description that explains what, why, and how to verify
- Respond to review feedback with additional commits
- Conduct a constructive, specific code review

## 📚 Technical Deep Dive

**The PR lifecycle.** Branch → push → open PR → automated checks run (CI, Lesson 11) → human review → address feedback → approve → merge → delete branch. The PR is a *conversation about a diff*, anchored to a branch.

**Anatomy of a strong PR description:**

```
## What
One-paragraph summary of the change.

## Why
The problem/ticket this solves (link GIT-1035). The reasoning behind the approach.

## How to test
Concrete steps a reviewer can run to verify it works.

## Notes / trade-offs
Anything risky, deferred, or worth a reviewer's attention.
```

**Merge strategies on the platform:**

| Strategy | Result | Good when |
|----------|--------|-----------|
| Merge commit | preserves all commits + a merge node | you want full branch history |
| Squash & merge | collapses the branch to one commit on main | messy WIP history; clean main preferred |
| Rebase & merge | replays commits linearly, no merge node | you want linear history and clean commits |

**Reviewing well.** Be specific and kind. Comment on *the code, not the person.* Distinguish blocking issues from nits (prefix nits as such). Ask questions when intent is unclear rather than assuming. Approve when it's good enough to ship, not when it's perfect.

### Common gotchas
- Empty or one-word PR descriptions that force the reviewer to reverse-engineer intent.
- Force-pushing during review in a way that scrambles the conversation (prefer follow-up commits; squash at merge).
- Reviews that are either rubber-stamps or nitpick-storms with no signal about what actually matters.

## 🧪 Hands-on Labs

Work through **`labs/lab-08-pull-request.md`**. You'll push your feature branch to your GitHub repo, open a PR using the provided template, simulate addressing a review comment with a follow-up commit, and (with a partner or a second account/branch) practice leaving a structured review. A local-only fallback using `git request-pull` is included if you can't use GitHub.

## 🔍 Engineering Investigation

On your open PR, inspect the "Files changed" and "Commits" tabs. How does the platform present your branch's history? Add a follow-up commit and watch the PR update. Record how the PR ties together a branch, a diff, a discussion, and (soon) CI checks into one reviewable unit.

## 🤖 AI Engineering Exercise

Ask an AI to draft your PR description from your diff/commits. **Verify** it captures the real *why* and correct test steps; AIs tend to over-describe the *what* and invent plausible-but-wrong testing instructions. **Edit** and **log** the corrections. Then ask the AI to review your diff and treat its comments as *one* reviewer whose claims you must check — note any false positives.

## 📝 Assignment

Open a real PR (or local equivalent) with a complete description, address at least one piece of review feedback via a follow-up commit, and write one constructive review on another PR (a teammate's, or a second branch you author). Submit links/screenshots and your review text.

## 🚀 Stretch Goal

Add a `.github/pull_request_template.md` to a repo so every future PR is pre-structured, and a `CODEOWNERS` file (you'll enforce it in Lesson 10). Explain how templates raise the floor on PR quality.

## ✅ Definition of Done

- [ ] Feature branch pushed; PR opened against `main` with a full description
- [ ] At least one review comment addressed via follow-up commit
- [ ] One constructive, specific review given on another PR
- [ ] Can explain merge vs squash vs rebase merge strategies
- [ ] AI-drafted description verified, corrected, and logged

## 🪞 Reflection

What makes a PR description genuinely useful to a reviewer? What's the difference between a review that helps and one that just slows things down?
