# Refactoring

You own the promise that behavior does not change. The result is code that is easier to follow and does the same thing.

1. **Pin the behavior.** Find or write tests that capture what the code does now, oddities included. Type checks and lint do not count. Commit new tests before moving anything.
2. **Name the target.** Say what is hard about the current structure and what it should look like. Use `../../architect/SKILL.md` if the target crosses a module boundary. Group the moves into PRs as [Splitting into PRs](../SKILL.md#splitting-into-prs) describes, and take each through steps 3 to 7 before the next.
3. **Remove first.** Delete dead code and needless wrappers before adding structure.
4. **Move in small steps.** Delegate mechanical edits. Keep the tests passing at each step and commit it. When an interface changes, move every caller and delete the old one in the same PR. Search for names in strings, configuration and docs too.
5. **Prove nothing changed.** Compare old and new output on real input, or run the app through the affected paths.
6. **Judge it.** If the result is not easier to read, revert it and say so.
7. **Ship.** Follow [Opening a PR](opening-a-pr.md).

A bug or missing feature that you find on the way goes in its own PR. Report it, and do not fix it silently here.

**Reply with:** what changed in the structure, how behavior was pinned, the proof that it held, and anything you found but left alone.
