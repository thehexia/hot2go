---
name: arena
description: Have several agents attempt the same task separately, pick the strongest attempt, and add the best parts of the others.
disable-model-invocation: true
argument-hint: "<design, code or text to attempt>"
---

# Arena

The first attempt at a hard problem tends to fix its shape. Get several independent attempts at the same brief, then make one result from them.

This costs several times what one attempt does. Use it for one hard decision, not to split up work or to reopen a settled design. If no task was given, ask for one and stop.

Tier meanings and tool names are in `../lb3/references/agents.md`.

## 1. Write the brief

1. **Brief:** what to produce, the goal, the constraints, and the files to read. Every candidate gets the same text. Leave out your own favorite and any design you already sketched.
2. **Criteria:** three to six things that make a result good for this task, each one gradeable. Write them down before any attempt comes back. Candidates do not see them.
3. **Places:** give each candidate its own. Use a separate worktree for code, and a separate scratch folder outside the project for designs and text.

## 2. Run the attempts

Start three candidates at the same time, at the strong tier, on different models when your agent offers them. Use two for a narrower question, and more only if the user asks.

Each one produces the result and a short note on what else it considered and why it said no. It must not look at the other candidates' folders. If a model turns out to be unavailable, run that attempt again on the strong one and say so. If an attempt fails for another reason, carry on with the rest and say so. With fewer than two results there is no arena: start another.

## 3. Judge

Once all are in, start one fresh judge that changes nothing, at the strong tier, on a different model from yours if you can. Give it the brief, the criteria and the results, labelled only A, B and C. It scores each result on each criterion, with reasons, and names the one to build on.

Meanwhile, read every result in full and score it yourself on the same criteria, before you look at the judge's answer. Keep your scores where the judge will not see them. If you disagree, find out which criterion you read differently and settle that. Do not average the scores.

## 4. Combine

1. **Pick the base:** the one that is easiest to extend without breaking its own rules. When two are close, take the smaller one.
2. **Take from the others** only what makes the base better, usually one or two ideas each and sometimes none. Rework each one to fit the base. Do not paste it in.
3. **If they all agree,** that is good evidence. Use the shared shape and add nothing.
4. **If they solve different problems,** the brief was unclear. Fix it and run once more. If they still do, take the open question to the user, or choose and say so if nobody can answer.

## 5. Check the result

The combined result is new, so nobody has tested it yet. Check it against the brief and every criterion, and run whatever can be run. If it has a problem that one of the candidates avoided, go back to step 4.

Remove the candidates' worktrees and folders that you created, unless the user wants to compare them.

Without subagents, write the attempts one after another yourself, each from a different starting idea, and say that they were not independent.

**Give back:** the result; the base and why; what came from which candidate; what was rejected; where you and the judge disagreed; and what you checked. When this was called on its own, stop there. When another skill or a playbook called it, return to it.
