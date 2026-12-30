# Working in this repository

These rules are for every coding agent. `CLAUDE.md` only imports this file, so make changes here.

This repository is public. Keep private details out of files, commits, branch names and PRs.

## Evaluate skills before a PR

**Required.** Do not open a PR that changes a skill until you have evaluated it. A skill change is any edit to what an agent reads or runs when it uses a skill: `SKILL.md`, playbooks, references, agent instructions and scripts. READMEs, version numbers and typo fixes that cannot change behavior are exempt.

Only the user can waive this. If you cannot run an evaluation, stop and say why. If they waive it, write that in the PR.

### 1. Have a case for it

Cases are plain files that any agent can run, in `<plugin>/evals/<case>/`:

- `prompt.md`: what a user would type, with settings such as `runs: 3` in its frontmatter
- `graders/<name>.md`: what must be true of the result. `type: regex` and `type: tool_used` are fixed checks, and `type: llm` holds criteria for a reader to judge

Look for cases that cover the behavior you are changing. Add one if there is none. If the change could make the skill act where it should not, add a case for that too. Write the case before you see how the new wording does, and do not weaken it to get a pass.

### 2. Run old and new

Run each case three times on the version from the base branch and three times on yours.

- Start a fresh agent for each run, in an empty throwaway folder, with only that version of the skills. It must not see this conversation, the other version or the graders.
- Do not tell it that this is a test.
- Give it only the permissions the case needs. No case may push, open a PR or message anyone.

| Agent | How to run |
|---|---|
| Claude Code | `claude plugin eval <plugin folder> --case <case> --ablation none --trust-plugin --no-publish --json <file>`. Check out the base branch in a separate worktree for the old version, and copy the case into it |
| Codex | Copy the plugin's `skills/*` into `.agents/skills/` in the throwaway folder, then `codex exec --ephemeral --ignore-user-config --skip-git-repo-check -s read-only "<prompt>"`. Use `-s workspace-write` if the case has to write files |
| Others | The same as Codex, with your agent's non-interactive command |

Prompts name skills the way Claude Code does, such as `/limit-break:lb3`. Use your own agent's form, such as `$lb3`.

### 3. Grade

A run passes only if every grader in it passes. In the `claude plugin eval` results, that is `passRate`. Do not go by `score` or the exit code, which average the graders and can hide one that always fails.

Apply the fixed checks first. For `llm` criteria, `claude plugin eval` does the judging. Otherwise give the criteria and the outputs to a fresh agent, without saying which version each came from. Then read the outputs yourself, since a judge can be wrong. It sees only what the grader file tells it, so prefer fixed checks where one will do.

It passes when the new version passes at least two of three runs in every case, and does no worse than the old one. A case for new or fixed behavior should fail on the old version. If it passes there too, the case does not show that your change did anything: fix the case, or say so in the PR.

If it fails, change the skill and run it again.

### 4. Report it in the PR

Add this section, with failures included:

```markdown
## Skill evaluation
| Case | Old | New |
|---|---|---|
| <case> | <passed>/3 | <passed>/3 |

Run with <agent, version and model>. <What was not evaluated, and anything surprising in the outputs.>
```

Results count only for the agent and model they were run on.
