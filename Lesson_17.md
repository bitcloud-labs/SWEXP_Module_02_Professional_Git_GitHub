# Lesson 17 — Project Forge: Sprint 1 Capstone

> **Role:** Junior Software Engineer · **Competency:** Integrated Delivery (capstone) · **Track:** CAP · **Est. time:** 12–16 hours

---

## 🎫 Engineering Ticket

```
EPIC:        FORGE-9000
TITLE:       Run a complete, professional Sprint 1 on Project Forge
PRIORITY:    P1 — module capstone
TYPE:        Epic (integrative)
DESCRIPTION: Demonstrate the entire module end to end. Take a repository from
             empty to a governed, tested, collaboratively-developed, released
             project — running a realistic sprint with planning, branching,
             reviewed PRs, CI, an injected incident, history hygiene, and a
             tagged release. This is the work sample that proves you can operate
             as a professional engineer on a team.

ACCEPTANCE CRITERIA: (see the full mapping in assignments/capstone-brief.md)
  - Repository initialized, structured, and connected to the platform securely
  - Sprint planned as tracked issues on a board/milestone
  - Feature work delivered via reviewed PRs from properly named branches
  - main protected; CI required and green on merges
  - A security incident handled with the correct order of operations
  - History curated; a "lost work" recovery demonstrated
  - A SemVer-tagged release with changelog, plus a hotfix from a prior tag
  - Complete documentation and engineering notebook throughout
```

## 🏢 Business Context

Sprint 1 is your first full cycle as a member of the Forge engineering org. Everything you've practiced in isolation now has to work *together*, under the constraints a real team imposes: protected branches, required reviews, green CI, and a paper trail. The capstone is deliberately holistic — individual commands are easy; running a coherent, professional sprint is the actual job.

## 🎯 Learning Objectives

Integrate every module competency: repository setup and secure platform connection; issue-based planning; branch-based development with clean commits; reviewed pull requests; branch protection and CODEOWNERS; CI that gates merges; safe undo and recovery; professional history rewriting; security incident response; and a versioned, documented release — all under disciplined documentation.

## 📚 Technical Deep Dive

This capstone introduces no new commands. It tests *judgment*: choosing the right tool for each situation, in the right order, and being able to explain why. The full specification, phase plan, and the acceptance-criteria → rubric mapping live in **`assignments/capstone-brief.md`**. Read it before you begin and trace each acceptance criterion to the evidence you'll produce.

The work is structured as six phases (summarized; details in the brief):

1. **Set up** — initialize the repo, structure it, connect to the platform securely (L0, L6).
2. **Plan** — decompose the sprint epic into tracked, labeled issues on a board/milestone (L9).
3. **Build & collaborate** — feature branches, clean commits, reviewed PRs that close issues (L2–L4, L7–L8).
4. **Govern & automate** — protect `main`, add CODEOWNERS, require green CI; debug a failing pipeline (L10–L11).
5. **Handle adversity** — respond to an injected secret-leak incident in the correct order; recover "lost" work; curate messy history before review (L5, L12–L14).
6. **Release** — cut a SemVer-tagged release with a changelog, then ship a hotfix from a prior tag (L16).

## 🧪 Hands-on Labs

The capstone *is* the lab. Use **`labs/`** scenario generators from earlier lessons to inject the failing pipeline, the leaked secret, and the lost-work situation into your capstone repo, so the adversity is realistic and reproducible.

## 🔍 Engineering Investigation

Throughout, maintain an evidence trail: for each acceptance criterion, record the commands, the resulting state, and your reasoning. At the end, write a "how to reproduce this sprint from scratch" section — if someone followed your notebook, could they rebuild the entire sprint? That reproducibility is the bar.

## 🤖 AI Engineering Exercise

You may use AI throughout the capstone exactly as a professional would — to draft commit messages, PR descriptions, changelog entries, and to explain errors — **provided every use follows draft → verify → log.** Maintain an AI-usage log: what you asked, what you verified, what you changed. Unverified AI output that made it into your deliverables (especially in the incident-response and history-rewriting phases) counts against you. The golden rule still governs: never commit or run what you can't explain.

## 📝 Assignment

Deliver the complete Sprint 1 per `assignments/capstone-brief.md`, using `assignments/capstone-submission-template.md` for your write-up. Your submission is the repository (history, PRs, issues, CI runs, tags, release) plus the engineering notebook and incident report that tie it together.

## 🚀 Stretch Goal

Add one element beyond the brief that a real team would value — e.g. a CONTRIBUTING.md, an automated release-notes workflow, a pre-commit secret scanner enforced in CI, or a documented branching strategy — and justify how it raises the project's professional bar.

## ✅ Definition of Done

- [ ] Every acceptance criterion in the capstone brief met with traceable evidence
- [ ] `main` protected; all changes via reviewed PRs with green CI
- [ ] Security incident handled in correct order; history purge verified
- [ ] Lost-work recovery and history curation demonstrated
- [ ] SemVer-tagged release + changelog + hotfix from a prior tag
- [ ] Engineering notebook, incident report, and AI-usage log complete
- [ ] Sprint is reproducible from your documentation

## 🪞 Reflection

Which competency was hardest to integrate with the others under real constraints? Where did good *judgment* matter more than knowing the command? If you ran Sprint 2 tomorrow, what would you do differently?
