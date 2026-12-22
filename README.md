# personal-assistant

The tiniest brain for an AI assistant. It starts out knowing nothing about you and slowly learns one thing: **what's important to you, and why.**

It doesn't save your chats. A good assistant doesn't remember every conversation; they remember what matters. So whatever comes up, this one asks itself a single question:

> Is this important to this person, and why?

The *why* is what makes it useful. "Dana emailed about Friday" helps once. "Dana's emails come first, she approves the budget" helps with every email after it.

## The same question for everyone

| Someone who… | It asks | It might keep |
|---|---|---|
| has a busy inbox | Is this email important? | School emails come first, the replies have deadlines. |
| has a full calendar | Is this meeting important? | Never move Thursday's call, it's the only time the whole team can meet. |
| prepares taxes | Is this document important for this client? | Ask this client for freelance invoices early, they were missing last year. |
| runs a cake shop | Is this way of doing it important? | Always ask about allergies before taking an order, a customer once had a reaction. |

## What it looks like

One skill, and one page of plain text at `~/.brain.md`. Open it, change it or delete it whenever you like.

The page never grows past one page. When it's full, whatever matters least goes, so it gets more accurate instead of longer.

## Install

In Claude Code:

```
/plugin marketplace add abbymakarim/personal-assistant
/plugin install brain@personal-assistant
```

Or copy [`skills/brain/SKILL.md`](skills/brain/SKILL.md) to `~/.claude/skills/brain/SKILL.md`.

Then use your assistant as usual. The first time, it asks if it may add one line to `~/.claude/CLAUDE.md`, so it has its brain in every conversation. If it asks for permission each time it writes, allow `Edit(~/.brain.md)` in your Claude Code settings.

It works with any agent that can read and write files: give it the text of `SKILL.md`, and have it load `~/.brain.md` at the start.

## Say it if you want to

You don't have to teach it, but you can: "this matters to me", "forget that", "what do you think is important to me?"

## Coming from 0.4 or older

The old brain lived in the `~/.brain/` folder. Ask your assistant to move what's still important from it into `~/.brain.md`. Then remove the `## Brain` section from `~/.claude/CLAUDE.md` and, if you used the install script, the old `brain-setup` folder and `brain/scripts` in `~/.claude/skills`.
