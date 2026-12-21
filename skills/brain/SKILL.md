---
name: brain
description: The rules for the user's personal brain — a small memory in ~/.brain that learns from ordinary conversation, and writes its own skills for requests that keep coming back. Use at the start of any request that may depend on who the user is, their people, places, tools, habits or past requests; when the user states a lasting fact or preference, corrects you, or says "remember", "forget", "what do you know about me"; and whenever a request looks like one you've handled before.
---

# Brain

A small memory that grows from normal use. Nobody fills it in and there are no commands to run: it learns while the user chats and asks for things, and when a kind of request keeps coming back, it writes itself a skill for it. It stays small on purpose, so it's quick to read and rarely wrong.

## Where it lives

```
~/.brain/
  me.md        who the user is, in a few lines (loaded into every conversation)
  BRAIN.md     Keywords: people, places, tools, habits, projects
               Recurring: kinds of request seen more than once
               Skills: skills the brain has written for itself
```

The skills it writes live with the agent's other skills (for Claude Code, `~/.claude/skills/<name>/`).

## 1. Look before you ask

When a request touches the user's own world (a person, a place, an account, a device, a habit, "like last time"):

1. Use what `me.md` already gave you.
2. Grep `~/.brain/BRAIN.md` for the request's keywords and their aliases. Read only the matching lines.

Hits are **leads, possibly out of date**. If you can check one cheaply (the file is there, the calendar shows it), check it. If a line is old and the answer depends on it, confirm in passing: "You're still at Acme, right?" Never make the user repeat what the brain already holds.

## 2. Learn while you work

Sort what you notice before writing anything. Most things belong nowhere.

| What came up | What to do |
|---|---|
| Common knowledge | Nothing: you already know it |
| Something easy to look up again (a web page, a file, the weather) | Nothing: look it up next time |
| A one-off detail of this request | Nothing |
| A lasting fact about the user: name, city, job, language, timezone | `me.md` |
| A preference that applies to almost everything (tone, format, language) | `me.md` |
| A person, place, account, device, project or term in their world | A **Keywords** line |
| Something that took real effort to find and will matter again | A **Keywords** line |
| A correction ("no, I moved") | Replace the old line right away |
| A kind of request you've now done before | A **Recurring** line (section 5) |

**When:** at the end of a reply, never in the middle of a task.
**How much:** at most two changes per conversation, unless the user asks you to remember more. Update a line before adding one.
**Say it:** one short line, e.g. "Remembered: you prefer replies in Portuguese." The user can say "forget that". If `me.md` says `quiet: true`, don't announce routine updates. If it says `learning: off`, only read.
**Never store** passwords, codes, keys, card or account numbers, or health, money or legal details, unless the user explicitly asks you to remember that specific thing. Of other people, keep only what the user needs (a name, a relationship, how to reach them).

## 3. me.md

About 15 lines at most. It loads into every conversation, so every line must earn its place.

```markdown
# Me
- Name: Sam. Lives in Lisbon (UTC+0). Works as a nurse, night shifts.
- Writes in English; reads Portuguese.
- Prefers short answers, no bullet points unless asked.
- Uses: Windows laptop, Outlook, Google Calendar.
quiet: false
learning: on
```

## 4. BRAIN.md: Keywords

```markdown
<!-- brain: budget=100 stale_days=120 skills_dir=~/.claude/skills -->
## Keywords
- **Mum** (Mom, mother) — prefers WhatsApp calls after 7 pm, not texts. → Family. [2026-12-21]
- **Weekly report** — due Friday 5 pm to Dana; template in Docs. → Dana, Work. see ~/Documents/Templates/weekly.docx [2026-12-21]
- **Dana** — manager; wants numbers first, then context. → Weekly report, Work. [2026-12-21]
```

- `- **Keyword** (aliases) — what it means here. → Linked, Keywords. see <path, link or app> [YYYY-MM-DD]`, about 200 characters at most.
- **Links are just other keywords.** Grepping one finds its line and every line that mentions it.
- `see` is optional: where the full detail lives, so the line can stay short.
- The date is when the line was last confirmed.
- **Budget** in the header covers Keywords. Full means merge or drop, never grow.
- One truth per keyword: replace a line when it changes.

## 5. Recurring requests become skills

The brain notices when the same *kind* of request comes back, and turns it into a skill so the next time is faster and done the user's way.

**Noticing.** After finishing a request, ask: have I done this kind of thing for this user before? Same goal, same shape, maybe different details ("draft the weekly report", "find a cheap flight to Porto", "clean up my Downloads folder"). If so, add or update a **Recurring** line:

```markdown
## Recurring
- **Weekly report draft** — pull the week's numbers, write it Dana's way, save as a Docs draft. 2× [2026-12-21]
```

The count goes up each time. A Recurring line counts as one of the two changes per conversation.

**Writing the skill.** On the **third** time (or sooner if the user says "you always do this"), write a skill:

1. Folder `<skills_dir>/<short-name>/SKILL.md`, the name in lowercase with dashes. Don't overwrite a skill that already exists with that name, whoever wrote it: pick another name.
2. Frontmatter: `name`, and a `description` that says what it does and the words the user uses to ask for it, so it's picked up next time.
3. Body, under about 40 lines:
   - the goal, and what "done" looks like for this user;
   - the steps, generalised from the times you did it (what changed each time becomes an input to ask for or look up);
   - the user's preferences that apply (link the Keywords by name: "see brain: Dana");
   - a last line: `Made by the brain on YYYY-MM-DD from N requests.`
4. Any step that sends, posts, pays, books, deletes or changes something for other people must ask the user first, every time. Write that into the skill. No secrets in a skill, ever.
5. Move the line from **Recurring** to **Skills** and tell the user in one line: "I've made a skill for weekly report drafts; say 'remove it' if you don't want it."

```markdown
## Skills
- `weekly-report-draft` — drafts Friday's report for Dana from the week's numbers. [2026-12-21]
```

**Using and improving it.** The date on a Skills line is when the skill was last used; update it when you use it. If the user corrects how it's done, fix the skill right away and say so in one line. If they say "remove it", delete the skill folder and the line.

**Limits.** Only make skills for requests that genuinely repeat, not for one topic the user asked about three times in one conversation. At most one new skill per conversation. Keep Recurring to about 20 lines; drop lines that haven't come back within the stale limit.

## 6. Keeping it true

- `brain-check` (in this skill's `scripts/`) reports `see` paths that no longer exist, stale or undated lines, a Keywords section or `me.md` over size, Skills lines whose folder is gone, and skills unused past the stale limit. It never edits anything.
- Fix what it reports at the next natural moment: confirm with the user, check the source, or drop the line. For an unused skill, ask once whether to keep it.
- If something you see now contradicts a line (a file moved, the calendar says otherwise), trust what you see, fix the line, and mention it in one line.

## 7. Forget and show

- "Forget X": delete the line or the `me.md` entry, then confirm in one line.
- "What do you remember about me?" or "about X": show the matching lines in plain words, not the raw file.
- "What skills have you made?": list the Skills lines.
- "Stop learning" / "pause": set `learning: off` in `me.md`; only read from then on.

## 8. What doesn't belong here

This brain is about the user and their world. Knowledge about a particular codebase or other specialist work belongs to that work's own pack (for code, the separate coding-assistant pack keeps a project `MAP.md` and `GLOSSARY.md`). Keep it out of the brain.
