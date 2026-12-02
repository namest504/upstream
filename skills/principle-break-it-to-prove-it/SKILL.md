---
name: principle-break-it-to-prove-it
description: "Apply when a change comes with tests or claims to fix something. Show that each test fails for the intended reason when the fix is taken away."
disable-model-invocation: true
---

# Break it to prove it

A test that passes after the fix says nothing until you have seen it fail without the fix. Reviewers know this and break things by hand. Do it before they have to.

- Revert the fixed lines, or move the new test onto the merge base, and run only that test. It must fail, and the failure message must point at the problem being fixed. Restore the change right away.
- One whole revert is not enough. List each claim in the description and pair it with one small break that makes a test fail: put a moved line back, undo one of several identical fixes, change a value the description says is unchanged. A claim with no pair needs a test, or it comes out of the description.
- Check that the assertion can be reached. Throw from the changed line and watch the test fail. An earlier guard that rejects the input, or an `if` around the assertion, gives you a test that cannot fail.
- Change the expected value to something wrong. If the test still passes, the assertion is too weak.
- A new test that passes without the fix must state in its assertions what it expects. If it cannot, drop it.
