---
name: publish
description: "Use before anything leaves the machine under the user's name, in any repository: a push, a pull or merge request, a review, a comment, a reply, an approval, a merge. Drafts the text, shows the exact content and target for approval, rechecks the head, posts, and confirms the real result."
---

# Publish

This skill is the last step before something goes out under the user's name. It does not decide what to say. The review or the preparation work did that already. Use the forge's own tool for the repository, such as `gh` or `glab`.

The project's documents and the user's rule file outrank this skill. If either one sets a posting procedure, follow it.

## Steps

1. **List what will go out.** For each item, write down three things.
   - The target: the repository, the PR or MR, and the thread or the file and line.
   - The kind: push, open a PR or MR, edit a description, review comment, reply, approve, request changes, merge.
   - The exact content. For a push, that is the local branch, the remote branch, and the commits. For an approval with no text, write "no body".
2. **Write the text.** Use the `tpo-writing` skill if it is installed. Otherwise follow "The text" below. Then check the wording with the `humanizer` skill if it is installed, and compare the facts and the requests before and after. If the user's rules require a writing check that you cannot run, do not post. Tell the user.
3. **Show it and get approval.** Show every item from step 1 in one batch and wait for an explicit yes. A request to do the task was not that yes. If the user's rules give standing permission for this action in this repository, say that you are using it and go on. If any text changes after approval, show it again.
4. **Recheck right before posting.** Look at the state of the PR or MR, the base, the merge base, the head, the line positions, and any new comments. If the head or base moved, or a new comment makes an item wrong or a duplicate, stop, recheck that item, and show the new draft. For a push, confirm that the remote head is an ancestor of what you are pushing, and use a normal push. If the work was reviewed as a snapshot, the commit you push must hold the same content: `git diff --quiet <snapshot> <commit>` has to succeed.
5. **Post exactly what was approved.** Put each code comment on its line and each reply in its own thread. Add nothing the user did not see: no labels, no mentions, no reviewer requests.
6. **Confirm the real result.** Open what you posted on the forge. Check the kind, the body, and the position of each comment, and for a push or a PR check the diff, the title, and the description. Look for local paths and unfilled placeholders. Give the user the link.
7. **Leave posted text alone.** Do not edit a posted comment to change a word or a symbol. If something is wrong in substance, tell the user and propose the fix.

## The text

- Write only facts the user gave you or that you verified. Do not add a reason that sounds likely or a promise the user did not make.
- Start with the point and keep it short. One message covers one thing. Stop when you are done, with no closing offer.
- Use plain words and short sentences in the project's language. Do not use dashes as punctuation. Use backticks only for identifiers.
- Answer each review comment in its own thread. Say what was done: fixed, handled separately (with the link), or not changed (with the reason).
- As a reviewer, write the condition you observed, the result, and the one change you are asking for. Ask instead of ordering. Mark small points with `nit:`.
- For a description, a title, or an issue, open the project's template and follow its headings, checkboxes, and title format.
