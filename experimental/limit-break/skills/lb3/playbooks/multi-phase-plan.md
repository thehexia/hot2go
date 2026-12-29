# Multi-phase plan

You own the plan, not the code. The result is a plan that someone else could carry out and check.

1. **Check that it needs a plan.** If the work fits in one PR, say so and stop.
2. **Check the goal.** Look for gaps as `../../lb3-charge/SKILL.md` describes, and interview the user only if it leaves questions.
3. **Settle the design.** Use `../../architect/SKILL.md` for the shape and the [Prototype](prototype.md) playbook for open questions.
4. **Write the plan file.** Put it where the project keeps plans, otherwise in a scratch location. Do not commit it unless asked. Start with the goal, the agreed requirements and assumptions, the PRs in landing order, and which of them can proceed at the same time. Then give each PR a section:
   - what it depends on
   - the one change it makes, and the files it touches
   - what a user or caller will see
   - its done check in the running app, with the expected result, plus the tests it needs
5. **Check the order.** Every PR must leave the project working if the next one never lands.
6. **Stop.** Do not start building until the user says so.

**Reply with:** where the plan is, the PRs and their order, and the risks that remain.
