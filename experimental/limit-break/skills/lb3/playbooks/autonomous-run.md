# Autonomous run

You own the finish line. The result is a condition that holds, or a clear account of why it cannot.

1. **Fix the finish condition.** Turn the goal into a check that passes or fails, and say it before you begin. Note any limit the user gave on time, cost or scope.
2. **Isolate the work** in its own branch, and its own worktree if others may use the checkout.
3. **Pick the inner playbook** for the work itself. It sets the steps. This one sets when to stop.
4. **Loop.** Make one change, run the check, and keep it only if it helped. Commit each step that did, with the reason and the result in the message, so that the history shows how you got there. Push as you go.
5. **Handle what you meet.** Fix problems that block the goal, in their own PR when they are unrelated. Do not stop for a choice that can be undone.
6. **When progress stalls,** question what your attempts have in common and try a different kind of approach.

Stop when the condition holds, when a limit is reached, or when nothing is left except a step that needs the user. If one part needs the user, finish the rest first. Never loosen the condition to declare success.

**Reply with:** the condition and whether it holds, what landed, what you tried and dropped, the choices you made for the user, and what needs them now.
