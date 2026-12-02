---
name: principle-add-dont-rewrite
description: "Apply when updating a branch, a commit, or a posted message that other people have already seen. Add on top of shared history and shared text instead of rewriting them."
disable-model-invocation: true
---

# Add, don't rewrite

When a reviewer has read your commits, a rewrite makes them read everything again. A new commit on top lets them read only what changed.

- Once a review has started, do not rebase, force-push, or amend pushed commits. Bring in the main branch with a merge, and fix things with new commits.
- Amend, cherry-pick, and reset only commits that exist on your machine alone. Check that before you use them.
- Push with a normal push. First confirm that the remote head is an ancestor of what you are pushing.
- Do not edit a posted comment to change a word or a symbol.
- Keep issue numbers out of commit messages. Each amend or cherry-pick adds one more reference to the issue's timeline. Put the number in the PR or MR description, once.
- Do not push an empty commit to rerun CI. Use the way the project documents.
- Some projects ask for the opposite, such as a squash before merge. Then the project's rule wins. Do it when the project asks, and tell the reviewer what changed since they last looked.
