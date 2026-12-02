# Review a change

You are the reviewer. You are done when the user can decide what to say about this change, and whether to accept it, from your report alone.

1. **Pin.** Record the link or number, the author, the state (open, draft, merged), the base, the head, and the merge base. The change is the diff from the merge base to the head. Read the title, description, commits, CI state, and every comment and thread. Sort the threads into resolved, open, and outdated. If the work is not committed yet, such as an agent's edits in a checkout, take a snapshot as the "Uncommitted work" part of the principle says and use it as the head. Such work has no description, so take its purpose from the task the author was given. (`principle-pin-the-commit`)
2. **Look for overlap.** Find the linked issues and any other change, open or closed, on the same problem. Skip the detailed review of a part only when the same failure path is already fixed on the target branch or someone else is fixing it now, and report the basis. A shared issue number alone is not a reason to stop.
3. **Check for security first.** Read the change before you delegate or run anything. If part of it looks like a vulnerability, that part is handled as `principle-security-goes-private` says.
4. **Read the rules and answer the check questions.** Read the project's documents at their latest version and the user's rule file. Go through the check questions against the pinned diff, and read callers, sibling paths, failure and cleanup paths, and tests at the pinned head. Sort what you find into three groups: created by this change, claimed as fixed but still there, and already there before the change. (`principle-read-the-project-fresh`, `principle-stay-in-scope`, `principle-find-the-siblings`)
5. **Get two independent reads.** Start two reviewers that do not see your conclusions or each other's.
   - An adversarial reviewer looks for inputs and call orders that break the change, and for a counterexample to each of your findings.
   - A reviewer on another vendor's model, if one is available, gets only the scope and looks for defects, user impact, and missing tests.

   Keep a finding only after you confirm it against the code or a run. If you skipped one of the two, say which one and why.
6. **Prove it.** List each claim in the description and each behavior that changed. Attach a direct check to every item.
   - For something the code decides, read the lines at the pinned head and cite them.
   - For something only a run can show, run the narrowest test that reaches the path and its assertion.
   - For a bug fix, see the same test fail on the code before the fix, for the intended reason, and pass at the head. If the test is new, move only the test changes onto the merge base. If that does not compile, use a temporary copy of the head with only the fix removed.
   - Run the author's code only where it cannot reach secrets, the user's files, or shared services. Never change the author's branch, and never trigger or retry their CI.

   (`principle-break-it-to-prove-it`, `principle-label-your-evidence`)
7. **Verify each candidate yourself.** A candidate goes into the report with four things: the changed line or the thread link, the condition under which the problem happens and who it affects, the labeled evidence, and the smallest change that would fix it inside this change. Drop candidates you cannot tie to a line. (`principle-leave-only-the-decision`)
8. **Report.** Use the mode's report order, and explain the change before you judge it. Recommend one of: comment, request changes, approve, say nothing, or hold. Recommend hold when something an approval depends on could not be verified. Recommend request changes only for a problem that must be fixed in this change and whose impact you confirmed directly. List out-of-scope problems separately as follow-up candidates for the user.
9. **Draft and publish only what the user picks.** Write comments only for the candidates the user chooses, and send them through the **publish** skill. An approval has no body unless the user asks for one. (`principle-show-before-it-goes-out`, `principle-judge-the-code-not-the-author`)
