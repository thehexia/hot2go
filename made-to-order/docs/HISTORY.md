# History and decisions

For an agent or person picking up work on the factory. It covers why things are the way they are, what was tried and dropped, and what
is still open. [README.md](../README.md) says how the factory works; where the two disagree, trust the README and the code.

Written 2026-12-27, at version 1.7.0.

## Where things stand

- The factory is a plugin called `factory`, for Claude Code and Codex. It lives in `made-to-order/` in the `hot2go` repository, whose root is its marketplace, `hot2go`.
  It moved there from `thehexia/made-to-order`, which is to be deprecated.
- It turns an idea into an OpenSpec proposal, the proposal into Jira cards, and each card into a checked, reviewed pull request.
- 1.7.0 is on `master`. No pull requests are open.
- It began in the owner's private `claudeflow` repository, which stopped at 1.3.0. All work happens here now.

## What the owner wants

These came up as direct requests or corrections. Hold to them.

1. **General, not specialized.** Fix a problem once, in the shared skills, for every AI tool. A Codex-only fix was rejected: "I want
   general purpose solutions for this factory. Stop trying to specialize."
2. **Their say goes into the spec, then hands off.** Ask real questions before the proposal, one at a time, each shaped by the last
   answer. After that, ask as little as possible.
3. **One pull request per card**, joined as a GitHub stack. Do not fold a feature into a single pull request.
4. **No approval for routine steps.** Commits, status moves, archiving and the expected git commands happen without asking. Guardrails
   limit what can run, instead of a prompt for each command.
5. **Merging stays with a person.**
6. **Rules belong in the repository.** If one tool behaves well because of its own memory or settings, move the rule into the skills so
   every tool gets it. That is how stacked pull requests came to be in 1.7.0.

When working on this repository, ask before committing or pushing. The owner has so far approved each change separately, and since 1.4.1 has
had them pushed straight to `master`. They prefer plain explanations: "card failed" confused them, because it is the code that fails.

## Decisions, and why

### A plugin, with a pane on top
The skills, gate and scripts work anywhere the plugin does, including the command line. The status pane is an extra for Claude Code and
nothing may depend on it.

### OpenSpec instead of Spec Kit (1.0.0)
It started on Spec Kit. The owner replaced it, worried that it would become too complicated and get in the way as models handle more of the
process themselves. The stages became propose, cards, build and archive. `/factory:migrate` is a one-time converter for old repositories.
Naming changes after the Epic key instead of the date was considered and dropped.

### Cards come from the task groups
Each `##` group in `tasks.md` is one Jira card and one pull request, so groups must be reviewable on their own. The card key and its
`Depends:` line are written back into `tasks.md`, which makes reruns safe.

### Scripts decide what can be decided (0.11.0)
`hooks/factory.py` works out stages, lints, archives and runs checks. The skills and the pane read its answer, so they cannot disagree.
Prefer adding to it over asking a model to work something out from files.

### An allowlist gate (0.5.0)
`hooks/gate.py` approves the exact command shapes the skills use, asks or blocks for a few risky ones, and leaves the rest to the tool's own
permission rules. It reads command text, so it guards against mistakes; it is not a security boundary.
Skills must therefore run each command alone, in the expected form. A new command in a skill usually needs a gate rule and a test.

### Checks belong to each repository (1.2.0)
`verify` in `.factory.json` is the extension point for a repository's own tests and linters. A pass is recorded for the exact committed code,
and the gate blocks a card's push and pull request without one.

### Settings that loosen something count only from GitHub's default branch
This covers `verify`, `jiraApproval` and `lowInput`. Otherwise an agent could edit `.factory.json` to approve itself. The catch is that
people forget to push the setting, and older worktrees need it merged in.

### One gate, two adapters (after 1.3.0)
`decide` in the gate holds the rules and knows nothing about vendors; `answer` puts the verdict in each tool's words. Facts about Codex
0.178.0 that shaped it, found by running it:

- It runs a call anyway when a `PreToolUse` hook answers "ask", so an ask becomes a block there.
- It skips hooks the user has not trusted in `/hooks`, and wants them trusted again after they change.
- Its hooks do not see answers given in a question tool. So `approve jira` has to be typed as a message, and lasts for that turn only.
- It reads `hooks/codex.json`, not `hooks/hooks.json`.
- A hook's `cwd` is the command's own folder, so builds need not start inside the worktree.

### One question at a time, for every tool (1.3.1 to 1.4.1)
This took three tries, so be careful when changing it:

1. 1.3.1 told Codex alone to ask in chat, from a separate `CODEX.md`. The owner rejected it as specialized.
2. 1.4.0 removed `CODEX.md` and gave all skills one identical `Working rules` section. The questions still failed in Codex.
3. 1.4.1 uses the owner's own wording: prefer a question tool that waits for the answer; if it is missing, refuses or returns early, ask in
   chat with lettered options and end the turn.

The cause of the 1.4.0 failure was never confirmed from a log. A test checks that the `Working rules` sections stay identical.

### Fewer stops: `jiraApproval` (1.5.0), then `lowInput` (1.6.0)
The owner first wanted cards created without approval, then found that `/factory:build all` should not be needed either. `lowInput` is
the one switch for both: accepting the proposal is the last step, and it runs until every card has a pull request. `jiraApproval` remains
for dropping only that one approval. Since nobody is there to ask, a card whose code cannot be finished is set aside with the cards
that depend on it, and choices the spec left open are listed in the pull request.

### Stacked pull requests (1.7.0)
Claude Code had been stacking them in the owner's test repository, most likely because of a note in its own memory; Codex had no such
note and opened plain ones. The rule is now in the build skill. Each card is based on the one before, always, not only in low input.
`gh stack link` is used with pull request numbers only, because given branches it would push and open pull requests without the checks.
A single pull request per feature was suggested and turned down.

### Feedback becomes a pull request here (1.10.0)
`/factory:feedback` turns a complaint or idea into a change to this repository, from whichever repository the user is in. It works in a temporary
clone, because an update overwrites the installed plugin. The user sees the full text first, since this repository is public and their work may
not be. The gate recognizes its exact push and PR so that low input asks about them instead of blocking.

### `FACTORY_UNATTENDED` removed (1.10.0)
1.9.0 gave low input the same blocking and kept the variable only for scheduled runs in repositories without low input. The owner wanted one
switch, so it is gone: unattended runs should use low input. Elsewhere the gate asks about an unexpected push or pull request.

## Not yet proven

The scripts and gate have tests. What a model does with the skills is only known from real runs, and these have not been confirmed:

- a whole feature in low input, in either tool
- the 1.4.1 question rule in Codex
- `gh stack link` run by Codex (Claude Code has used the same command successfully)
- the reviewer as a subagent in Codex
- `/factory:feedback` from start to end, in either tool, and through a fork
- continuing a stack after some of it has merged and GitHub has rebased the rest

## Open

- **Checks in GitHub Actions.** The idea: `/factory:setup` adds a workflow that runs the default branch's `verify` list on each pull request,
  so the checks do not depend on the agent's machine. The owner agreed to it, but the session's permission system blocked the attempt and nothing was
  written. Ask the owner before picking it up.

Nothing else that was asked for is outstanding.

## Working on it

Run these from `made-to-order/`, all before every commit:

    python3 hooks/test_gate.py
    python3 hooks/test_factory.py
    python3 hooks/test_convert_tasks.py
    claude plugin test .
    claude plugin validate .
    claude plugin validate ..

- Put the same version in `.claude-plugin/plugin.json` and `.codex-plugin/plugin.json`; a test compares them. New behavior is a minor
  version, a fix is a patch.
- The `hot2go` root has two marketplace files: `.claude-plugin/marketplace.json` for Claude Code and
  `.agents/plugins/marketplace.json` for Codex. Keep the marketplace name, plugin name and path the same in both.
- Change `Working rules` in all eight `skills/*/SKILL.md` files at once.
- After a release, both tools need the plugin updated and a new session. Codex users also check `/hooks`.
- This repository is public, so keep private details out of files and commits. Commit with a GitHub no-reply address.
- Push only `main` or a working branch. Never use `git push --all`, `--mirror` or `--tags` from the original clone: it also holds old
  history from the private repository.
