---
name: principle-pin-the-commit
description: "Apply at the start of any review or verification, and again right before anything is posted. Record the base and head commits, freeze uncommitted work into a snapshot commit first, read and run everything at those commits, and stop if the head moved."
disable-model-invocation: true
---

# Pin the commit

Every statement about a change is a statement about two commits. Record the base, the head, and their merge base before you read anything. The change under review is `git diff <base>...<head>`. The head compared with today's main branch is a different diff.

- Read callers, sibling code, and tests at the pinned head. The checkout that happens to be open may be on another commit.
- Before you report a run, confirm that it ran on the pinned head.
- When you cite an earlier decision, check its date. Something that happened later cannot be the reason for it.
- When a commit is added, verification and review start over for the new head.
- Right before posting, look at the head again. If it moved, or a new comment already covers your point, stop and recheck.

## Uncommitted work

A diff between commits says nothing about staged, unstaged, or untracked files. Run `git status` in the checkout the change lives in before you pin. If it is not clean, decide which of the two cases below applies and say so in the report.

**The uncommitted work is part of the change.** Freeze it before you read it. From this file, the script is `../upstream-mode/scripts/snapshot.sh`.

```sh
snapshot.sh make                      # everything on disk that git does not ignore
snapshot.sh make --scope staged       # only what the index holds
snapshot.sh make -- src/parser docs   # only these paths, the rest stays as in HEAD
snapshot.sh verify <snapshot>         # exit 0 while HEAD and that content are unchanged
```

`make` prints a snapshot commit whose parent is `HEAD`. It writes objects only, so the working tree, the index, and every ref stay as they are. Ignored files are never in a snapshot.

- The snapshot is your head. The base is `HEAD`, or the merge base with the target branch when the branch also has commits of its own.
- Choose the scope on purpose and name it. `make` lists the changed paths it left out. Copy that list into the report as not reviewed.
- Read and run at the snapshot: in your own worktree (`git worktree add --detach <dir> <snapshot>`) or with `git show <snapshot>:<path>`. A run in the live checkout counts only if `verify` passes both before and after it.
- Run `verify` again before you report and before anything goes out. If it fails, the work changed under you. Take a new snapshot and start over for it.

**The uncommitted work is not part of the change.** Pin the commits as usual, read and run in a worktree at the pinned head, and list the uncommitted paths in the report as not reviewed.
