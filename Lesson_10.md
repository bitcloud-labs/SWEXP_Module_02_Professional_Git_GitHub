# Lesson 10 — Protect the Production Branch

> **Role:** Junior Software Engineer · **Competency:** Repository Governance · **Track:** GOV · **Est. time:** 3 hours

---

## 🎫 Engineering Ticket

```
TICKET:      GOV-3001
TITLE:       Make it impossible to push broken code straight to main
PRIORITY:    P1 — production stability
TYPE:        Governance
DESCRIPTION: Someone pushed directly to main last week and broke the build.
             Configure branch protection so main can only change via reviewed,
             passing pull requests, and define ownership for sensitive paths.
             Policy should enforce the good habits, not rely on memory.

ACCEPTANCE CRITERIA:
  - Direct pushes to main are blocked; changes require a PR
  - At least one approving review and passing status checks are required
  - CODEOWNERS routes reviews for sensitive paths automatically
  - You can explain what each protection prevents
```

## 🏢 Business Context

Discipline that depends on everyone remembering the rules eventually fails. Governance turns "please use PRs" into "main physically cannot change except via a reviewed, passing PR." This is how teams scale trust: the rules are enforced by the platform, applying equally to everyone, including the person who set them up.

## 🎯 Learning Objectives

- Configure branch protection rules on `main`
- Require pull requests, approving reviews, and passing status checks
- Use `CODEOWNERS` to auto-request reviews for specific paths
- Reason about governance trade-offs (safety vs friction)

## 📚 Technical Deep Dive

**Branch protection rules** (configured in repo settings) on `main` typically include:

- **Require a pull request before merging** — no direct pushes.
- **Require approvals** — e.g. at least one (or two) reviewer approvals.
- **Require status checks to pass** — CI must be green before merge (Lesson 11).
- **Require branches up to date** — must integrate latest `main` before merging.
- **Require linear history** / signed commits / conversation resolution — optional, stricter.
- **Include administrators** — apply the rules to admins too (recommended; rules you can bypass aren't rules).

**`CODEOWNERS`.** A file (`.github/CODEOWNERS`) mapping path patterns to owners:

```
# Lines: <path pattern>  <owner(s)>
*.tf            @forge/infra
/billing/**     @forge/payments-team
/docs/**        @forge/docs
```

When a PR touches a matching path, those owners are automatically requested as reviewers — and, combined with protection, can be *required*. This routes the right eyes to the right changes without manual nagging.

**Governance is a trade-off.** Too little and broken code reaches production; too much and every change crawls. Tune required-review counts and checks to the team's size and risk. The goal is *fast and safe*, not *safe at any speed*.

### Common gotchas
- Leaving "include administrators" off, so the rules are theater.
- Requiring checks that don't exist yet, blocking all merges.
- A `CODEOWNERS` with broad patterns that make one team a bottleneck on everything.

## 🧪 Hands-on Labs

Work through **`labs/lab-10-branch-protection.md`**. On your GitHub repo you'll enable branch protection on `main`, prove a direct push is now rejected, require a passing check and a review, add a `CODEOWNERS` file, and observe automatic review routing. A simulation using a local `pre-receive`-style hook is included to illustrate the same enforcement concept offline.

## 🔍 Engineering Investigation

With protection enabled, attempt `git push origin main` directly and capture the rejection message. Open a PR that fails a required check and confirm the merge button is blocked. Add the missing approval/fix and watch it unblock. Record exactly which conditions gate the merge and in what order they're evaluated.

## 🤖 AI Engineering Exercise

Ask an AI to recommend a branch-protection policy for a 5-person team and for a 200-person org. **Verify** the recommendations against the actual settings available and your team's risk profile; AIs often over- or under-prescribe. **Log** which rules you'd actually adopt and why, distinguishing "safety" from "ceremony."

## 📝 Assignment

Configure branch protection on `main` (PR required, ≥1 approval, ≥1 passing check, admins included), add a `CODEOWNERS` file, and document each rule with the failure it prevents. Submit evidence of a blocked direct push and a blocked merge that later unblocked.

## 🚀 Stretch Goal

Add a required check that doesn't exist yet, observe the deadlock, then create the check (a trivial CI job) to resolve it — demonstrating how governance and automation interlock (bridging into Lesson 11).

## ✅ Definition of Done

- [ ] Direct pushes to `main` blocked; PR required
- [ ] Approving review + passing check required; admins included
- [ ] `CODEOWNERS` routes reviews for sensitive paths
- [ ] Can explain what each protection prevents
- [ ] AI policy recommendations verified and logged

## 🪞 Reflection

Why is platform-enforced policy more reliable than team agreement? Where is the line between protection that keeps you safe and ceremony that just slows you down?
