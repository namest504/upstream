---
name: principle-judge-the-code-not-the-author
description: "Apply when reviewing someone else's change or reading other people's reviews. Judge what the code does. Do not guess who or what wrote it, and do not blame a change for failures it did not cause."
disable-model-invocation: true
---

# Judge the code, not the author

A review answers one question: is this change right? A guess about the author gives nobody anything to act on, and it costs trust.

- Never conclude from tone or wording that a change or a review was written by AI. A review from a person's account is that person's judgment.
- Write about the code. Leave out "obviously", "always", "never", and sarcasm.
- A failing CI run does not show that this change caused it. Find the cause before you say so.
- Do not explain an author's own bug back to them, and do not diagnose their CI for them unless they ask.
- Praise only what is good, and keep it short.
