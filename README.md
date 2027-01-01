# hot2go

## Directories

| Directory | Description |
|---|---|
| [`made-to-order/`](made-to-order/) | The `factory` plugin for Claude Code and Codex. It runs a software factory on top of [OpenSpec](https://github.com/Fission-AI/OpenSpec): Jira cards from `tasks.md`, then one reviewed pull request per card. |

## Experimental

Plugins under `experimental/` are unfinished and may change or be removed at any time.

| Directory | Description |
|---|---|
| [`experimental/limit-break/`](experimental/limit-break/) | The `limit-break` plugin, meant to work with any coding agent. `/lb3 <goal>` picks a playbook and follows it through to verified work. |
| [`experimental/extract-rules/`](experimental/extract-rules/) | The `extract-rules` plugin, a single skill that finds the business rules in existing code, and the bugs and security problems around them. |

## Skills

Commands are written the way Claude Code takes them. In Codex, type `$` instead of `/`. After adding, renaming or removing a skill, update this list and run `./scripts/check-skills.sh`.

### factory

| Skill | What it does |
|---|---|
| [`/factory:setup`](made-to-order/skills/setup/SKILL.md) | Sets up the factory in a repository: OpenSpec, the Jira project and `.factory.json` |
| [`/factory:feature`](made-to-order/skills/feature/SKILL.md) | Starts a feature with its Jira Epic, worktree and OpenSpec proposal |
| [`/factory:cards`](made-to-order/skills/cards/SKILL.md) | Turns the accepted proposal's `tasks.md` into Jira cards, one per task group |
| [`/factory:build`](made-to-order/skills/build/SKILL.md) | Implements cards, with one branch and one reviewed pull request each |
| [`/factory:next`](made-to-order/skills/next/SKILL.md) | Does the next stage for the current feature |
| [`/factory:sync`](made-to-order/skills/sync/SKILL.md) | Moves Jira cards to match their branches and pull requests |
| [`/factory:migrate`](made-to-order/skills/migrate/SKILL.md) | Converts a repository's Spec Kit features to OpenSpec, once |
| [`/factory:feedback`](made-to-order/skills/feedback/SKILL.md) | Opens a pull request that improves the factory itself |

### limit-break (experimental)

| Skill | What it does |
|---|---|
| [`/lb3`](experimental/limit-break/skills/lb3/SKILL.md) | Takes a goal, picks a playbook and carries it through to verified work |
| [`/lb3-charge`](experimental/limit-break/skills/lb3-charge/SKILL.md) | Interviews you about what to build and agrees on a short brief |
| [`/architect`](experimental/limit-break/skills/architect/SKILL.md) | Settles the shape of a change before it is written |
| [`/arena`](experimental/limit-break/skills/arena/SKILL.md) | Has several agents attempt the same task, then combines the best parts |
| [`/interrogate`](experimental/limit-break/skills/interrogate/SKILL.md) | Has fresh reviewers try to break a finished change |
| [`/how`](experimental/limit-break/skills/how/SKILL.md) | Explains how a part of the code works |
| [`/why`](experimental/limit-break/skills/why/SKILL.md) | Finds the recorded reasons behind code or a decision |
| [`/verify-setup`](experimental/limit-break/skills/verify-setup/SKILL.md) | Creates a project skill that runs the real app and shows whether its features work |
| [`/lb3-scholar`](experimental/limit-break/skills/lb3-scholar/SKILL.md) | Proves one important property of the code with a formal check |
| [`/lb3-meteor`](experimental/limit-break/skills/lb3-meteor/SKILL.md) | Finds what a change could break outside its own diff |
| [`/lb3-mentor`](experimental/limit-break/skills/lb3-mentor/SKILL.md) | Teaches you a topic by asking questions, and tracks your level in each part |
| [`/unslop`](experimental/limit-break/skills/unslop/SKILL.md) | Rewrites text in plain words, without AI habits |
| [`/lb3-feedback`](experimental/limit-break/skills/lb3-feedback/SKILL.md) | Opens a pull request that improves limit-break itself |

### extract-rules (experimental)

| Skill | What it does |
|---|---|
| [`/extract-rules`](experimental/extract-rules/skills/extract-rules/SKILL.md) | Finds the business rules in existing code and writes them as testable cards, and flags bugs, security problems and risky tech debt on the way |
