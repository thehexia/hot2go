# Feature

You own the design and the proof. The result is new behavior that you have seen working.

1. **Trace.** Read the code the feature touches, including its callers. Use `../../how/SKILL.md` when the area is unfamiliar.
2. **Shape.** If the change crosses a module boundary, adds state or adds an interface, use `../../architect/SKILL.md`. Otherwise name the data and where it lives in one line.
3. **Settle open questions.** Use the [Prototype](prototype.md) playbook for anything you can answer by trying it.
4. **Split.** List the smallest units that can each be verified. Order them so that every commit leaves the project working.
5. **Build.** Delegate each unit with its done check. Review the diff, run the check and commit before starting the next.
6. **Verify.** Run the app and exercise the feature as a user would, including one failure or edge case. Keep the evidence.
7. **Challenge.** Use `../../interrogate/SKILL.md` if the change touches stored data, security, money or a public interface, or if the design was a close call.
8. **Ship.** Follow [Opening a PR](opening-a-pr.md).

**Reply with:** what it does now, the design you chose and why, the evidence, and anything left open.
