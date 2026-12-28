# Bug fix

You own the cause. The result is a failure that you reproduced, explained and then saw gone.

1. **Reproduce.** Trigger the bug in the running app before changing anything, and keep the output. If it will not reproduce, tighten the conditions or add logging. Ask the user only when you can say exactly what you are missing.
2. **Find the cause.** List the possible causes, then run the check that rules out the most. Repeat until one is left and the evidence supports it. Use `../../why/SKILL.md` when the code looks deliberate or used to work.
3. **Write the failing test** when the bug has a cheap place to test. Commit it before the fix.
4. **Fix.** Make the smallest change that removes the cause. If it crosses a module boundary, use `../../architect/SKILL.md` first. Take out anything added for a theory that proved wrong.
5. **Verify.** Run the original reproduction again. It must pass in the same place it failed. Check nearby behavior that uses the same code.
6. **Ship.** Follow [Opening a PR](opening-a-pr.md).

If two fixes fail, stop fixing. Write down what both assumed and test that directly.

**Reply with:** what was broken, the cause, the fix, and the reproduction output before and after.
