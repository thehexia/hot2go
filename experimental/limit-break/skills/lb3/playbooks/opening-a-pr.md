# Opening a PR

You own what the reviewer reads. The PR description is the lasting record of the design, so write it as a spec of the finished change.

1. **Clean up.** Read the full diff against the base branch. Remove debugging, leftovers and unrelated edits. Never work on the default branch: move to a new one first.
2. **Order the commits** so that each is one step and leaves the project working. Do not rewrite commits that others may have pulled.
3. **Run the project's checks** and the done check one last time, on the final code.
4. **Write the description** from the finished change, using the template below. Describe what the code does, not what you meant it to do. Follow the project's own PR template if it has one, and fit these sections into it.
5. **Push and open it** ready for review. Open a draft only if the project asks for that or something is known to be unfinished.

Do not start the [Babysit](babysit.md) playbook unless the user asks.

## Template

```markdown
## Why
The problem, and who has it.

## What changed
The change in a few sentences, from the user's or caller's side.

## Behavior
### <Requirement: one thing that must be true>
- **Given** <starting state>, **when** <action>, **then** <observable result>

## Design and tradeoffs
The chosen shape, the alternatives that were rejected, and why.

## Scope
What is left out on purpose, and what other code could be affected.

## Verification
| Check | Evidence | Result |
|---|---|---|
| <scenario or done check> | <command and output, or screenshot> | Pass / Fail / Not verified live |
```

- Give every behavior scenario a row under Verification.
- Cover failures and limits in the scenarios, not only the usual path.
- For a refactoring, the scenarios state the behavior that was kept.
- For a tiny change, use only Why, What changed and Verification, a line or two each.
- Put long logs in a comment and link to it. Leave out secrets and personal data.

**Reply with:** the PR link, what it does, and anything not verified.
