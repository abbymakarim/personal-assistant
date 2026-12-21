---
name: brain
description: The rules for the user's personal brain — a small memory in ~/.brain that learns from ordinary conversation and work. Use at the start of any task that may depend on who the user is, their people, places, tools, habits or past work; when the user states a lasting fact or preference, corrects you, or says "remember", "forget", "what do you know about me"; and when a task finishes and something took effort to find.
---

# Brain

A small memory that grows from normal use. Nobody has to fill it in: it learns while the user chats, asks for things, and gets work done. It stays small on purpose, so it is quick to read and rarely wrong.

## Where it lives

```
~/.brain/
  me.md        who the user is, in a few lines (always loaded)
  BRAIN.md     one line per keyword: people, places, tools, habits, projects, words
  notes/       progress on longer work that may need resuming
  journal/     one short record per finished piece of work
```

A project folder can have its own `BRAIN.md` for things that only matter there (see the `coding` skill for code projects). The same rules apply to it.

## 1. Look before you ask

When a request touches the user's own world — a person, a place, an account, a device, a habit, a project, "like last time":

1. Use what `me.md` already gave you.
2. Grep `~/.brain/BRAIN.md` (and a project `BRAIN.md`, if there is one) for the request's keywords and their aliases. Read only the matching lines.
3. For "continue", "again" or "last time", also grep `~/.brain/notes/` and `~/.brain/journal/`.

Hits are **leads, possibly out of date**. If you can check one cheaply (the file is there, the calendar shows it), check it. If a line is older than the stale limit and the answer depends on it, confirm it in passing: "You're still at Acme, right?"

Never make the user repeat something the brain already holds.

## 2. Learn while you work

Sort what you notice before writing anything. Most things belong nowhere.

| What came up | What to do |
|---|---|
| Common knowledge (how a mortgage works, what DNS is) | Nothing. You already know it. |
| Something you can look up again easily (a file's contents, today's weather, a web page) | Nothing. Look it up next time. |
| A one-off detail of this request | Nothing, or the session note if the work is long. |
| A lasting fact about the user: name, city, job, language, timezone | `me.md` |
| A lasting preference: tone, format, tools, "always", "never" | `me.md` if it applies to almost everything, else a `BRAIN.md` line |
| A person, place, account, device, project or term in their world | A `BRAIN.md` line |
| Something that took real effort to find and will matter again | A `BRAIN.md` line |
| A correction ("no, I moved", "that's not how I do it") | Replace the old line right away |
| A procedure they keep asking for | Offer to make it a skill. Don't write one unasked. |

**When to write:**
- A correction or a new lasting fact: write it at the end of that reply.
- Longer work: at the end, with `/done` or when the user moves on.
- Never in the middle of a task.

**How much:** at most two changes per conversation, unless the user asks you to remember more. Update an existing line before adding a new one.

**Say it, briefly:** after a write, add one short line to your reply, e.g. "Remembered: you prefer replies in Portuguese." The user can say "forget that". If `me.md` says `quiet: true`, don't announce routine updates.

**Never store** passwords, codes, keys, card or account numbers, or health, money or legal details, unless the user explicitly asks you to remember that specific thing. Never store private details about other people beyond what the user needs (a name, a relationship, how to reach them).

## 3. me.md

At most about 15 lines. Loaded into every conversation, so every line must earn its place.

```markdown
# Me
- Name: Sam. Lives in Lisbon (UTC+0). Works as a nurse, night shifts.
- Writes in English; reads Portuguese.
- Prefers short answers, no bullet points unless asked.
- Uses: Windows laptop, Outlook, Google Calendar.
quiet: false
```

## 4. BRAIN.md: one line per keyword

```markdown
<!-- brain: budget=100 stale_days=120 -->
## Keywords
- **Mum** (Mom, mother) — prefers WhatsApp calls after 7 pm, not texts. → Family. [2026-12-21]
- **Weekly report** — due Friday 5 pm to Dana; template in Docs. → Dana, Work. see ~/Documents/Templates/weekly.docx [2026-12-21]
- **Dana** — manager; wants numbers first, then context. → Weekly report, Work. [2026-12-21]
- **Screenshots** — saved to ~/Pictures/Shots, not the Desktop (changed by the user). see ~/Pictures/Shots [2026-12-21]
- **Bike trip** (Bali, Mar 2027) — budget about $800; researching rentals in Ubud. → Travel. [2026-12-21]
```

- **Format:** `- **Keyword** (aliases) — what it means here. → Linked, Keywords. see <where> [YYYY-MM-DD]`. About 200 characters at most.
- **Links are just other keywords.** Grepping a keyword finds its own line and every line that mentions it, so related things surface together.
- **`see`** is optional: a file or folder path (checked by `brain-check`), a URL, or an app name ("see Notion: Trips"). It says where the full detail lives, so the line can stay short.
- **The date** is when the line was last confirmed.
- **Budget:** set in the header. Full means merge two lines or drop the least useful one, never grow past it.
- **One truth per keyword:** when something changes, replace the line. Don't keep the old version next to it.

## 5. Notes and journal

- Work that spans several steps or sessions (planning a trip, a research question, sorting out a computer problem) gets `~/.brain/notes/<date>-<slug>.md`: Goal, State, Decisions, Open questions, Next step. Keep it to what's needed to resume.
- When it's finished, `/done` (or the end of the conversation) moves the note to `journal/` as a short record. See the `done` skill.

## 6. Keeping it true

- `brain-check` (in this skill's `scripts/`) reports paths that no longer exist, lines past the stale limit, missing dates, and when the map or `me.md` is over size. It never edits anything.
- Fix what it reports at the next natural moment: confirm with the user, check the source, or drop the line.
- If something you see now contradicts a line (a file moved, the calendar says otherwise), trust what you see, fix the line, and mention it in one line.

## 7. Forget and show

- "Forget X": delete the line (or the `me.md` entry), then confirm in one line.
- "What do you remember about me?" or "about X": show the matching lines in plain words, not the raw file.
- "Stop remembering" or "pause": set `learning: off` in `me.md` and only read from then on.

## 8. Packs

The core above is for everything. A pack adds rules for one kind of work, and loads only when a task needs it:

- **coding**: project `BRAIN.md` files with `see <repo>:<path>` hints into code, checked against each repo's default branch. See the `coding` skill.

Add a new pack only after the same kind of task keeps coming back.
