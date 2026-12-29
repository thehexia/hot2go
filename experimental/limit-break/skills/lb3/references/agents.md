# Agent adapters

The playbooks name no tools or models. This page maps them to each coding agent. If yours is missing, use its nearest equivalent.

## Tiers

| Tier | Claude Code (`model` on the Agent tool) | Codex and others |
|---|---|---|
| Strong | `opus` | Current model, high reasoning effort |
| Standard | `sonnet` | Current model, medium reasoning effort |
| Cheap | `haiku` | Current model, low reasoning effort |

When a skill asks for different models, mix the strong one with a second strong model: `fable` in Claude Code, or whatever else your agent offers at that level. Do not use a weaker tier just to be different.

A model the user or project names wins. If a setting is unavailable or rejected, leave it out so that the subagent uses your own model.

## Tools

| Need | Claude Code | Codex and others |
|---|---|---|
| Start a subagent | Agent tool | The subagent tool, if the session has one |
| Own worktree for the session | `EnterWorktree`, which also moves the session there | `git worktree add`, then work in that folder |
| Separate worktree for a subagent | `isolation: "worktree"` | `git worktree add` |
| Track steps | The session's task list | The plan tool |
| Wait for a long command | Run it in the background | Run it and wait, or check back at intervals |

## GitHub

Use `gh`. For another host, use its own command-line tool.
