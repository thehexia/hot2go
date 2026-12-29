---
name: lb3-charge
description: Interview the user about what to build until nothing important is left to guess, then agree on a short brief.
disable-model-invocation: true
argument-hint: "<idea or goal>"
---

# lb3 charge

Find out what the user wants before anything is built. The result is a brief they agreed to. Change no project files here.

If no idea was given, ask for one and stop.

## 1. Look for gaps

1. Read the code, docs and conventions that the goal touches. Never ask what they can answer.
2. Draft the acceptance criteria: what each kind of user does and sees, including failures and limits.
3. Mark every part of the draft that the goal and the project do not settle. Each mark is a guess.

A guess becomes a question only when all three hold:

- **The user would care.** Another likely answer changes what people see, what is stored, who has access or what is in scope.
- **Only the user can answer.** Neither the project nor a quick prototype settles it.
- **There is no obvious default.** Two sensible people could choose differently.

Two cases skip that test:

- **Hard to undo.** Always ask about a guess that is costly to reverse once released, such as the format of stored data, a public interface, permissions or money, unless the project already has a convention for it.
- **Unclear goal.** If the goal could describe different features, or you cannot say who it is for or what success looks like, there is always an interview.

Every other guess is an assumption. State it and do not ask. Do not raise extras that the goal never hinted at, or choices about how the code is written.

**No questions left?** Then there is no interview. List the assumptions in a few lines. If a playbook sent you here, return to it at once. Otherwise go to the brief.

## 2. Interview

1. Say in one line what is unclear.
2. If the goal could mean different features, ask only which one is meant, and wait. Every other question depends on that answer.
3. Otherwise ask up to three questions at a time, starting with the one that changes the most. Leave out any that applies to only some answers to another: it belongs in the next round.
4. Give each question two to four concrete options, with the one you recommend first and why. Use your agent's question tool if it has one.
5. Wait for the answers. Then check for gaps again, since an answer can open or close others.
6. Stop when no question is left, or when the user says to go ahead. What remains becomes an assumption.

If an answer contradicts the code or an earlier answer, say so and settle it. If the user is unsure, recommend one and move on.

## 3. Agree on the brief

Keep it under a page:

- **Goal:** the problem, who has it, and what success looks like
- **Requirements:** what it must do
- **Acceptance criteria:** given, when, then, including failures
- **Out of scope**
- **Assumptions:** what you chose without asking

Show it and wait for the user's agreement or corrections. If there was only one question, its answer is the agreement: show the brief and carry on.

- **If a playbook sent you here,** return to it with the brief.
- **If the user called this directly,** stop. Tell them that typing `lb3` in this session builds it. Save the brief to a file only if they ask.

## When nobody can answer

If the user has said they are away, or the session cannot ask, do not wait. Take your recommended answer to each question, choose the option that is easiest to undo when it is a close call, and carry the choices as assumptions into the PR.
