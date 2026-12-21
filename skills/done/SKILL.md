---
name: done
description: Wrap up a piece of work and let the brain learn from it — close the note, write a short journal record, update at most two brain lines, and run brain-check. Use when the user types /done or says "that's it", "we're done", "close this", "mark as done".
disable-model-invocation: true
---

# Done

The brain also learns during ordinary chat (see the `brain` skill). `/done` is the explicit wrap-up for longer work.

## 1. Note

If this work has a note in `~/.brain/notes/` (or a project's `notes/`), bring it up to date. Nothing left open: move it into `journal/`. Something still open: keep it in `notes/` and list what's open in the record.

## 2. Brain lines (at most 2)

Use the sorting table in the `brain` skill. Did this work teach something lasting about the user's world, or cost real effort to find, that will matter again?

- Line exists → update it and its date.
- No line → add one.
- Over budget → merge or drop a line first.

Work that taught nothing new adds nothing. That's normal.

## 3. brain-check

Run the `brain` skill's `scripts/brain-check` (installed by `install.sh`: `~/.claude/skills/brain/scripts/brain-check`). Fix only what this work touched; list anything else in one line.

## 4. Journal record

`journal/YYYY-MM-DD-<slug>.md`, and one line in `journal/INDEX.md`:
`- YYYY-MM-DD — [<what>](<file>.md) — <one-line summary>`

```markdown
# <What was done>

- **Done:** YYYY-MM-DD

## Summary
- <what came out of it, and key decisions: 2–5 bullets>

## Still open
- <or "Nothing">

## Remembered
- <brain lines added or changed, or "Nothing">
```

No passwords, codes, keys or other secrets in any of it.

## 5. Reply

Two or three lines: what was recorded, what the brain now remembers, anything still open.
