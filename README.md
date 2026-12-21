# brain

A small, self-maintaining memory for coding agents.

Most agent memory setups fail the same way: they write too much. Every session adds notes, the notes get loaded into every prompt, stale facts sit next to new ones, and the agent ends up reading a diary instead of doing the work. `brain` goes the other way. It stores only what a search would have to rediscover, caps the map at a fixed size, writes to it at one moment only (when a task is done), and re-checks it against the code.

It works in a single repo, a monorepo, or a folder of many repos.

---

## How it works

### Three layers

| Layer | What's in it | Portable? |
|---|---|---|
| **Pack** (this repo) | The mechanics: how to remember, sort, check and close work | Yes, install once |
| **Workspace** | `MAP.md`, `notes/`, `done-sessions/`, your own local skills | No, grown per workspace |
| **Repo** | Each repo's own `AGENTS.md` conventions | No, owned by the repo |

Safety rules can be tightened by a lower layer, never relaxed. Otherwise the most specific file wins.

### A general core, with coding as one pack

The core is the same for every task: past work first, sorting what you learn, notes, and `/done`. The coding pieces (`MAP.md` hints into repos, `map-check`, `/task`, `/bug`, `/research`) sit on top and only matter when the task is about code. A general question loads nothing extra.

### Sorting what it learns

Before anything is written down, it is sorted. Most things belong nowhere.

| What it learned | Where it goes |
|---|---|
| Common knowledge | Nowhere: the model already knows it |
| Anything grep, `ls` or a config file can tell you | Nowhere: look it up next time |
| A fact about you | Your memory, or the workspace `AGENTS.md` |
| A fact about this workspace that cost a search | `MAP.md`, one keyword line |
| A rule for one repo | That repo's `AGENTS.md` |
| A procedure that keeps repeating | A skill (offered, never written unasked) |
| A one-off detail or progress | The session note, then the archive |

### MAP.md: one line per keyword

```markdown
<!-- brain: budget=80 stale_days=90 -->
## Keywords
- **Rombel** (study group) — class group; a user group, not a node. → Tier, Credit. Trap: assign only via activation. see web:libs/study-group/ [2026-12-21]
- **Tier** — package level; must share the invoice id with Rombel or the row drops. → Rombel, Renewal. see api:core/tier/ [2026-12-21]
```

- **Keywords are the links.** A line names other keywords after `→`. Grepping a keyword finds its own line and every line that mentions it, so the map works like a mind map with no graph database.
- **`see <repo>:<path>`** points into a repo by folder name (`.` in a single-repo workspace). DB tables and endpoints are plain text and aren't checked.
- **Budget.** The header sets a hard cap. Full means merge or drop, never grow.
- **Date.** When the line was last confirmed.

### One task, start to finish

```
new task ──> past work first ──> work ──> /done ──> map-check
             grep MAP + notes    notes     archive note,     flags moved paths,
             (leads, verify)     only      record, ≤2 map    stale lines, budget;
                                           lines             never rewrites
```

- **Nothing is written to the map mid-task.** Writing notes while working pulls attention from the work, so consolidation happens once, at `/done`.
- **Old notes are leads, not facts.** The agent verifies them against the code before relying on them, and says which note it used.
- **The map can't bloat.** At most two lines per task, and the budget caps the total.

### map-check

```bash
~/.claude/skills/brain/scripts/map-check            # from the workspace root
~/.claude/skills/brain/scripts/map-check --fetch    # git fetch every repo first
~/.claude/skills/brain/scripts/map-check --strict   # exit 1 on findings (CI, hooks)
```

- Finds repos by their `.git` directory and **skips worktrees** (a `.git` file), so feature checkouts aren't counted twice.
- Checks each hint against the repo's **default branch** (`origin/HEAD`, falling back to `origin/main`, `origin/master`, `HEAD`), not your local branch.
- Reports `MISSING`, `UNKNOWN` repo, `STALE`, `NODATE` and `OVER` budget. It only reports; `/done` (or you) decides what to change.
- Plain bash; works with macOS bash 3.2 and GNU or BSD `date`.

```
MISSING  line 10   Ghost: api:old/path.go not on origin/main
STALE    line 9    Tier: last confirmed 2026-01-02 (353 days ago)
map-check: 4 keyword lines, budget 80, stale after 90 days
repos: api(origin/main) web(origin/main)
2 finding(s)
```

---

## Install

### Option 1: as a Claude Code plugin

```
/plugin marketplace add abbymakarim/personal-assistant
/plugin install brain@abbymakarim
```

Plugin skills are namespaced, so the commands become `/brain:brain-init`, `/brain:done`, `/brain:task`, `/brain:bug`, `/brain:research`. With a plugin install, map-check lives inside the plugin folder; ask the agent to run the `brain` skill's `scripts/map-check`.

### Option 2: with the install script

```bash
git clone https://github.com/abbymakarim/personal-assistant.git
cd personal-assistant
./install.sh              # into ~/.claude/skills (all workspaces)
./install.sh --project    # into ./.claude/skills (run it from your workspace)
./install.sh --force      # replace an older install
```

Commands are then `/brain-init`, `/done`, `/task`, `/bug`, `/research`.

### Option 3: by hand

Copy the folders in `skills/` into `~/.claude/skills/` (or your workspace's `.claude/skills/`) and make `skills/brain/scripts/map-check` executable.

### Other agents

The skills are plain markdown, and the workspace side is just `AGENTS.md`, `MAP.md`, `notes/` and `done-sessions/`. Any agent that reads `AGENTS.md` follows the snippet. Whether it can load `SKILL.md` files as skills depends on the agent; if it can't, point it at `skills/brain/SKILL.md` from your `AGENTS.md`.

---

## Use

1. **Set up a workspace.** Open Claude Code in the folder that holds your repo(s) and run `/brain-init`. It lists the repos it finds, creates `MAP.md` (keywords empty), `notes/`, `done-sessions/`, and adds about 8 lines to `AGENTS.md` (plus `@AGENTS.md` in `CLAUDE.md`).
2. **Work normally.** Start structured work with `/task`, `/bug` or `/research` if you like; they ask for what's missing once, then go. The agent greps the map and notes first.
3. **Finish with `/done`.** The note is archived, a record is written, at most two map lines are added or merged, and map-check runs.

On a fresh machine the map is empty. It fills only from real work, one `/done` at a time.

### What stays loaded

Only the snippet in `AGENTS.md`, about 8 lines. The skills load when they're used, and `MAP.md` is read on demand, never injected into every prompt.

### Settings

In the first line of `MAP.md`:

```
<!-- brain: budget=80 stale_days=90 -->
```

---

## Adding a domain

The core stays general. When another kind of task keeps repeating (scheduling, research, ops), give it its own pack with the same shape: its skills, its facts, its checks. Don't add one before the tasks repeat.

## Layout

```
.claude-plugin/        plugin.json, marketplace.json
skills/
  brain/               the rules (SKILL.md) and scripts/map-check
  brain-init/          workspace setup and templates/ (MAP.md, AGENTS snippet)
  done/                close a task and consolidate memory
  task/ bug/ research/ one-round intake templates
install.sh
```

## Design notes

- Store only what a grep can't tell you. Derivable facts go stale; the code doesn't.
- One writer moment (`/done`) instead of continuous note-taking.
- Facts are true until replaced: replace the line, don't keep both versions.
- Old memory is a lead, verified before it's trusted.
- Checks are deterministic scripts; the model decides what to change.
