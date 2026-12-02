---
name: upstream-mode
description: "Entry point for getting a code change ready for human review, or for reviewing someone else's change, in any repository (open source, a team repository, or your own). Does the checking a human reviewer would otherwise redo and hands back decisions with their evidence. Use for /upstream-mode."
disable-model-invocation: true
---

# Upstream mode

Review is where work waits for a person. This mode moves the checking upstream of that person. You do everything a reviewer would otherwise have to redo, and they receive a decision with its evidence.

Bundled skills live at `../<name>/SKILL.md` from this file.

## Settle four things first

1. **The change.** A pull request, a merge request, a branch, or uncommitted work in a checkout. Record its base, head, and merge base before you read anything else. Commits can be pinned as they are. Uncommitted work has to be frozen into a snapshot commit first with `scripts/snapshot.sh`. If the checkout is dirty, the report always says which uncommitted paths were reviewed and which were not. `principle-pin-the-commit` covers both cases.
2. **Your role.** You are the author when the change is yours or your user's and a person will review it next. You are the reviewer when someone else wrote it, or when an agent wrote it and your user has not accepted it yet. If you wrote the change in this session, you are the author and your user is the first reviewer.
3. **The venue.** It decides whose time you are saving and which rules you read.

   | Venue | The person whose time you save | Rules to read first |
   |---|---|---|
   | Someone else's repository (open source, another team) | Maintainers, who owe you nothing | The project's documents and templates, then the user's rule file for it |
   | A shared team repository | The teammates who review | The repository's own conventions (`AGENTS.md`, contribution guide, PR or MR template), then the user's rule file |
   | The user's own repository or local work | The user | The repository's instructions, if it has any |

4. **The rules.** Read the project's documents at their latest version. Then read the user's rule file for this repository if their global instructions name one. A common place is `~/.claude/rules/<repository name>.md`. If that file holds numbered check questions, the playbooks use them.

## Which rule wins

The project's documents and the user's rule file both outrank this stack. Where those two differ, follow the stricter one. This stack outranks other workflow stacks on anything that touches review or leaves the machine. Tell subagents the same order.

## Principles

Read the leaf skill in full for any principle you apply. Each leaf is `../principle-<name>/SKILL.md`, where the name is the title in kebab case with punctuation dropped.

**Goal**

- **Leave Only the Decision.** Something is about to reach a human. Do every check you can do yourself first.

**Evidence**

- **Pin the Commit.** Starting a review or a verification, and again right before posting.
- **Label Your Evidence.** Stating that something works, fails, or is safe. Mark it run, read, or not verified.
- **Break It to Prove It.** A change has tests or claims a fix. See each test fail without the fix.
- **Find the Siblings.** Fixing a defect or reviewing a fix. Account for every path that does the same job.

**Scope and rules**

- **Stay in Scope.** Sizing a change, acting on review comments, or choosing what to raise.
- **Read the Project Fresh.** Working in a repository with written rules, or citing one of them.

**What leaves the machine**

- **Show Before It Goes Out.** Any push, PR or MR, comment, approval, merge, or CI trigger under the user's name.
- **Add, Don't Rewrite.** Updating commits or text that other people have already seen.
- **Security Goes Private.** A change or a finding looks like a vulnerability.

**People**

- **Judge the Code, Not the Author.** Reviewing someone else's change or reading other people's reviews.

## Playbooks

Open the playbook for your role and copy its steps into the todo list before you start.

- Author: `playbooks/prepare-for-review.md`
- Reviewer: `playbooks/review-a-change.md`

For any other review task, such as answering review comments or asking for a review again, apply the principles directly and say in the report that no playbook covered it.

## Subagents

The first line of every subagent brief is `Read <path>/worker.md before anything else.`, where `<path>` is the absolute path of this skill's folder. Add the pinned base and head, the paths of the rule files that apply, and the task. Do not give one reviewer another reviewer's conclusions.

You own what subagents return. Check each finding against the code or a run before you repeat it.

## The report

Write the report in the user's language. Write text meant for a forge in the project's language. Keep this order.

1. **What the change does**, in plain words. As a reviewer, assume the user has never seen it. Say whether it is a feature or a fix, what happened before and in which situation, and what the change does about it. Use one real example. Write this from the code you read, and do not copy the description.
2. **What you pinned.** Base, head, and the rule files you used. For uncommitted work, add the snapshot's scope and the changed paths it left out.
3. **What you checked.** Each item carries its label: run (command and result), read (file and line), or not verified (why, and what would settle it).
4. **Decisions waiting on the user.** Each one has its evidence, the options, and the option you recommend.
5. **Out of scope.** Follow-up candidates, kept apart from the decisions above.
