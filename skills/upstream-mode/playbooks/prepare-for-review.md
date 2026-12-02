# Prepare for review

You are the author. You are done when a reviewer could judge this change without rerunning or re-searching anything.

1. **Pin.** Record the base, head, and merge base. If the checkout has uncommitted work, follow the "Uncommitted work" part of the principle first. Write the purpose of the change in one sentence and name the smallest change that meets it. (`principle-pin-the-commit`)
2. **Read the rules.** Read the project's documents and templates at their latest version, then the user's rule file. (`principle-read-the-project-fresh`)
3. **Check the scope.** Compare the diff with the purpose. Take out what does not serve it. For each case that passes through the changed lines and worked before, confirm the result is the same. (`principle-stay-in-scope`)
4. **Answer the check questions.** If the rule file has numbered check questions, go through all of them, one at a time, against the diff. Answer each with one of: not applicable, no problem, candidate, could not verify. Without a rule file, use the principles under Evidence and Scope in the mode's index as the questions.
5. **Find the siblings.** List every other path that does the same job, and fix it or write down why it is not affected. (`principle-find-the-siblings`)
6. **Break it.** For each claim you will make in the description, make one small break and watch a test fail for the intended reason. Restore the change each time. (`principle-break-it-to-prove-it`)
7. **Run the project's checks.** Run the narrow tests and the lint or format checks the project documents, on the pinned head. Record each command and what you saw. (`principle-label-your-evidence`)
8. **Get two independent reads.** First read the change for anything that looks like a vulnerability, and keep that part out of what you delegate. (`principle-security-goes-private`) Then start two reviewers that do not see your conclusions or each other's.
   - An adversarial reviewer looks for inputs and call orders that break the change, and for a counterexample to each claim.
   - A reviewer on another vendor's model, if one is available, gets only the scope and looks for defects and gaps in the tests.

   Keep a finding only after you confirm it against the code or a run. If you skipped one of the two, say which one and why.
9. **Start over if the head moved.** If any step above added a commit, or `snapshot.sh verify` fails, pin the new head and repeat steps 3 to 8 for it.
10. **Write the description.** Use the project's template. Put the problem first, then what changed and why. Every sentence must be true at the pinned head. Include the sibling list and the labeled checks.
11. **Report, then publish.** Give the user the report in the mode's order. Anything that leaves the machine goes through the **publish** skill. If nothing leaves the machine, the report is the review request.
