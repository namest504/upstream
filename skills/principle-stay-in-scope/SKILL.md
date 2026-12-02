---
name: principle-stay-in-scope
description: "Apply when sizing a change, acting on review comments, or deciding what to raise in a review. One change does one thing, and only the problems this change made belong to it."
disable-model-invocation: true
---

# Stay in scope

Every extra line is a line a person has to read. A narrow scope keeps the review short.

## As the author

- One change has one purpose. Leave out unrelated refactors, cleanup of nearby lines, and fixes for warnings nobody asked about.
- Cases that worked before must behave the same after. List the cases that pass through the changed lines and compare the results before and after. If a working case changes, look for a smaller fix.
- If you are adding code to get around a conflict your own change created, the change is too wide.
- Act on a review comment in the scope and the way the reviewer asked. Read their words sentence by sentence, and ask before adding anything more.
- Take out a line that changes no behavior unless you can say in one sentence what it gives the reader.

## As the reviewer

- Judge what the change promises and what it really affects. Three kinds of problem belong to it: ones it created, regressions, and things it says it fixes but does not.
- A problem that would still be there if the change were reverted is a follow-up. Report it to your user separately. Do not ask the author to fix it.
- Do not repeat points that were already made, and do not raise matters of taste.
