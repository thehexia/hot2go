# limit-break

> **Experimental.** Expect the playbooks and names to change.

Type `/lb3` with a goal. It picks the matching playbook, follows the same steps each time, and proves that the result works.

```text
/lb3 users get two notifications after a retry. find out why and fix it
```

It runs only when you type it.

## Install

Claude Code:

```text
/plugin install limit-break --marketplace thehexia/hot2go
```

Codex, from a clone of this repository:

```bash
./experimental/limit-break/install-codex.sh
```

This copies the skills to `~/.agents/skills`, so that you can type plain `$lb3` in any project. To put them in one project instead, give its folder: `install-codex.sh <project>/.agents/skills`.

To update, pull and run it again. It replaces the skills it installed, including any edits you made to them, and stops if a different skill already has one of the names.

You can install it as a Codex plugin instead, but Codex then puts the plugin's name in front: `$limit-break:lb3`. Use one or the other, or every skill shows up twice.

```bash
codex plugin marketplace add thehexia/hot2go
codex plugin add limit-break@hot2go
```

## Playbooks

| Kind | Playbooks |
|---|---|
| Coding | [Feature](skills/lb3/playbooks/feature.md), [Bug fix](skills/lb3/playbooks/bug-fix.md), [Refactoring](skills/lb3/playbooks/refactoring.md), [Prototype](skills/lb3/playbooks/prototype.md) |
| Understanding | [Investigation](skills/lb3/playbooks/investigation.md), [Multi-phase plan](skills/lb3/playbooks/multi-phase-plan.md) |
| Shipping | [Opening a PR](skills/lb3/playbooks/opening-a-pr.md), [Babysit](skills/lb3/playbooks/babysit.md), [Autonomous run](skills/lb3/playbooks/autonomous-run.md) |

## Helper skills

The playbooks use these, and you can call them yourself.

| Skill | What it does |
|---|---|
| [`lb3-charge`](skills/lb3-charge/SKILL.md) | Interviews you about what to build and agrees on a short brief |
| [`architect`](skills/architect/SKILL.md) | Compares two shapes for a change before any code |
| [`arena`](skills/arena/SKILL.md) | Has several agents attempt the same task separately, then combines the best parts. `architect` uses it for large or contested designs |
| [`interrogate`](skills/interrogate/SKILL.md) | Has fresh reviewers try to break a finished change |
| [`how`](skills/how/SKILL.md) | Explains how code works |
| [`why`](skills/why/SKILL.md) | Finds the recorded reasons behind it |
| [`verify-setup`](skills/verify-setup/SKILL.md) | Creates a project skill that runs the real app and collects proof |
| [`lb3-scholar`](skills/lb3-scholar/SKILL.md) | Proves one important property with a formal check, such as a TLA+ model, and leaves a project skill that reruns it |
| [`unslop`](skills/unslop/SKILL.md) | Rewrites text in plain words, without AI habits. `/lb3` writes its replies and PRs by the same rules |

### On its own

No playbook runs these. Call them when you want them.

| Skill | What it does |
|---|---|
| [`lb3-meteor`](skills/lb3-meteor/SKILL.md) | Finds what a change could break outside its own diff, and proves the one fact that makes it safe |
| [`lb3-mentor`](skills/lb3-mentor/SKILL.md) | Teaches you a topic by asking questions, one at a time, and tracks your level in each part. Say `save state` to carry on in another session |

## What to expect

- **It asks before building only when it has to.** If your goal leaves a choice that only you can make, `/lb3` interviews you first. If the goal looks like several PRs, it offers to write a plan for you to review first. Otherwise it states its assumptions and starts. For a rough idea, run `/lb3-charge <idea>` yourself: it stops at the brief.
- **It opens PRs without asking.** It stops only before steps that cannot be undone, such as deploying or deleting data. It never merges.
- **It works in its own git worktree,** so your checkout stays as it is and several sessions can run at once. After the merge, `/lb3 clean up worktrees` removes the old ones.
- **Subagents write the code** and the main agent reviews it. Tiny edits are made directly.
- **It adds no code comments.** The reasons go in the commits and the PR. Comments that a tool or your project requires are the exception, and existing ones stay.
- **It splits large work into several PRs,** one reviewable change each, and stacks one on another only when it needs it.
- **The PR description is the spec.** It is written at the end and covers functional and non-functional requirements, acceptance criteria, design, scope and evidence. It ends with how the change was made: the playbook, the helper skills, the steps that were skipped and the subagents.
- **If the app cannot be run, it builds a way to run it first,** in a separate PR.
- **Formal proofs are optional.** Run `/lb3-scholar <code or property>`, or leave it empty to have it find the riskiest target and check with you first. After that, `/lb3` reruns the check when a change touches the code it covers.

## Feedback

When a skill does something wrong or could be better, run `/lb3-feedback <what happened>` (`$lb3-feedback` in Codex), best in the session where it happened.

It finds the cause in the plugin's files, changes them in a temporary clone, and [evaluates](../../AGENTS.md#evaluate-skills-before-a-pr) the new wording against the old. It then shows you the change and the pull request's text. Once you agree, it opens a pull request to `thehexia/hot2go`, using a fork if you have no write access.

That repository is public. The skill leaves out details of your work, but check the text before you agree. It needs the [GitHub CLI](https://cli.github.com), signed in.

## Agent support

| Agent | Manifest | Command |
|---|---|---|
| Claude Code | [`.claude-plugin/plugin.json`](.claude-plugin/plugin.json) | `/lb3` |
| Codex | [`.codex-plugin/plugin.json`](.codex-plugin/plugin.json) | `$lb3`, or `$limit-break:lb3` as a plugin |

The skills are plain Markdown and name no tools or models. The one exception is [`agents.md`](skills/lb3/references/agents.md), which maps them to each agent. To support another agent, add its manifest and a column there.

## Credits

Inspired by [pstack](https://github.com/cursor/plugins/tree/main/pstack) by Lauren Tan. The text here is written from scratch, except for `lb3-mentor`. That is adapted from [socratic-tutor](https://github.com/janestreet/agent_skills/tree/master/socratic-tutor) by Jane Street, under the [MIT License](skills/lb3-mentor/LICENSE.md).
