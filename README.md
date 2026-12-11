# Mastery Runbook

A universal, zero-dependency **Interactive GitBook & Blind Drill Engine** — packaged as a portable AI Agent Skill (works with **Pi**, **Hermes Agent**, **Claude Code**, **Cursor**, **Codex**, or standalone Python 3).

Turn any dense technical subject — university/cert exams, DSA pattern maps, System Design E2E, distributed systems papers, bookmarks, or codebases — into a local interactive study portal:

- **Concise Mechanism-First Chapters:** Mental-model bridge (`00-*`), focused core chapters (`01..N`), and a mandatory **Last-Minute Trap Cheat Sheet** (`99-*`).
- **Blind Drill Simulator:** Supports **MCQ**, **Multiple Answers**, and **Active Recall** (self-graded) cards with spoiler-free testing and diagnostic `why` explanations.
- **Wrong & Flagged Retest Queue:** Missed questions auto-flag into a focused retest queue until you pass them cold.
- **Balanced Mixed Mock Sim:** Pulls balanced random sets across all modules with an optional stopwatch and live readiness HUD.
- **Zero Dependencies:** Single-file Python 3 stdlib server (`scripts/runbook_server.py`) with dark/light mode, local persistence (`state.json`), math/table/code rendering, figures, local PDF viewer, and instant `/` search.

---

## Quick Install on Any Laptop

### Pi (1-Command Native Package Install)
```bash
pi install git:github.com/devdeepjs/mastery-runbook
```
Then in Pi, invoke it anytime with `/skill:mastery-runbook` (or just ask Pi to build a mastery runbook).

### Option 2 — Clone + Auto-Installer (Pi, Hermes, Claude Code, Cursor, Codex)
```bash
git clone https://github.com/devdeepjs/mastery-runbook.git
cd mastery-runbook
./install.sh
```

### Option 3 — Direct Clone into Your Agent's Skills Folder
```bash
# Pi (user-global)
git clone https://github.com/devdeepjs/mastery-runbook.git ~/.pi/agent/skills/mastery-runbook

# Hermes Agent
git clone https://github.com/devdeepjs/mastery-runbook.git ~/.hermes/skills/productivity/mastery-runbook

# Claude Code
git clone https://github.com/devdeepjs/mastery-runbook.git ~/.claude/skills/mastery-runbook

# Cursor
git clone https://github.com/devdeepjs/mastery-runbook.git ~/.cursor/skills/mastery-runbook
```

---

## Using It with Your AI Agent

Once installed, just ask your agent:
> *"Use the `mastery-runbook` skill to build an interactive GitBook + blind quiz runbook for [topic / PDFs / bookmarks] in `./my-runbook` and launch it."*

Your agent will follow `SKILL.md` and `references/authoring-guide.md` to:
1. Structure 5–10 high-signal chapters + a numbered Trap Cheat Sheet.
2. Author non-trivial scenario-based `MCQ`, `Multiple Answers`, and `Recall` drills in `questions.json`.
3. Validate everything with `--validate` and launch the local server.

---

## Standalone CLI Usage

```bash
# 1. Scaffold a new starter runbook
python3 scripts/runbook_server.py --init ./dsa-patterns-runbook

# 2. Validate manifest, chapters, questions, and figures
python3 scripts/runbook_server.py --dir ./dsa-patterns-runbook --validate

# 3. Serve locally and open in browser
python3 scripts/runbook_server.py --dir ./dsa-patterns-runbook --port 8742 --open
```

---

## Repo Layout

```text
mastery-runbook/
├── SKILL.md                       # Agent skill contract & step-by-step workflow
├── references/authoring-guide.md  # Chapter density, ASCII diagrams & quiz craft rules
├── scripts/runbook_server.py      # Zero-dependency Python 3 GitBook + Quiz server
├── templates/
│   ├── manifest.json              # Runbook metadata & chapter blueprint template
│   └── questions.json             # MCQ, Multiple Answers & Active Recall schema
├── install.sh                     # Cross-agent installer for macOS/Linux
└── LICENSE                        # MIT
```

## License
MIT
