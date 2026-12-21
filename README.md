# personal-assistant: a brain for your AI agent

A small personal memory that learns from ordinary use. You chat, ask for things and get work done; the agent quietly picks up who you are, the people and places in your life, the tools you use and how you like things done. Nobody has to fill it in.

It stays small on purpose. Most memory setups fail by writing too much: every conversation adds notes, old facts sit next to new ones, and the agent reads a diary instead of helping. This brain stores only what can't be looked up again, keeps one line per thing, replaces a line when it changes, and has a hard size limit.

It works for anything: email, your calendar, your computer, research, plans, and (with an optional pack) code.

---

## What it looks like

```
~/.brain/
  me.md        who you are, in about 15 lines (loaded into every conversation)
  BRAIN.md     one line per keyword: people, places, tools, habits, projects
  notes/       progress on longer work, so it can be picked up later
  journal/     a short record of each finished piece of work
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
<!-- brain: budget=100 stale_days=120 -->
## Keywords
- **Mum** (Mom, mother) — prefers WhatsApp calls after 7 pm, not texts. → Family. [2026-12-21]
- **Weekly report** — due Friday 5 pm to Dana; template in Docs. → Dana, Work. see ~/Documents/Templates/weekly.docx [2026-12-21]
- **Dana** — manager; wants numbers first, then context. → Weekly report, Work. [2026-12-21]
- **Screenshots** — saved to ~/Pictures/Shots, not the Desktop. see ~/Pictures/Shots [2026-12-21]
```

- **One line per keyword**, with aliases, what it means *for you*, linked keywords after `→`, an optional `see` (a path, link or app where the detail lives), and the date it was last confirmed.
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
| A lasting fact about you (name, city, job, language) | `me.md` |
| A preference ("always…", "I hate…", "keep it short") | `me.md`, or a line if it's specific |
| A person, place, account, device or project in your life | A `BRAIN.md` line |
| A correction ("no, I moved") | The old line is replaced right away |
| Something that took real effort to find | A `BRAIN.md` line |
| A request you keep repeating | It offers to make it a skill |

- **When:** at the end of a reply, never in the middle of a task.
- **How much:** at most two changes per conversation, updating an existing line before adding a new one.
- **You see it:** one short line, like "Remembered: you prefer replies in Portuguese." Say "forget that" to undo it. Set `quiet: true` in `me.md` to hide routine notices, or `learning: off` to make it read-only.
- **Never stored** unless you explicitly ask: passwords, codes, keys, card or account numbers, health, money or legal details, and private details about other people.

### When it uses what it knows

Before asking you about your world, the agent checks the brain. Old lines are treated as leads: if it can check one (the file is there, the calendar says so) it does, and if a line is old and matters, it confirms in passing ("You're still at Acme, right?"). If what it sees contradicts a line, it trusts what it sees and fixes the line.

### Keeping it true

`brain-check` reports problems and never edits anything:

```
MISSING  line 5    Weekly report: ~/Documents/Templates/weekly.docx does not exist
STALE    line 5    Weekly report: last confirmed 2026-01-05 (350 days ago)
NODATE   line 6    Trip: no [YYYY-MM-DD] date
OVER     me.md has 17 lines (keep it near 15; it loads every time)
```

It checks that `see` paths still exist, flags lines past the stale limit, and warns when `BRAIN.md` or `me.md` grows past its size. The agent fixes what it finds at the next natural moment.

---

## Install

### As a Claude Code plugin

```
/plugin marketplace add abbymakarim/personal-assistant
/plugin install brain@abbymakarim
```

Plugin skills are namespaced: `/brain:brain-setup`, `/brain:done`, `/brain:task`, `/brain:research`.

### With the install script

```bash
git clone https://github.com/abbymakarim/personal-assistant.git
cd personal-assistant
./install.sh            # into ~/.claude/skills
./install.sh --force    # replace an older install
```

Commands are then `/brain-setup`, `/done`, `/task`, `/research`.

### Then, once

Run `/brain-setup`. It creates `~/.brain`, asks three optional questions (what to call you and where you are, how you like answers, which apps you use), and adds a few lines to `~/.claude/CLAUDE.md` so every conversation can use the brain. Skip the questions if you like: it will learn as you go.

### Other agents

Everything is plain markdown and one bash script. For an agent that doesn't load skills, add the lines in `skills/brain-setup/templates/snippet.md` to whatever file it always reads (often `AGENTS.md`), with "Read ~/.brain/me.md at the start of each conversation" in place of the import line, and point it at `skills/brain/SKILL.md` for the full rules. The agent needs file access for the brain to work.

---

## Use

Just use your agent. A few things you can say:

- "Remember that I'm vegetarian." / "Forget my old address."
- "What do you remember about me?" / "What do you know about Dana?"
- "Pause learning." / "Start learning again."

And four commands:

| Command | For |
|---|---|
| `/brain-setup` | Create the brain, once |
| `/task` | Anything with several steps: sort an inbox, plan a trip, fix something on the computer. Gets the goal and "done when" clear in one round of questions. |
| `/research` | A question with a decision behind it: what to buy, where to go, which option to choose. Sources, depth and a stop rule, then an answer that marks what's confirmed. |
| `/done` | Wrap up longer work: closes the note, writes a short journal record, updates the brain, runs `brain-check`. |

---

## Packs

The core is general. A pack adds rules for one kind of work, and loads only when a task needs it.

**coding** (included): a project-level `BRAIN.md` for a repo or a folder of repos, with `see <repo>:<path>` hints that `brain-check` verifies against each repo's default branch (skipping worktrees), plus `/coding setup` and a `/coding bug` intake. Repo conventions stay in each repo's own `AGENTS.md`.

Add a new pack only when the same kind of task keeps coming back. Give it the same shape: its rules, its facts, its checks.

---

## Settings

- `BRAIN.md` first line: `<!-- brain: budget=100 stale_days=120 -->`
- `me.md`: `quiet: true|false`, `learning: on|off`

## Layout

```
.claude-plugin/        plugin.json, marketplace.json
skills/
  brain/               the rules, and scripts/brain-check
  brain-setup/         setup, and templates/ (me.md, BRAIN.md, snippet.md)
  done/                wrap up longer work
  task/                multi-step requests
  research/            scoped research
  coding/              the coding pack
install.sh
```

## Design notes

- Store only what can't be looked up again. Derived facts go stale; the source doesn't.
- One line per thing, replaced when it changes. Never two versions.
- A hard size limit. Full means merge or drop.
- Learn at the end of a reply, never mid-task, at most two changes a conversation, always said out loud.
- Old memory is a lead, confirmed before it's trusted.
- Checks are a plain script; the agent decides what to change.
