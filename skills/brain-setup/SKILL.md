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

## 2. Fill in what's already clear

Don't ask questions. Fill `me.md` only with what is plainly evident from the conversation so far and the environment: the language they write in, their timezone or OS if the session shows it, anything they've said about themselves. Leave the rest empty; the brain learns it as you go.

## 3. Connect it

The agent needs a few always-loaded lines that point at the brain.

- **Claude Code:** append `templates/snippet.md` to `~/.claude/CLAUDE.md` under a `## Brain` heading (create the file if needed, skip if a `## Brain` section exists). The snippet imports `me.md`, so it's loaded in every session.
- **Other agents:** add the same lines to whatever file the agent always reads (often `AGENTS.md`), and replace the import line with "Read ~/.brain/me.md at the start of each conversation".

## 4. Reply

Say where the brain lives, what it filled in (if anything), and: "It fills in as we talk. Say 'forget …' anytime, or 'what do you remember about me?'"
