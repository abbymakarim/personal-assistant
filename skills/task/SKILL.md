---
name: task
description: Intake a new feature or change request with a fixed template (goal, done-when, where, out of scope, constraints, reference), asking for missing fields once before starting. Use when the user types /task.
disable-model-invocation: true
---

# Task

## 1. Intake (one round, then go)

| Field | Needed for | If missing |
|---|---|---|
| Goal: what someone can do afterwards | Direction | **Ask** |
| Why / who asked | Judging trade-offs | Treat as unknown |
| Where: repo, app, page, service | Where to change | Ask; check `MAP.md` first |
| Done when: concrete, checkable criteria | Verifying the result | **Ask** |
| Out of scope | Preventing scope creep | Ask |
| Constraints: decided approach, deadline, flags | Not re-opening decisions | Treat as none |
| Reference: a similar feature, PR or design | Copying conventions | Ask; it saves the most time |

Ask for every missing **Ask** field in one message. Skip intake for a trivial change. Then state your understanding and the change boundary (files in, files out) in a few lines, and start.

## 2. Do

1. Past work first (the `brain` skill).
2. Read the target's default branch, not only the local checkout. Read the repo's `AGENTS.md` if it has one.
3. Implement the smallest change that meets "done when". Run the repo's lint and tests.

## 3. Report

- What changed (files), how each "done when" item was verified (command and result), and what's not done.
- Follow-ups found along the way, listed separately and not acted on.
- Suggest `/done` when the task is finished.
