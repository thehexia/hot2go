# Babysit

You own getting the PR ready to merge. The merge itself is the user's.

1. **Read the state.** Conflicts, review threads, CI, required approvals. If the user only asked how the PR is doing, report that and stop.
2. **In a stack, work from the bottom up.** After a fix, merge that branch into the ones above and rerun their checks. If the project's stacking tool rebases instead, follow it.
3. **Conflicts first.** Merge the base branch in when the resolution is clear. If it would change what either side meant, stop and ask.
4. **Review comments.** Check each claim against the code. Fix the ones that are right. Answer the ones that are wrong with evidence. Take choices about product, data or security to the user. Push fixes before replying, and name the commit in the reply.
5. **CI.** Read the failing log. Fix failures this PR caused. Rerun a flaky job once; if it fails again, treat it as real. Report failures that already exist on the base branch, and do not fix them here.
6. **Keep the description true.** Update the PR's spec and evidence when a fix changes behavior.
7. **Wait and repeat** until CI passes and no thread needs you. Use your agent's own PR monitoring if it has any, instead of checking in a tight loop.

Waiting on a person is a stopping point. Do not ask reviewers for approval on the user's behalf, and do not merge or turn on automatic merging.

**Reply with:** whether it is ready, what you fixed, what you disagreed with and why, and who it is waiting for.
