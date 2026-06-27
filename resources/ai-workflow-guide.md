# AI Workflow Guide — draft → verify → log (for Git)

AI assistants are useful for Git work — drafting commit messages, explaining errors, proposing conflict resolutions — and also confidently wrong in ways that can *destroy work*. This module uses one disciplined loop everywhere.

## The loop
1. **Draft.** Ask the AI for a first pass (a command, an explanation, a message, a runbook).
2. **Verify.** Check it against an authoritative source *before acting*:
   - `git help <command>` / the man page for behavior.
   - The official GitHub docs for platform steps (they change; AIs go stale).
   - A **dry run on a throwaway repo** for anything that changes history.
3. **Log.** In your engineering notebook, record what you asked, what you verified, what was wrong, and the final answer you trust.

## Where AI is most dangerous in Git
| Situation | Typical AI failure | Your safeguard |
|-----------|--------------------|----------------|
| "Undo my last commit" | suggests `reset` without asking if it's shared | ask "is it pushed?" first; prefer `revert` for shared |
| "Resolve this conflict" | drops one side's logic | verify *both* intents survive; run tests |
| "Clean up my branch" | hands you `rebase` with no shared-history warning | only on un-shared commits; know `reflog` exists |
| "Fix this CI failure" | latches onto the last (wrong) error | reproduce locally; read the *first* error |
| "I committed a secret" | jumps to scrubbing, omits **rotate first** | rotate/revoke the key before anything else |
| "Push was rejected" | suggests `--force` | integrate first; `--force-with-lease` at most |

## The golden rule
**Never run a Git command you can't explain — especially history-changing ones** (`reset --hard`, `rebase`, `filter-repo`, force-push). If you can't explain what it does to your branch pointer, index, and working tree, don't run it yet.

## Honest use in the capstone
You may use AI throughout, exactly as a professional would, **provided every use follows draft → verify → log.** Keep an AI-usage log. Unverified AI output that lands in deliverables — especially in incident response and history rewriting — counts against you.
