---
name: brain
description: The rules for the workspace brain — how to find past work, what goes into MAP.md and what never does, how notes work, and how /done consolidates memory. Use when starting a task that names a feature, term, service or past work; when a term is unclear; before writing to MAP.md, notes or done-sessions; or when the user asks how the brain works.
---

# Brain

A small, general memory for an agent. The core is the same for every kind of task. Domain packs (coding is the first one) add their own skills on top and load only when a task needs them.

## 1. Sort everything you learn

Before you write anything down, sort it. Most things belong nowhere.

| What you learned | Where it goes |
|---|---|
| Common knowledge (how HTTP works, what a JOIN is) | **Nowhere.** The model already knows it. |
| A fact about the user (name, place, team, tools) | Core facts: the user's memory, or the workspace's `AGENTS.md` if it is about this workspace |
| A fact about this workspace that cost a search to find | `MAP.md`, one keyword line |
| Anything a grep, `ls` or config file can tell you | **Nowhere.** Look it up next time. |
| A rule for one repo | That repo's `AGENTS.md` (only when the user asks) |
| A procedure that has repeated | Offer to make it a skill. Don't write one unasked. |
| A one-off detail, progress, a command that worked | The session note, then the archive |

Facts are true until replaced. When a fact changes, replace the line; don't keep both.

## 2. Past work first

When a task names a feature, term, service, PR, ticket or says "again / last time / continue":

1. Grep `MAP.md`, `notes/`, `done-sessions/` for the task's keywords (and their aliases).
2. Read only the matching lines and the Goal / Decisions / Open Issues of matching notes.
3. Treat every hit as a **lead, possibly stale**. Verify it against the code or the data before you rely on it, and say which note you used.

## 3. MAP.md: one line per keyword

The map holds only what a search would have to rediscover: what a word *means here*, which parts it connects, and the trap.

```
- **Rombel** (study group) — class group; a user group, not a node. → Tier, Credit. Trap: assign only via activation. see web:libs/study-group/ [2026-12-21]
```

- One line, about 200 characters at most: keyword, aliases in parentheses, meaning, `→` linked keywords, an optional trap, an optional `see <repo>:<path>` hint, and the date it was last confirmed.
- Linked keywords are just other keywords. Grepping a keyword finds its own line and every line that mentions it: that is the mind map.
- `<repo>` is the checkout's folder name, or `.` for a single-repo workspace. DB tables, endpoints and other non-file things are written as plain text (`db:orders.status`); map-check doesn't verify those.
- **Budget**: the header sets it (default 80 lines). Full means merge two lines or drop the least useful one. The map never grows past it.
- Needs more than one line? Write the detail in a skill or a doc and leave a `see` link.
- Never write the map in the middle of a task. Write it at `/done`.
- If you find a line is wrong while working, fix that line right away: that is the one exception.

## 4. Notes

- Multi-step work that may need resuming gets `notes/NOTES-<session-id>.md` (the harness session id, or a generated UUID).
- Sections: Goal, State, Constraints and Decisions, Open Issues, Next Step. The Goal line is what later sessions grep: name the product, repo or service, and any ticket or PR.
- Keep resume state only. Record command names and pass/fail, not raw output.
- Never write secrets, tokens, credentials or personal data to notes, the map or done records.
- Other sessions' notes are read-only to you.

## 5. /done: the only consolidation step

`/done` closes a task. It is where memory gets written, so nothing bloats mid-task. See the `done` skill.

## 6. map-check

`scripts/map-check` (in this skill's folder) checks every `see <repo>:<path>` hint against each repo's default branch, flags lines older than the stale limit, and reports when the map is over budget. It only reports; it never edits. Run it at `/done`, or whenever the map seems off.

## 7. Domain packs

The core stays general. A domain brings its own skills:

- **Coding** (this pack): `MAP.md` hints into repos, `map-check`, `/task`, `/bug`, `/research`. Each repo's own `AGENTS.md` owns its conventions.
- Another domain (assistant, research, ops) gets a pack of its own only when its tasks repeat. It follows the same shape: its skills, its facts, its checks.

Don't load a pack the task doesn't need. A general question needs no pack at all.

## 8. Precedence

Safety rules and anything the user marks as must-know can be tightened by a repo, never relaxed. Otherwise the most specific file wins: the repo's `AGENTS.md`, then the workspace's, then this skill.
