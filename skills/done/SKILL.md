---
name: done
description: Close the current task and consolidate memory — update and archive the session note, add or merge at most two MAP.md keyword lines, run map-check, and write a done-sessions record. Use when the user types /done or says "mark as done", "close this task", or "we're finished".
disable-model-invocation: true
---

# Done

This is the only step that writes the map. Keep it short.

## 1. Session note

If `notes/NOTES-<session-id>.md` exists, bring it up to date. If it has no open issues, move it to `notes/archive/`. If it has open issues, keep it in `notes/` and list them in the record below.

## 2. MAP.md (at most 2 lines)

Ask: did this task cost a search to understand a word, a connection between parts, or a trap that the next task would hit again? Follow the sorting table in the `brain` skill. If yes:

- The keyword has a line already → update that line (meaning, links, trap, date). Don't add a second one.
- No line yet → add one, in the format in the `brain` skill.
- Over the budget in the header → merge two lines or drop the least useful one first.

A task that taught nothing new adds nothing. That is the normal case.

## 3. map-check

Run the `brain` skill's `scripts/map-check` from the workspace root (installed by `install.sh`, it is `~/.claude/skills/brain/scripts/map-check`). For each line it flags:

- a moved path → fix the hint if you can confirm the new location;
- a missing path you can't place → drop the hint, keep the meaning;
- a stale date on a line this task confirmed → refresh the date.

Don't chase lines this task never touched. Mention them in the reply in one line.

## 4. Record

Write `done-sessions/YYYY-MM-DD-<short-slug>.md` and add one line to `done-sessions/INDEX.md`:

`- YYYY-MM-DD — [<name>](<file>.md) — <one-line summary> — session <session-id>`

```markdown
# <What is done>

- **Done:** YYYY-MM-DD
- **Session:** <session-id>
- **Repos / PRs:** <branches or PR links, if any>

## Summary
- <what was delivered and the key decisions, 2–6 bullets>

## Remaining
- <open issues, or "None">

## Map changes
- <lines added or changed in MAP.md, or "None">
```

No secrets, tokens, credentials or personal data in any of these files.

## 5. Reply

Three lines at most: what was recorded, what changed in the map, and anything map-check flagged that is still open.
