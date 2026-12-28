---
name: verify-setup
description: Create a project skill that runs the real app and shows whether its features work.
disable-model-invocation: true
argument-hint: "[app or feature to cover]"
---

# Verify setup

Give the project a repeatable way to run the app as a user would and collect proof. Its reader is an agent that has never seen the project.

## 1. Learn the project

Find these in the repository, and ask the user only for what is not there:

- **Surface:** what people touch, such as a web page, command line, API, mobile app or library.
- **Run:** how it starts locally, with its ports, settings, test data and sign-in.
- **Drive:** how to operate it from a script. Use what the project already has before adding anything.
- **Observe:** what can be captured, such as screenshots, output, responses or stored data.
- **Isolate:** whether two copies can run at once.

Use local or test environments and test accounts only. Never point it at production, and never write secrets into it.

## 2. Write the skill

Create `.agents/skills/verify-<app>/SKILL.md`, or use `.claude/skills/` if that is where the project keeps its skills. Give it `name` and `description` frontmatter and these sections, with commands that work as written:

- **Launch:** how to start from nothing, and how to tell that it is ready for use.
- **Check:** one read-only command that shows the right build is running and healthy.
- **Drive:** how to operate it, using stable handles such as labels and routes, not screen positions.
- **Evidence:** what to capture and where it goes. Show the action and its result, and confirm side effects such as saved data.
- **Clean up:** stop only what this run started. Keep the evidence.

## 3. Map the features

Add `features/<feature>.md` for the three to five main features, or only the one you were asked about. Each covers what the feature does, every way a user reaches it, the steps to drive it with the result that proves it works, and known traps. Describe what users see, not how it is built.

## 4. Prove it

Follow the new skill from the beginning, on one feature, through to clean up. Fix what fails and run it again. Until it has worked once, it is a draft: say so.

When a playbook called this, put the result in its own PR and go back to the playbook.

**Give back:** where the skill is, what it covers, the evidence from the run, and what it cannot check.
