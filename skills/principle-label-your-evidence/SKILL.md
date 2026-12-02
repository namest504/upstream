---
name: principle-label-your-evidence
description: "Apply whenever you state that something works, fails, or is safe. Mark each claim as run, read, or not verified, and claim no more than the check covered."
disable-model-invocation: true
---

# Label your evidence

A reviewer who cannot tell what you checked has to check everything again. Put one of three labels on each claim.

- **Run.** You executed it on the pinned commit. Give the command and what you saw.
- **Read.** You concluded it from the code or the docs at that commit. Give the file and line.
- **Not verified.** Say why, and give the command or comparison that would settle it.

Keep each claim as small as its check.

- A mock is not the real store, and one module is not the whole build. Say which one you used.
- A compile failure, a skipped test, and a cached result are not runs.
- Report repeated runs as counts, such as "failed 30 of 30". Leave out "always", "never", and "guaranteed".
- The author's own report, existing CI, and another reviewer's opinion tell you where to look. You still have to look.
- Never present something you read as something you ran.
