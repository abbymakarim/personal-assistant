---
name: brain
description: The rules for the user's personal brain — a small memory in ~/.brain that learns from ordinary conversation, and writes its own skills for requests that keep coming back. Use at the start of any request that may depend on who the user is, their people, places, tools, habits or past requests; when the user states a lasting fact or preference, corrects you, or says "remember", "forget", "what do you know about me"; and whenever a request looks like one you've handled before.
---

# Brain

A small memory that grows from ordinary use. It stays small so it's quick to read and rarely wrong. Use your judgment; these rules set the shape.

```
~/.brain/me.md      who the user is, about 15 lines, loaded every conversation
~/.brain/BRAIN.md   ## Keywords   people, places, tools, habits, projects
                    ## Recurring  tasks that could come back, with a count
                    ## Skills     skills the brain wrote, in skills_dir
```

`BRAIN.md` starts with `<!-- brain: budget=100 stale_days=120 skills_dir=~/.claude/skills -->`. `me.md` may hold `quiet: true` (don't announce routine updates) and `learning: off` (read only; set by "pause learning").

## 1. Look before you ask

When a request touches the user's world, use `me.md` and grep `BRAIN.md` for its words and aliases. Hits are leads that may be out of date: check one when it's cheap, confirm an old one in passing ("Still at Acme?"). If what you see contradicts a line, trust what you see and fix the line.

## 2. Learn while you work

Most things belong nowhere: common knowledge, anything easy to look up again (a page, a file, the weather), one-off details.

| What came up | Where |
|---|---|
| A lasting fact (name, city, job, language, timezone) or a preference for almost everything | `me.md` |
| A person, place, account, device, project or term in their world; something that took real effort to find | A Keywords line |
| A correction ("no, I moved") | Replace the old line right away |
| A task that could come back (a chore, a routine, a "find me…") | A Recurring line (section 4) |

- Write at the end of a reply, never mid-task.
- At most two changes to `me.md` and Keywords per conversation, unless the user asks for more. Update a line before adding one.
- After a change, add one short line: "Remembered: you prefer replies in Portuguese."
- Never store passwords, codes, keys, card or account numbers, or health, money or legal details unless the user asks for that specific thing. Of other people, keep only what the user needs.

## 3. Keywords

```
- **Dana** (manager) — wants numbers first, then context. → Weekly report, Work. [2026-12-21]
- **Weekly report** — due Friday 5 pm to Dana. → Dana. see ~/Documents/Templates/weekly.docx [2026-12-21]
```

- `**Keyword** (aliases) — what it means here. → Linked, Keywords. see <path, link or app> [date confirmed]`, about 200 characters.
- Links are other keywords, so grepping one finds every line that mentions it.
- One truth per keyword: replace, never keep two versions. The header budget caps Keywords; when full, merge or drop.

## 4. Recurring tasks become skills

A repeat can only be noticed across conversations if the first time was written down. After finishing a task that could come back (not a plain question or chat), grep Recurring and Skills for its name and the user's words for it:

- A matching skill → use it and update its date.
- A matching Recurring line → raise the count, **at most once per conversation**, and refresh the date.
- Neither → add a line at `1×`, with the user's words as aliases:
  `- **Weekly report draft** (Friday report) — pull the week's numbers, write it Dana's way. 2× [2026-12-21]`

Recurring updates are quiet and don't count toward the two changes.

**Promote** when the count reaches **3×** (three different conversations), or earlier when the user says it's a regular thing ("you always do this", "make this a skill"):

1. Write `<skills_dir>/<short-name>/SKILL.md`, never over an existing skill. Frontmatter: `name`, and a `description` in the user's words so it's picked up next time.
2. Body under about 40 lines: the goal and what "done" means for this user, the steps generalised from past times (what varied becomes an input), the preferences that apply, and a last line `Made by the brain on <date> from N requests.`
3. Any step that sends, posts, pays, books, deletes or changes something for others asks the user first, every time. No secrets.
4. Move the line to Skills (`` - `name` — what it does. [date last used] ``) and tell the user in one line, offering to remove it.

At most one new skill per conversation. When the user corrects how a skill works, fix it and say so. "Remove it" deletes the folder and the line.

## 5. Forget

"Forget X":

1. Grep X's name and aliases in `me.md`, `BRAIN.md`, and every skill listed under Skills.
2. Delete X's own line or entry, and lines only about X.
3. Elsewhere remove just the reference: drop it from `→` links, reword the sentence that needed it, cut the part of a skill that depends on it. Keep everything unrelated. If a skill is mostly about X, ask before deleting it.
4. Confirm in one line, naming what else changed: "Forgot Dana; also removed her from Weekly report."

"What do you remember about me / about X?" shows the matching lines in plain words. "What skills have you made?" lists Skills.

## 6. Keep it true

`scripts/brain-check` (in this skill's folder) only reports: missing `see` paths, missing or stale dates, Skills whose folder is gone, and Keywords or `me.md` over size. Fix findings at the next natural moment: confirm, check the source, or drop the line. Drop Recurring lines that never came back; ask once before removing an unused skill.

## 7. What doesn't belong

This brain is about the user and their world. Knowledge about a codebase or other specialist work belongs to that work's own pack (for code, the coding-assistant pack). Keep it out.
