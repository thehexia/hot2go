---
name: lb3-scholar
description: Prove one important property of the code with a formal check, and leave a project skill that reruns it.
disable-model-invocation: true
argument-hint: "[code, bug or property to prove; leave empty to have it find one]"
---

# lb3 scholar

Tests check the cases someone thought of. A formal check covers every case within a stated scope: every order of events, or every input up to a limit. Use it to settle one property, and leave the project a way to check it again.

If the project already has a `prove-*` skill for this code, go to [Update a check](#update-a-check).

## 1. Choose the property

- **If the user named code, a bug or a property,** start there.
- **Otherwise find the target.** Look for a promise the code makes where breaking it would hurt users and tests rarely reach the case that breaks it, such as races, retries, state machines, parsers, permissions or money. Take the one that matters most, not the easiest to prove.

Then tell the user, in one plain sentence each: the property, the harm if it breaks, and the code that is meant to keep it. If you chose the target, add why, name the runner-up, and wait for their agreement. Do not wait if they have said they are away or the session cannot ask: carry on and report the choice.

If nothing in the project is worth the cost, say so and stop.

## 2. Choose the tool

| Question | Usual tool |
|---|---|
| Can events happen in a bad order? | A model checker on a small model of the design. TLA+ by default |
| Does this code hold for every input? | A verifier that runs on the code itself, if the language has one |
| Must it hold at every size, with no limit? | A proof assistant such as Lean. This costs the most, so use it only when a limit is not enough |

Prefer a tool the project already has. Say which one you chose and why. Before you download or install one, ask the user, and give its name, source and size. Pin its version.

If no tool fits or you cannot get one, use the nearest check that runs, such as testing the real code with generated inputs or trying every order in a small script. Say plainly that it is a test or a search and not a proof.

## 3. Write the check

- **Match the code.** Every step in a model points to a file and function. What the model treats as one step must be one step in the code: an `await`, a separate query or a lock released in between makes it two.
- **State the assumptions,** such as what the database guarantees, and the limits, such as two workers and three orders.
- **Keep it cheap.** One command, short enough to run on every relevant change.

## 4. Show that it can fail

Break the guarding code in a scratch copy, for example by removing a check or swapping two steps. Make the same break in the model if there is one. The check must fail for that reason. If it still passes, it proves nothing: fix it.

Then run it on the real code. If the property fails there, translate the failure into steps in the code, and try to reproduce it by running the code. Report it as a bug. Never weaken the property or the model to get a pass, and do not change product code unless the user asked for a fix.

## 5. Leave a project skill

Create `prove-<property>/SKILL.md` in `.agents/skills/`, or in `.claude/skills/` if that is where the project keeps its skills. Keep the model or harness beside it. Give it `name` and `description` frontmatter, with the description saying which changes call for it, and these sections:

- **Property:** what holds, and the harm if it does not.
- **Covers:** the files and functions, with the `git hash-object` value of each file when the check was last matched to it. Do not record a commit: a change cannot name its own, and a squash merge drops it.
- **Scope:** the tool and version, limits, assumptions, and what is not covered.
- **Run:** the command, and what a pass and a failure look like.
- **Match:** which part of the code each step of the check stands for.

Then follow it from the beginning once, as an agent that has never seen it. If the property currently fails, say so in the skill.

## Update a check

1. Run it unchanged. A pass says only that the old description still holds.
2. Compare each covered file's `git hash-object` value with the recorded one. For each that differs, read what changed: `git diff <recorded> <current file>` works while Git still has the old version, and otherwise use its log. Include code that moved and new code that touches the same data.
3. Change the check to match the code as it is now, before looking at whether it passes. Change the property only when there is evidence that the promise changed on purpose, and quote it.
4. Show again that it can fail, as in section 4, for the parts you changed, then record the new hashes.

## Give back

The property, the result, the tool, the limits and assumptions, the break it caught, how to rerun it, and what it does not cover. Say "proved" only of what the tool checked: a model that passes shows that the design holds, not that every line of code does.

When a playbook called this, return to it.
