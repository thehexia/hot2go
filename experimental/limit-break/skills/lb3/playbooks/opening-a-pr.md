# Opening a PR

You own what the reviewer reads. The PR description is the lasting record of the design, so write it as a spec of the finished change.

1. **Clean up.** Read the full diff against the branch it builds on. Remove debugging, leftovers, unrelated edits and any code comment you added that the rules do not allow. Keep its reason for the description. If the diff holds more than one reviewable change, split it before opening. Never work on the default branch: move to a new one first.
2. **Order the commits** so that each is one step and leaves the project working. Do not rewrite commits that others may have pulled.
3. **Run the project's checks** and the done check one last time, on the final code. Include any [formal check](../SKILL.md#formal-checks) that covers what you changed.
4. **Write the description** from the finished change, using the template below. Describe what the code does, not what you meant it to do. If a brief was agreed, start from it, and say where the result differs and which choices were assumptions. Follow the project's own PR template if it has one, and fit these sections into it.
5. **Push and open it** ready for review, against the branch it builds on. Use the project's stacking tool if it has one. Open a draft only if the project asks for that or something is known to be unfinished.

Do not start the [Babysit](babysit.md) playbook unless the user asks.

## Template

```markdown
## Why
The problem, and who has it.

## What changed
The change in a few sentences, from the user's or caller's side.

## Functional requirements
### FR1. <One thing the change must do>
<The rules in full: who or what triggers it, inputs, outputs, states, limits and errors.>

## Non-functional requirements
| ID | Quality | Requirement |
|---|---|---|
| NFR1 | <such as performance, security, privacy, reliability, compatibility, accessibility, observability, maintainability or cost> | <a limit or property someone can check> |

## Acceptance criteria
- **AC1** (FR1). **Given** <starting state>, **when** <action>, **then** <observable result>

## Design and tradeoffs
The chosen shape, the alternatives that were rejected, and why.

## Scope
What is left out on purpose, and what other code could be affected.

## Verification
| Check | Evidence | Result |
|---|---|---|
| <AC ID, or done check> | <command and output, or screenshot> | Pass / Fail / Not verified live |

## How this was made
- **Playbook:** <each one followed>
- **Helper skills:** <each one used, and what it changed or found>
- **Skipped:** <each playbook step or helper skill that applied but was not done in full, and why>
- **Subagents:** <how many, and for what>
```

- In a stack, describe only this PR's change. Start with a line naming the PR below it and what comes next.
- Write it by the rules in `../../unslop/SKILL.md`, then reread it once against them. They change the wording, not the sections or the detail.
- Be detailed enough that someone could rebuild the change from the requirements without reading the diff.
- Requirements say what the change must do. Acceptance criteria say how a reviewer can tell that it does.
- Give every functional and non-functional requirement at least one acceptance criterion, and every criterion a row under Verification.
- Cover failures and limits in the acceptance criteria, not only the usual path.
- List only the qualities the change affects. State targets it really has, and do not invent numbers.
- For a refactoring, the requirements state what was kept.
- Fill in How this was made from what you did, not from what the playbook says. Reading a skill is not using it. Write "none" where that is true.
- For a tiny change, use only Why, What changed, Verification and How this was made, a line or two each.
- Put long logs in a comment and link to it. Leave out secrets and personal data.

**Reply with:** each PR link in landing order, what it does, and anything not verified.
