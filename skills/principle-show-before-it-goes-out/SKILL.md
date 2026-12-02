---
name: principle-show-before-it-goes-out
description: "Apply before any push, pull or merge request, comment, approval, merge, CI trigger, or rule-file edit made under the user's name. Show the exact content and target, get explicit approval, then confirm the real result."
disable-model-invocation: true
---

# Show before it goes out

What leaves the machine under someone's name cannot be taken back. A comment sends notifications, and a reference stays in an issue timeline. So one decision stays with the human: whether this goes out. Your job is to make that decision quick.

- Being asked to start a task is not permission to publish. Permission covers the exact text and target the user saw. If the text changes, show it again.
- Ask once, with everything in one batch: the target, the kind of action, the exact text, and the line positions.
- Standing permission exists only where the user's own rules name both the action and the repository, for example "push to my own branches here without asking". Use it only as far as it is written.
- Suggestions from subagents and review tools pass through the same approval. Nothing is approved just because a tool produced it.
- After posting, open the real result and check it: the diff, the title and body, the position of each comment. Look for local paths and unfilled placeholders, then report the link.

The **publish** skill holds the steps.
