---
name: coding
description: The coding pack for the brain — a project-level BRAIN.md with hints into code that are checked against each repo's default branch, project setup, and a bug intake. Use when a task is about code in a repo or a folder of repos; when the user types /coding setup or /coding bug; or when a project BRAIN.md needs updating.
---

# Coding pack

The core `brain` skill still applies: look before you ask, learn as you work, one line per keyword, no secrets. This pack adds what code needs.

## 1. Project brain

A code project (one repo, a monorepo, or a folder of repos) can have its own `BRAIN.md` at its root, beside `notes/` and `journal/`. It holds what a search of the code would have to rediscover: what a term means in this codebase, which parts it connects, and the trap.

```markdown
- **Checkout flow** (cart, payment) — web calls payments-api, which writes orders. → Orders, Refunds. Trap: totals are in cents. see web:src/checkout/ [2026-12-21]
```

- `see <repo>:<path>` points into a repo by its folder name, or `.` for a single-repo project. `brain-check` verifies it against the repo's **default branch** (not your local branch), and skips worktrees.
- Anything the code, configs or `git log` already say clearly is never written down. Derived facts go stale; the code doesn't.
- Repo conventions belong in that repo's `AGENTS.md`, not in the brain.

## 2. Project setup (/coding setup)

From the project root:
1. Find repos: a folder with a `.git` **directory** is a repo; a `.git` **file** is a worktree of another one. Look two levels down. Note each repo's stack from what's visible (`package.json`, `go.mod`, `pyproject.toml`, …) and its default branch.
2. Create `BRAIN.md` from the `brain-setup` skill's `templates/BRAIN.md`, with a `## Checkouts` section above `## Keywords` listing each repo in one line. Write only what you saw.
3. Create `notes/` and `journal/`. If the project root is itself a git repo, ask whether they should be committed or ignored.
4. If the project has an `AGENTS.md` or `CLAUDE.md`, add one line: "Project memory: `BRAIN.md` (rules: the `coding` skill)."

## 3. Working on code

- Past work first: grep the project `BRAIN.md`, `notes/`, `journal/` for the task's terms.
- Read the default branch for how things work in production; the local checkout may be on a feature branch.
- Search one checkout at a time.
- Run the repo's lint and tests before calling something done, and report the exact commands and results.

## 4. Bug intake (/coding bug)

Ask for whatever is missing, in one message:

| Field | If missing |
|---|---|
| Where: repo or app, page, environment | **Ask** |
| Expected vs actual | **Ask** |
| Exact error text or screenshot | Ask |
| Steps to reproduce | Ask |
| A good case and a bad case | Ask; it's the fastest lead |
| Scope: diagnose, fix, or fix and test | Default: diagnose |

Then: search from the error text outward (UI → endpoint → handler → data), compare the good and bad case at each step, and stop at about ten searches to report what's ruled out. Report the root cause with `file:line`, mark what's verified vs inferred, and give the smallest fix first.

## 5. Wrap-up

`/done` works the same, using the project's `notes/`, `journal/` and `BRAIN.md`. A term that took a search to understand is the typical line to add.
