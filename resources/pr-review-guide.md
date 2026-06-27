# Pull Request & Review Guide

## Writing a PR others want to review
A good PR is small, focused, and self-explaining.

**Description template:**
```markdown
## What
One paragraph: what this change does.

## Why
Closes #<issue>. The problem and the reasoning behind this approach.

## How to test
1. Concrete step a reviewer can run.
2. Expected result.

## Notes / trade-offs
Anything risky, deferred, or worth extra attention.
```

**Habits:**
- Keep PRs small — a reviewer's attention is finite; 400 lines is plenty.
- Make the commits themselves readable (curate with rebase before opening — Lesson 12).
- Respond to feedback with **follow-up commits**, not silent force-pushes (squash at merge if desired).
- Link the issue so the board stays honest.

## Reviewing well
You're a second set of eyes, not a gatekeeper or a rubber stamp.

- **Code, not the person.** "This loop is O(n²); a set lookup would be O(n)" — not "why would you do this".
- **Separate blocking from nits.** Prefix non-blocking suggestions with `nit:` so the author knows what actually gates merge.
- **Ask, don't assume.** If intent is unclear, a question is faster and kinder than a wrong correction.
- **Look for:** correctness, tests, edge cases, security (secrets! injections!), readability, and whether the PR does what its description claims.
- **Approve at "good enough to ship,"** not "exactly how I'd write it."

## Merge strategies
| Strategy | Result | Use when |
|----------|--------|----------|
| Merge commit | preserves all commits + a merge node | you value full branch history |
| Squash & merge | one tidy commit on `main` | branch history is messy WIP |
| Rebase & merge | linear, no merge node | commits are already clean and you want linearity |

## With AI
Treat AI review as *one* reviewer whose claims you verify — it produces false positives and misses context. Have it draft your description, then correct the *why* and the test steps yourself.
