# extract-rules

> **Experimental.** Expect it to change.

Finds the business rules in existing code and writes them as testable Given/When/Then cards. Along the way it reports bugs, security problems, and tech debt that puts a rule at risk.

```text
/extract-rules src/billing
```

It runs only when you type it, and it needs no other plugin.

## Install

Claude Code:

```text
/plugin install extract-rules --marketplace thehexia/hot2go
```

Codex:

```bash
codex plugin marketplace add thehexia/hot2go
codex plugin add extract-rules@hot2go
```

Any other agent: copy [`skills/extract-rules`](skills/extract-rules/) into the folder where it keeps its skills.

## What it does

1. **Maps the code:** business areas, entry points, shared data and main flows.
2. **Reads it in slices** of up to about 1,000 lines, with a subagent for each.
3. **Searches for problems** in three separate passes: money and records, access and input, failure and upkeep.
4. **Joins what crosses modules,** such as a status that one module sets and another acts on.
5. **Checks every rule and finding** against the code with fresh subagents.
6. **Writes two files:** `docs/business-rules.md` and `docs/business-rules-findings.md`. Look at the second before you commit it, above all in a public repository.

It does not change or run your code. Above about 5,000 lines it tells you the plan and waits for a yes. Add `--thorough` for one rule per decision.

It is not a full security audit, and two runs can find different problems. The largest codebase it has been tried on has about 4,700 lines.

## Credits

Adapted from the rule extraction in [code-modernization](https://github.com/anthropics/claude-plugins-official/tree/main/plugins/code-modernization) by Anthropic, under the [Apache License 2.0](skills/extract-rules/LICENSE.md).
