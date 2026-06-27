# Module Syllabus — Professional Git & GitHub

## Description
A ticket-driven, project-based module that teaches Git and GitHub the way a professional engineering team actually uses them. Across 18 lessons and a capstone, you operate as a Junior Software Engineer on *Project Forge*, closing engineering tickets that build from local version-control fundamentals to collaboration, governance, automation, advanced recovery, and disciplined releases. The emphasis throughout is on **judgment and process** — choosing the right tool, in the right order, and being able to explain it — not on memorizing commands.

## Prerequisites
- Comfort at a command line (SWEXP Module 01 — Linux & Command Line — is ideal preparation).
- A machine (or container/VM/WSL2) with **Git ≥ 2.30**.
- A **GitHub account** with SSH or token auth for the platform lessons (offline fallbacks exist for every one).
- For Lesson 14: `git filter-repo` (install steps included).

## Pacing Options

| Track | Cadence | Duration |
|-------|---------|----------|
| Intensive (bootcamp) | ~1 lesson/day; capstone over the last 3–4 days | ~4 weeks |
| Part-time (cohort) | 2–3 lessons/week | ~8 weeks |
| Self-paced | 1 lesson per sitting; capstone when ready | flexible |

Most lessons are 2–4 hours including the lab; the capstone is 12–16 hours.

## Module Arc

| Phase | Lessons | Focus |
|-------|---------|-------|
| Foundations / Local Git | 0–5 | environment, investigation, commits, branching, merging, undo/recover |
| Platform & Collaboration | 6–9 | remotes, sync, pull requests, sprint planning |
| Governance & Automation | 10–11 | branch protection & CODEOWNERS, CI/CD |
| Advanced Git | 12–14 | history rewriting, data recovery, security incident response |
| Scale & Delivery | 15–16 | collaboration models, release engineering |
| Capstone | 17 | an integrated, production-style Sprint 1 |

## Lesson Structure
Every lesson follows the same shape: **Engineering Ticket → Business Context → Learning Objectives → Technical Deep Dive → Hands-on Labs → Engineering Investigation → AI Engineering Exercise → Assignment → Stretch Goal → Definition of Done → Reflection.**

## Deliverables
- **Per lesson:** a completed lab, an assignment submitted via `assignments/submission-template.md`, and an engineering-notebook entry showing decisions, evidence, and AI verification.
- **Capstone:** a complete Sprint 1 per `assignments/capstone-brief.md` — the repository (history, PRs, issues, CI, tags, release), the engineering notebook, an incident report, and the `capstone-submission-template.md` write-up.

## Final Assessment
Graded against `ASSESSMENT_RUBRIC.md`. Weighting reflects what professional teams value: Git Workflow (20%), Collaboration (15%), Pull Requests (15%), Governance (10%), CI/CD (10%), Documentation (10%), Incident Response (10%), Release Engineering (5%), AI Workflow (5%).

## Support Materials
- `resources/` — command cheatsheet, glossary, environment setup, commit-message / PR-review / branching-strategy / AI-workflow guides, a troubleshooting playbook, and the notebook template.
- `solutions/` — worked solutions to check your reasoning against.
- `instructor-notes/` — per-lesson facilitation guidance.

## Academic & Professional Integrity
AI assistance is **encouraged**, used the way a professional would: every use follows **draft → verify → log**, and you never run a command you can't explain. Unverified AI output in your deliverables — especially in incident response and history rewriting — counts against you.
