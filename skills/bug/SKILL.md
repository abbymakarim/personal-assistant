---
name: bug
description: Intake and diagnose a bug report with a fixed template, asking for missing fields once, then tracing to a root cause with a bounded search. Use when the user types /bug.
disable-model-invocation: true
---

# Bug

## 1. Intake (one round, then go)

| Field | Needed for | If missing |
|---|---|---|
| Where: repo or app, page or URL, environment | Where to look | **Ask** |
| Expected vs actual | What "fixed" means | **Ask** |
| Exact error text or screenshot | What to search for | Ask |
| Repro: user, steps, data | Reproducing it | Ask |
| A good case and a bad case (IDs) | Comparing what differs | Ask; it's the fastest lead |
| Since when / what changed | Narrowing recent causes | Treat as unknown |
| Already tried or ruled out | Not repeating it | Treat as unknown |
| Scope: diagnose / fix / fix + test | When to stop | Default: diagnose |

Ask for every missing **Ask** field in one message; never drip questions. Skip intake for an obvious one-liner. Then state your understanding in one line and start.

## 2. Diagnose

1. Past work first (the `brain` skill): search notes and done records for the feature, the error text and the IDs.
2. Resolve names and repos via `MAP.md`. Read the default branch, not only the local feature branch.
3. Search from narrow to wide: the error string or a distinctive UI string, then the call chain (UI → endpoint → handler → store). Search one checkout at a time. Budget: about 10 searches; past that, report what you ruled out and ask.
4. With a good and a bad case, compare them at each hop; the first difference is the lead.
5. Stop at the agreed scope.

## 3. Report

- Root cause in one or two lines, then the chain with `file:line` and any data evidence.
- Mark what was verified and what was inferred; bound negative findings to what was searched.
- Fix options, if scope allows, smallest first.
- Suggest `/done` when finished; it will offer a map line for anything that cost a search.
