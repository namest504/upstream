---
name: principle-security-goes-private
description: "Apply the moment a change or a finding looks like a security vulnerability. Stop delegating, running, and publishing that part, and send it through the project's private reporting process."
disable-model-invocation: true
---

# Security goes private

A vulnerability written into a public review is disclosed. Check for one before you delegate or run anything: read the change and your candidate findings first.

- Do not hand the suspect part to subagents or outside review tools. Give them only the diff and code you have confirmed are unrelated, without links that lead back to the rest. If you cannot separate it or limit what the tool can reach, do not delegate.
- Review the suspect part yourself, by reading, from the defender's side.
- Do not build or share exploit inputs or reproduction steps. Do not write them in a public review.
- If a report is needed, the user confirms the problem themselves and sends it through the private channel in `SECURITY.md` or the team's equivalent.
- If the suspicion appears midway, stop delegation and execution for that part at once.
- Run other people's code only where it cannot reach secrets, the user's files, or shared services.
