# personal-assistant: a brain for your AI agent

A small personal memory that learns from ordinary use. You chat and ask for things; the agent quietly picks up who you are, the people and places in your life, the tools you use and how you like things done. When the same kind of request keeps coming back, it writes itself a skill for it. Nobody fills anything in, and there are no commands to learn.

It stays small on purpose. Most memory setups fail by writing too much: every conversation adds notes, old facts sit next to new ones, and the agent reads a diary instead of helping. This brain stores only what can't be looked up again, keeps one line per thing, replaces a line when it changes, and has a hard size limit.

It's for everyday things: email, your calendar, your computer, research, plans. Code projects have their own companion pack (see [Coding](#coding)).

---

## What it looks like

```
~/.brain/
  me.md        who you are, in about 15 lines (loaded into every conversation)
  BRAIN.md     Keywords   people, places, tools, habits, projects
               Recurring  tasks that could come back, with a count
               Skills     skills the brain wrote for itself
```

`me.md`:

```markdown
# Me
- Name: Sam. Lives in Lisbon (UTC+0). Works as a nurse, night shifts.
- Writes in English; reads Portuguese.
- Prefers short answers, no bullet points unless asked.
- Uses: Windows laptop, Outlook, Google Calendar.
```

`BRAIN.md`:

```markdown
<!-- brain: budget=100 stale_days=120 skills_dir=~/.claude/skills -->
## Keywords
- **Mum** (Mom, mother) — prefers WhatsApp calls after 7 pm, not texts. → Family. [2026-12-21]
- **Weekly report** — due Friday 5 pm to Dana; template in Docs. → Dana, Work. see ~/Documents/Templates/weekly.docx [2026-12-21]
- **Dana** — manager; wants numbers first, then context. → Weekly report, Work. [2026-12-21]

## Recurring
- **Cheap flights** — find flights under a budget, cheapest first, no red-eyes. 2× [2026-12-20]

## Skills
- `weekly-report-draft` — drafts Friday's report for Dana from the week's numbers. [2026-12-21]
```

- **One line per keyword**: aliases, what it means *for you*, linked keywords after `→`, an optional `see` (a path, link or app where the detail lives), and the date it was last confirmed.
- **Keywords are the links.** Looking up "Dana" also finds "Weekly report", because that line mentions her. It works like a mind map, with nothing but text.

---

## How it learns

### While you chat

The agent sorts what comes up before writing anything:

| What came up | What happens |
|---|---|
| Common knowledge | Nothing: the model already knows it |
| Something easy to look up again (a web page, a file, the weather) | Nothing: it looks it up next time |
| A one-off detail | Nothing |
| A lasting fact about you, or a preference for almost everything | `me.md` |
| A person, place, account, device or project in your life | A Keywords line |
| A correction ("no, I moved") | The old line is replaced right away |
| A kind of task that could come back (a chore, a routine, a "find me…") | A Recurring line from the first time, counted once per conversation |

- **When:** at the end of a reply, never in the middle of a task.
- **How much:** up to two profile or keyword changes per conversation. Corrections and explicit requests are exempt.
- **You see it:** one short line, like "Remembered: you prefer replies in Portuguese." Say "forget that" to undo it.
- **Forgetting is thorough:** "forget Dana" searches her name and aliases in `me.md`, `BRAIN.md` and the brain's own skills, removes her line and the references to her, keeps everything unrelated, and tells you what else changed.
- **Never stored** unless you explicitly ask: passwords, codes, keys, card or account numbers, health, money or legal details, and private details about other people.

### Recurring requests become skills

Each conversation starts fresh, so repetition can only be noticed if the first time was written down. The brain records any task that could come back as a Recurring line from its **first** occurrence (quietly, outside the two-changes limit), with your own words for it as aliases, so a differently worded request still matches. Lines that never come back expire.

Before starting, the agent matches requests by intent and uses any matching skill. The count goes up at most once per conversation. When the same kind of task has come up in **three separate conversations** (drafting the weekly report, finding cheap flights, cleaning up Downloads), or earlier if you say it's a regular thing, the brain writes a skill for it:

- a short `SKILL.md` in your skills folder, with the goal, the steps generalised from the times it did it, and your preferences for it;
- a description in your own words, so the skill is picked up the next time you ask;
- anything that sends, posts, pays, books or deletes always asks you first, every time;
- one line to tell you: "I've made a skill for weekly report drafts; say 'remove it' if you don't want it."

It improves the skill when you correct how it's done, and asks whether to keep one you haven't used in a while. At most one new skill per conversation, and never for something you only asked about in a single sitting.

### When it uses what it knows

Before asking you about your world, the agent checks the brain. Old lines are treated as leads: if it can check one (the file is there, the calendar says so) it does, and if a line is old and matters, it confirms in passing ("You're still at Acme, right?"). If what it sees contradicts a line, it trusts what it sees and fixes the line.

### Keeping it true

`brain-check` reports problems and never edits anything:

```
MISSING  line 5    Old template: ~/Documents/old.docx does not exist
STALE    line 8    Old habit: hasn't come back in 354 days; drop it
MISSING  line 11   skill ghost-skill: no ~/.claude/skills/ghost-skill/SKILL.md
UNUSED   line 12   skill flight-search: not used in 354 days; ask whether to keep it
```

It flags duplicate labels and recurring tasks matching skill names, checks that `see` paths still exist, flags stale or undated lines, skills that were deleted or haven't been used, and warns when the keywords or `me.md` grow past their size. The agent fixes what it finds at the next natural moment.

---

## Install

### As a Claude Code plugin

```
/plugin marketplace add abbymakarim/personal-assistant
/plugin install brain@personal-assistant
```

### With the install script

```bash
git clone https://github.com/abbymakarim/personal-assistant.git
cd personal-assistant
./install.sh            # into ~/.claude/skills
./install.sh --force    # replace an older install
```

### Then, once

Run `/brain-setup` (`/brain:brain-setup` with the plugin). It creates `~/.brain`, fills in only what's already clear from the conversation (the language you write in, your timezone), and adds a few lines to `~/.claude/CLAUDE.md` so every conversation can use the brain. It asks you nothing: the rest is learned as you go.

### Other agents

Everything is plain markdown and one bash script. For an agent that doesn't load skills, add the lines in `skills/brain-setup/templates/snippet.md` to whatever file it always reads (often `AGENTS.md`), with "Read ~/.brain/me.md at the start of each conversation" in place of the import line, point it at `skills/brain/SKILL.md` for the full rules, and set `skills_dir` in the `BRAIN.md` header to where that agent loads skills from. The agent needs file access for the brain to work.

---

## Use

Just use your agent. Things you can say:

- "Remember that I'm vegetarian." / "Forget my old address."
- "What do you remember about me?" / "What do you know about Dana?"
- "What skills have you made?" / "Remove the flight skill."
- "Pause learning." / "Start learning again."

---

## Coding

This brain is about you, not your codebases. For code projects, install the companion pack [coding-assistant](https://github.com/abbymakarim/coding-assitant): a project `MAP.md` and `GLOSSARY.md`, checked against each repo's default branch. The two work alone or together, and never share files.

## Settings

- `BRAIN.md` first line: `<!-- brain: budget=100 stale_days=120 skills_dir=~/.claude/skills -->`
- `me.md`: `quiet: true|false` (hide routine "Remembered" notices), `learning: on|off`

## Layout

```
.claude-plugin/        plugin.json, marketplace.json
skills/
  brain/               the rules, and scripts/brain-check
  brain-setup/         one-time setup, and templates/ (me.md, BRAIN.md, snippet.md)
install.sh
```

## Design notes

- Store only what can't be looked up again. Derived facts go stale; the source doesn't.
- One line per thing, replaced when it changes. Never two versions.
- A hard size limit. Full means merge or drop.
- Learn at the end of a reply, never mid-task, up to two routine profile or keyword changes per conversation.
- Repetition, not guessing, decides when a skill is worth writing.
- Old memory is a lead, confirmed before it's trusted.
- Checks are a plain script; the agent decides what to change.
