---
name: architect
description: Settle the shape of a change (types, interfaces, module boundaries) before writing it.
disable-model-invocation: true
argument-hint: "<what to design>"
---

# Architect

Decide the shape before the code.

1. **Trace** every part of the system the change touches. Note who owns each piece of state and who calls what.
2. **Choose how to sketch.** For a design that is large or contested, use `../arena/SKILL.md` instead of steps 3 and 4, then go to step 5. Otherwise carry on alone, which is the usual case.
3. **Sketch two shapes that differ in kind,** not in detail. For each, write the types, the function signatures, the module boundaries, and one example of a caller using it. Leave the bodies out.
4. **Compare them.** Prefer the one where each piece of state has one owner, invalid states cannot be expressed, there is one way to do each task, and callers need to know the least. When they are close, take the smaller one.
5. **Test the doubtful part.** If the choice depends on something you can run, run it.

**Give back:** the chosen shape, the one you rejected and why, and what would change your mind. When this was called on its own, stop there. When a playbook called it, carry on.

If the code later needs the same workaround twice, the shape is wrong. Come back here instead of patching around it.

## When to use the arena

- **Large:** the shape sets how several modules or PRs will fit together.
- **Contested:** good engineers would disagree, no quick test settles it, and a wrong choice is costly to reverse, such as a stored data format or a public interface.

Crossing a module boundary or adding a field is not enough. Neither is a design that the project's conventions, an agreed brief or the user already settled.

Ask each candidate for what step 3 lists, for one shape, and use step 4's preferences among the criteria. Say in one line why the design needs the arena.
