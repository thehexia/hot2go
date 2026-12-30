---
name: lb3-meteor
description: Find what a change could break outside its own diff, and prove by running code the one fact that makes it safe.
disable-model-invocation: true
argument-hint: "[PR, branch, commit or files; defaults to the current diff]"
---

# lb3 meteor

A small diff can do damage far from where it lands. Find that damage before it ships. This skill reports and does not fix.

A list of callers is not the answer, since a search gives that in seconds. Look for the breakage that a search does not show.

## 1. Read the change

Take what the user named, otherwise the current branch's diff against its base, uncommitted work included. For a PR, read its description and commits too. If there is no change to look at, say so and stop.

Write down what behaves differently now, including what the diff does not say: timing, order, defaults, errors, types and formats.

## 2. Find the fact it rests on

Most changes that look risky are safe for one reason, such as "this only removes entries that have already expired". Find that reason and state it so that it could turn out false. If it holds, most of the worries go away together. Occasionally there are two.

Put your time here, not into a long list of maybes.

## 3. Look past the search results

Follow the effects to where names stop matching:

- **Data that leaves the code:** API responses, database columns, files, queues, caches, logs that something parses, and other languages reading the same data
- **Data that already exists:** old records, files and messages, and old and new versions running side by side during a release
- **Libraries:** the source of the version that is really installed, with any local patches
- **Timing:** order of events, retries, startup, shutdown and cleanup
- **Indirect use:** feature flags, configuration, names built from strings, scheduled jobs, and code several calls away

## 4. Prove the fact

Take each fact that the change's safety depends on as far down this list as is reasonably cheap, and say where you stopped:

1. **Claimed.** You said so. This counts for nothing.
2. **Located.** You can point to the line, in this project or in the library's source.
3. **Traced.** You followed the bad case step by step, and it cannot get there.
4. **Ran.** A script or test calls the real code and fails if you are wrong.
5. **Reproduced.** You saw it in the running app.

Aim for **Ran**. That is usually one short script which uses the same library version as the app and calls the function in question. Check that it can fail: run it against the bad case, or the old code where that differs. Work in a scratch folder or a separate checkout, on local or test data only.

Do the same for each serious risk. Turn it into a failure you can show, or clear it.

For a change that is large or reaches many systems, have two or three subagents answer the same question separately, on different models when your agent offers them. Then merge what they found and rerun their proof yourself.

## Give back

Lead with the verdict in a sentence: safe, breaks something, or not proven. Then:

- **What changed,** including the part that is not obvious.
- **The fact it rests on,** how far down the list you got, and the output that shows it. Write **not proven** if you could not show it.
- **Risks,** worst first: how it breaks, the file and line, how likely and how bad it is, and the proof or how to check.
- **Cleared:** what you checked and why it is fine. A search that finds nothing counts, if you say what you searched.
- **Before merging:** the cheapest test that would catch the real problem, with the script you wrote.

Name only callers, files and interfaces you have seen. Say which consumers you could not see, such as other repositories. If there are no real risks, say so and do not pad the list.
