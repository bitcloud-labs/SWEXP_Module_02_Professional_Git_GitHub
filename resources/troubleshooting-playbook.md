# Troubleshooting Playbook

Calm recipes for the moments that scare new engineers. **Read before you type.** Most "disasters" are recoverable.

## "You are in 'detached HEAD' state"
You checked out a commit, not a branch. New commits belong to no branch.
```bash
git switch -c rescue/work    # name the work to keep it
```
If you already switched away and panicked: `git reflog` → find the commit → `git switch -c rescue <sha>`.

## Push rejected: `! [rejected] ... (fetch first)` / non-fast-forward
The remote has commits you don't. **Integrate, then push** (do NOT `--force`):
```bash
git fetch origin
git pull --rebase origin main    # or --no-rebase to merge
# resolve any conflict
git push origin main
```

## Merge conflict
```bash
git status                 # which files conflict
# edit each file: pick the correct COMBINED result, delete <<<< ==== >>>> markers
git add <file>
git commit                 # completes the merge
# or, to bail entirely:
git merge --abort
```

## "I committed to the wrong branch"
Move the commit to the right branch (before pushing):
```bash
git switch correct-branch
git cherry-pick <sha>      # copy it here
git switch wrong-branch
git reset --hard HEAD~1    # remove it there (local only!)
```

## "I need to undo my last commit"
- **Pushed/shared?** `git revert <sha>` (safe; new commit).
- **Local only, keep changes?** `git reset --soft HEAD~1` (staged) or `--mixed` (unstaged).
- **Local only, throw away?** `git reset --hard HEAD~1` (destructive).

## "My commits disappeared after a reset/rebase"
They're almost certainly in the reflog:
```bash
git reflog                       # find the SHA from before the bad op
git switch -c recovered <sha>    # branch first (non-destructive)
```

## "I committed a secret"
1. **Rotate/revoke the secret first** (treat as public). 2. Purge from all history: `git filter-repo --invert-paths --path <file>`. 3. Verify: `git log -p -S'<secret>'` → zero. 4. Add `.gitignore` + secret scanning + pre-commit hook. (See Lesson 14.)

## "Accidentally `git add`ed a huge/secret file"
```bash
git restore --staged <file>      # unstage (not yet committed)
echo "<file>" >> .gitignore
```
If already committed but not pushed, see "undo my last commit" or use interactive rebase to drop it.

## ".gitignore isn't ignoring a file"
It was already tracked. Ignore rules don't apply to tracked files:
```bash
git rm --cached <file>           # stop tracking, keep on disk
git commit -m "Stop tracking <file>"
```

## "I want to discard ALL local changes and match the remote"
Destructive — be sure:
```bash
git fetch origin
git reset --hard origin/main     # local main now matches remote exactly
```

## When truly stuck
`git status` and `git log --oneline --graph --all` almost always tell you where you are. The reflog tells you where you've been. You are rarely as lost as you feel.
