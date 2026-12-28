---
name: architect
description: Settle the shape of a change (types, interfaces, module boundaries) before writing it.
disable-model-invocation: true
argument-hint: "<what to design>"
---

# Architect

Decide the shape before the code.

1. **Trace** every part of the system the change touches. Note who owns each piece of state and who calls what.
2. **Sketch two shapes that differ in kind,** not in detail. For each, write the types, the function signatures, the module boundaries, and one example of a caller using it. Leave the bodies out.
3. **Compare them.** Prefer the one where each piece of state has one owner, invalid states cannot be expressed, there is one way to do each task, and callers need to know the least. When they are close, take the smaller one.
4. **Test the doubtful part.** If the choice depends on something you can run, run it.

For a design that is large or costly to reverse, have separate subagents sketch the shapes without seeing each other's, then choose a base and take the best parts of the rest.

**Give back:** the chosen shape, the one you rejected and why, and what would change your mind. When this was called on its own, stop there. When a playbook called it, carry on.

If the code later needs the same workaround twice, the shape is wrong. Come back here instead of patching around it.
