# upstream

Review is where work waits for a person. Agents write changes faster than people can read them, so the queue grows on the human side.

upstream is a set of agent skills that does the checking before a person has to. It reverts the fix to see the test fail, looks for other code paths with the same bug, and reads the project's own rules. Its report says which results it ran and which it only read, so the reviewer can judge the change without redoing that work.

You can use it on either side of a review, in any repository:

- your change, before a maintainer or a teammate looks at it
- someone else's pull request or merge request, before you spend time on it
- a change an agent wrote for you, before you accept it

## Install

The repository is private for now, so git on your machine needs access to it.

```text
/plugin marketplace add namest504/upstream
/plugin install upstream@upstream
```

## Use

Start a task with the mode skill. In Claude Code the name carries the plugin prefix.

```text
/upstream:upstream-mode get this branch ready for review
/upstream:upstream-mode review PR 1234 in apache/pulsar
/upstream:upstream-mode review what the agent changed on this branch before I merge it
```

The mode pins the commits, works out whether you are the author or the reviewer, reads the rules that apply, and follows one of two playbooks. Its report ends with the decisions that are left for you, each with its evidence and a recommendation.

It posts nothing without your approval. The `publish` skill shows the exact text and target first, and checks the real result afterwards.

## Skills

| Skill | What it does |
|---|---|
| `upstream-mode` | Entry point. Holds the principle index, the two playbooks, the brief that subagents read first, and a script that freezes uncommitted work so it can be reviewed like a commit. |
| `publish` | The last step before a push, a PR or MR, a comment, or an approval. |
| `principle-*` | Eleven short rules. The mode reads one when a step needs it. |

## Principles

| Principle | In one line |
|---|---|
| Leave only the decision | Do every check you can, so the person only has to decide. |
| Pin the commit | Read, run, and post against the same base and head. |
| Label your evidence | Mark each claim as run, read, or not verified. |
| Break it to prove it | A test counts once you have seen it fail without the fix. |
| Find the siblings | Account for every path that does the same job. |
| Stay in scope | One change does one thing. |
| Read the project fresh | Read the project's rules and templates at their latest version. |
| Show before it goes out | Show the exact text and target, and get a yes, before anything is posted. |
| Add, don't rewrite | Add commits on top of what reviewers have already seen. |
| Judge the code, not the author | Review what the code does, and do not guess who or what wrote it. |
| Security goes private | Stop and use the private channel when something looks like a vulnerability. |

## Your own rules

Project documents and your own rule file for a repository both outrank this stack. Where they differ, the stricter one applies. The mode looks for a rule file where your global instructions say it is. `~/.claude/rules/<repository name>.md` is a common place.

## Status

So far this has the principles, the mode with two playbooks (prepare for review, review a change), and `publish`. Still to come: tools that collect a project's past reviews and turn them into check questions, a script for the revert-and-rerun proof, and a setup skill.

After changing the snapshot script, run `bash tests/snapshot.test.sh`.
