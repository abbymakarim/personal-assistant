---
name: task
description: Take on a request that has several steps — sorting an inbox, planning a trip, fixing something on the computer, organizing files, building something — by getting the goal and "done when" clear in one round of questions, then doing it and keeping a note if it may need resuming. Use when the user types /task.
disable-model-invocation: true
---

# Task

## 1. Get it clear (one round, then go)

| Field | Why | If missing |
|---|---|---|
| Goal: what should be true afterwards | Direction | **Ask** |
| Done when: how we'll know it worked | Knowing when to stop | **Ask** |
| Where: which app, folder, account, device | Where to act | Check the brain first, then ask |
| Limits: budget, deadline, things not to touch | Not overstepping | Treat as none |
| An example of what good looks like | Matching their taste | Ask; it saves the most time |

Check the brain before asking (the `brain` skill): the answer may already be there. Ask for every missing **Ask** field in one message. Skip this for a quick request.

## 2. Do it

- Anything that can't be undone or reaches other people (sending, deleting, paying, booking, posting) needs the user's yes for that exact step.
- Longer work gets a note in `~/.brain/notes/` so it can be picked up later.
- For code, the `coding` skill adds its own rules.

## 3. Report

What was done, how you checked it worked, and what's left. Suggest `/done` for longer work.
