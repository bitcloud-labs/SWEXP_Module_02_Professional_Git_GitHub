# Branching Strategy Guide

There is no universally correct workflow — only trade-offs against team size, release cadence, and risk tolerance.

## Trunk-Based Development
- **Shape:** everyone integrates to `main` frequently via very short-lived branches; incomplete work hides behind **feature flags**.
- **Strengths:** minimal divergence → fewer big conflicts; fast feedback; pairs naturally with continuous deployment.
- **Requires:** strong CI and good test coverage; discipline around flags.
- **Fits:** high-velocity teams, continuous delivery, larger orgs that have invested in automation.

## GitHub Flow
- **Shape:** branch off `main` → PR → review + checks → merge → deploy. One long-lived branch (`main`).
- **Strengths:** simple, easy to teach, deploy-from-main friendly.
- **Limitation:** little built-in structure for supported, versioned releases.
- **Fits:** most web apps and small-to-mid teams; the sensible default for this module.

## Git Flow
- **Shape:** long-lived `main` (released) and `develop` (integration), plus `feature/*`, `release/*`, `hotfix/*`.
- **Strengths:** explicit structure for versioned, supported releases and parallel maintenance.
- **Cost:** heavyweight; the extra long-lived branches and merges can slow continuous delivery.
- **Fits:** products shipping discrete, supported versions (e.g. installed software, multiple supported releases).

## Choosing
Ask: How often do we release? Do we support multiple versions in the wild? How strong is our CI? How many contributors, and do some lack write access (→ fork model)? State the constraints first, then pick — and name the conditions under which you'd switch.

## Repo structure (orthogonal)
- **Monorepo:** many projects in one repo — atomic cross-project changes, unified tooling; needs scale tooling.
- **Multi-repo:** isolated projects — clear ownership; cross-cutting changes span many PRs.
