---
name: principle-find-the-siblings
description: "Apply when fixing a defect or reviewing a fix. Find every other path that does the same job, and state for each one whether it is fixed here, fixed elsewhere, or not affected."
disable-model-invocation: true
---

# Find the siblings

A bug in one path usually lives in its siblings too. If you do not look, the reviewer will, and the result comes back as a review comment.

- Start in the same method: early returns, error branches, the other arm of the condition.
- Then look for overrides, parallel implementations (sync and async, servlet and reactive, client and server), and other modules that do the same job. Search the repository for the method name and the key strings.
- Follow what stays behind after a failure. Caches, queues, and state fields may still hold the old value.
- Write the list into the description. Each path gets one of three answers: fixed in this change, fixed in another change (with the link), or not affected (with the reason).
