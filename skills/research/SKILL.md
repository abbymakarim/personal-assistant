---
name: research
description: Intake and run a research question with a fixed template (question, decision it feeds, sources, depth, stop rule), asking for missing fields once, then reporting an answer with verified vs inferred evidence. Use when the user types /research.
disable-model-invocation: true
---

# Research

## 1. Intake (one round, then go)

| Field | Needed for | If missing |
|---|---|---|
| Question, in one sentence | Focus | **Ask** |
| The decision it feeds | How much certainty is enough | **Ask** |
| Sources: code, data, docs, web | Boundaries | Default: code and docs |
| Depth: quick best guess / thorough | Budget | Default: quick (about 15 searches) |
| Known or ruled out | Not rediscovering it | Treat as unknown |
| Output: one line, a table, a write-up | Format | Default: short answer with evidence |
| Stop when | An end point | Default: answered with evidence, or 3 dead ends |

Ask for every missing **Ask** field in one message, then state the question and the stop rule in one line and start.

## 2. Investigate

1. Past work first (the `brain` skill): earlier notes often hold half the answer.
2. Resolve names via `MAP.md`.
3. Keep a running list: claim → source → verified or inferred.
4. At the budget or the stop rule, stop and report; don't widen silently.

## 3. Report

- The answer first, then the evidence (`file:line`, query, link).
- Verified and inferred, marked; negative findings bounded to what was searched.
- Open questions that would change the decision.
- Suggest `/done`; it will offer a map line for any term you had to find.
