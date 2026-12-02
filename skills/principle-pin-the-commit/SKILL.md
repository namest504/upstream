---
name: principle-pin-the-commit
description: "Apply at the start of any review or verification, and again right before anything is posted. Record the base and head commits, read and run everything at those commits, and stop if the head moved."
disable-model-invocation: true
---

# Pin the commit

Every statement about a change is a statement about two commits. Record the base, the head, and their merge base before you read anything. The change under review is `git diff <base>...<head>`. The head compared with today's main branch is a different diff.

- Read callers, sibling code, and tests at the pinned head. The checkout that happens to be open may be on another commit.
- Before you report a run, confirm that it ran on the pinned head.
- When you cite an earlier decision, check its date. Something that happened later cannot be the reason for it.
- When a commit is added, verification and review start over for the new head.
- Right before posting, look at the head again. If it moved, or a new comment already covers your point, stop and recheck.
