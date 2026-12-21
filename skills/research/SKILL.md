---
name: research
description: Research a question with a clear scope — what to decide, which sources, how deep, when to stop — asking for missing pieces once, then answering with what's confirmed vs inferred. Works for anything: a purchase, a trip, a health or money question to understand, a technical choice. Use when the user types /research.
disable-model-invocation: true
---

# Research

## 1. Scope (one round, then go)

| Field | Why | If missing |
|---|---|---|
| The question, in one sentence | Focus | **Ask** |
| What it's for: the decision it helps make | How sure the answer needs to be | **Ask** |
| Sources: web, your files, your apps, a specific site | Boundaries | Default: the web and anything you pointed at |
| Depth: a quick best guess, or thorough | Effort | Default: quick |
| Already known or ruled out | Not repeating it | Treat as unknown |
| Format: one line, a table, a write-up | Shape of the answer | Default: short answer with sources |

Check the brain first (the `brain` skill): past notes or preferences (budget, brands they avoid) may already answer part of it. Ask for missing **Ask** fields in one message, then go.

## 2. Investigate

- Keep a running list: claim → source → confirmed or inferred.
- Prefer original sources. Note when sources disagree.
- At the effort limit, stop and report what you have; don't widen silently.
- Long research gets a note in `~/.brain/notes/`.

## 3. Answer

- The answer first, then the evidence with sources.
- Mark what's confirmed and what's inferred, and what would change the answer.
- If the research revealed a lasting preference or fact about the user (a budget, a constraint), it may be worth one brain line (the `brain` skill decides).
