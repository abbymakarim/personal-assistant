---
name: brain-init
description: Set up the brain in the current workspace — find the repos, create MAP.md, notes/, done-sessions/, and add the short brain snippet to AGENTS.md. Use when the user types /brain-init or asks to set up the brain in a folder.
disable-model-invocation: true
---

# Brain init

Run from the workspace root (the folder that holds your repo or repos). Change nothing outside it.

## 1. Find the repos

- A folder with a `.git` **directory** is a repo. A folder with a `.git` **file** is a worktree: list it under its main repo, don't treat it as a separate one.
- Look at the root and two levels down.
- For each repo, note its stack from the files you can see (`package.json`, `go.mod`, `pyproject.toml`, `Cargo.toml`, `pom.xml`, `Gemfile`, …) and its default branch (`git symbolic-ref --short refs/remotes/origin/HEAD`).

Write only what you saw. Don't guess what a repo is for; leave that for real work to fill in.

## 2. Create the files

Skip any that already exist and say so.

- `MAP.md` from this skill's `templates/MAP.md`. Fill the **Checkouts** section with one line per repo: `- \`<folder>/\` — <stack>, default branch <branch>`. Leave **Keywords** empty.
- `notes/`, `notes/archive/`, `done-sessions/`, and `done-sessions/INDEX.md` with a `# Done sessions` heading.

## 3. Add the snippet

- If `AGENTS.md` exists, append this skill's `templates/AGENTS-snippet.md` under its own `## Brain` heading, unless a `## Brain` section is already there.
- If it doesn't exist, create it with a `# <workspace name>` heading and the snippet.
- If `CLAUDE.md` exists and doesn't already import it, add `@AGENTS.md` at its top. If there is no `CLAUDE.md`, create one containing only `@AGENTS.md`.

## 4. Git hygiene

If the workspace root is itself a git repo, ask whether `notes/` and `done-sessions/` should be committed or ignored. Don't edit `.gitignore` without an answer.

## 5. Report

List the repos found, the files created or skipped, and one line: "The map starts empty and fills from real work at /done."
