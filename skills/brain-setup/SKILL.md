---
name: brain-setup
description: Create the user's brain in ~/.brain and connect it so every conversation can use it. Use when the user types /brain-setup, asks to set up the brain or memory, or when the brain skill is used and ~/.brain doesn't exist yet.
disable-model-invocation: true
---

# Brain setup

## 1. Create the folder

Skip anything that already exists, and say so.

- `~/.brain/me.md` from this skill's `templates/me.md`
- `~/.brain/BRAIN.md` from `templates/BRAIN.md`
- `~/.brain/notes/` and `~/.brain/journal/`, with `journal/INDEX.md` containing `# Journal`

## 2. Ask three things, once

In one message, all optional:
1. What should I call you, and where are you (city or timezone)?
2. How do you like answers: short or detailed, which language?
3. Which apps do you use most (mail, calendar, notes, OS)?

Write the answers to `me.md`. Skipped questions stay empty: the brain will learn them as you go.

## 3. Connect it

The agent needs a few always-loaded lines that point at the brain.

- **Claude Code:** append `templates/snippet.md` to `~/.claude/CLAUDE.md` under a `## Brain` heading (create the file if needed, skip if a `## Brain` section exists). The snippet imports `me.md`, so it's loaded in every session.
- **Other agents:** add the same lines to whatever file the agent always reads (often `AGENTS.md`), and replace the import line with "Read ~/.brain/me.md at the start of each conversation".

## 4. Reply

Say where the brain lives, what it knows so far (from step 2), and: "It fills in as we talk. Say 'forget …' anytime, or 'what do you remember about me?'"
