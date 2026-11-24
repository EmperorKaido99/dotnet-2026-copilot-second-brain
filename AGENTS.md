# AGENTS.md

Guidance for coding agents working in this repo.

## What this repo is

An Obsidian vault of .NET skills plus Copilot configuration for .NET 11 projects. It is mostly Markdown and small scripts.

## Layout

- `skills/`: hand-written notes. Edit these.
- `official/dotnet-skills/`: mirror of dotnet/skills. Read-only. Refresh with `scripts/sync-official-skills.sh`.
- `.github/`: Copilot instructions, agents, prompts. Edit these.
- `scripts/`: installers, sync, catalog builder.
- `templates/`: note template.

## Rules

- Do not edit anything under `official/`.
- `skills/01-official-catalog.md` is generated. Run `python3 scripts/build-catalog.py` instead of editing it.
- Use Obsidian wiki links (`[[note]]`) between notes in `skills/`.
- Keep notes short and rule-based. No em dashes.
- Agent files need `name`, `description`, and `tools` in YAML frontmatter.
- After changing scripts, run `scripts/install-skills.sh` against a temp folder to test.
