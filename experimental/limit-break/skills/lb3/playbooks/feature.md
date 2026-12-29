# Feature

You own the design and the proof. The result is new behavior that you have seen working.

1. **Trace.** Read the code the feature touches, including its callers. Use `../../how/SKILL.md` when the area is unfamiliar.
2. **Check the goal.** Look for gaps as `../../lb3-charge/SKILL.md` describes. Interview the user only if it leaves questions. Otherwise state your assumptions and carry on. Skip this when a brief is already agreed.
3. **Shape.** If the change crosses a module boundary, adds state or adds an interface, use `../../architect/SKILL.md`. Otherwise name the data and where it lives in one line.
4. **Settle open questions.** Use the [Prototype](prototype.md) playbook for anything you can answer by trying it.
5. **Split.** Group the work into PRs as [Splitting into PRs](../SKILL.md#splitting-into-prs) describes, then list the units in each. Every commit leaves the project working.
6. **Build one PR at a time.** Delegate each unit with its done check. Review the diff, run the check and commit before starting the next. Take each PR through steps 7 to 9 before building the one after it.
7. **Verify.** Run the app and exercise the feature as a user would, including one failure or edge case. Keep the evidence.
8. **Challenge.** Use `../../interrogate/SKILL.md` if the change touches stored data, security, money or a public interface, or if the design was a close call.
9. **Ship.** Follow [Opening a PR](opening-a-pr.md), then return to step 6 for the next PR.

**Reply with:** what it does now, the design you chose and why, the evidence, and anything left open.
