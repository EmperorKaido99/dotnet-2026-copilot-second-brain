# .NET 2026 Copilot Second Brain

[![License: MIT](https://img.shields.io/badge/license-MIT-blue.svg)](LICENSE)
![.NET 11](https://img.shields.io/badge/.NET-11%20preview-512BD4)
![C# 15](https://img.shields.io/badge/C%23-15-239120)
![Skills](https://img.shields.io/badge/official%20skills-108-brightgreen)

An [Obsidian](https://obsidian.md) vault of .NET skills that makes GitHub Copilot sharper on .NET 11 projects. It bundles:

- **6 custom Copilot agents** for planning, implementing, reviewing, testing, tuning, and upgrading
- **Always-on instructions** and scoped rules for C#, ASP.NET Core, and tests
- **Reusable prompts** for common tasks
- **House notes** you can read and edit in Obsidian
- **108 official skills** mirrored from [dotnet/skills](https://github.com/dotnet/skills)

> .NET 11 is a preview/STS release. Everything also works on .NET 10 (LTS). Agents check the installed SDK before using new features.

## Quick start

1. Install [Obsidian](https://obsidian.md/download).
2. Clone the repo:

   ```bash
   git clone https://github.com/EmperorKaido99/dotnet-2026-copilot-second-brain.git
   ```

3. In Obsidian choose **Open folder as vault** and select the cloned folder. Start at `skills/00-index.md`.
4. Connect Copilot using one of the options below.

## Connect Copilot

### Option 1: Install into a project (recommended)

Copies instructions, agents, prompts, and chosen skills into the project's `.github/`. An existing `copilot-instructions.md` is never overwritten.

Windows (PowerShell):

```powershell
.\scripts\install-skills.ps1 -Project C:\src\MyApp
.\scripts\install-skills.ps1 -Project C:\src\MyApp -Plugins dotnet,dotnet-data,dotnet11
```

macOS, Linux, WSL:

```bash
scripts/install-skills.sh ~/src/MyApp
scripts/install-skills.sh ~/src/MyApp dotnet dotnet-data dotnet11
```

Default plugins: `dotnet`, `dotnet-aspnetcore`, `dotnet-data`, `dotnet-test`. Commit the new `.github/` folder so the whole team gets it.

### Option 2: Open the vault as a workspace

Open this folder in VS Code. Copilot reads `.github/copilot-instructions.md`, `.github/instructions/`, `.github/agents/`, and `.github/prompts/` automatically. Add your project to a multi-root workspace to use the vault notes alongside it.

### Option 3: Official plugin marketplace

Use the upstream plugins directly instead of the mirrored copies.

Copilot CLI or Claude Code:

```
/plugin marketplace add dotnet/skills
/plugin install dotnet@dotnet-agent-skills
```

VS Code (preview feature, check your version):

```jsonc
// settings.json
{
  "chat.plugins.enabled": true,
  "chat.plugins.marketplaces": ["dotnet/skills"]
}
```

## Agents

Pick them from the agent dropdown in Copilot Chat or CLI.

| Agent | Use for |
|---|---|
| `dotnet-architect` | Plan a feature or design before coding. Read-only. |
| `dotnet-implementer` | Edit, build, test, and fix a change end to end |
| `dotnet-reviewer` | High-signal review: bugs, security, async, EF Core |
| `dotnet-test-engineer` | Write deterministic tests, fix flaky ones |
| `dotnet-performance-tuner` | Measure first, then fix latency and allocations |
| `dotnet11-migrator` | Upgrade to `net11.0` and C# 15 |

Prompts (run from chat with `/`): `new-endpoint`, `review-dotnet`, `upgrade-to-dotnet11`.

## Official plugins

Mirrored from dotnet/skills. Full list in [`skills/01-official-catalog.md`](skills/01-official-catalog.md).

| Plugin | Focus |
|---|---|
| `dotnet` | Front-door C# expert, refactoring, MSBuild, breaking changes |
| `dotnet-aspnetcore` | Middleware, endpoints, real-time, APIs |
| `dotnet-blazor` | Components and interactivity |
| `dotnet-data` | EF Core and data access |
| `dotnet-test` | Running, generating, and improving tests |
| `dotnet-test-migration` | xUnit, MSTest, and VSTest migrations |
| `dotnet-upgrade` | Framework and language upgrades, including 10 to 11 |
| `dotnet11` | New .NET 11 APIs |
| `dotnet-diag` | Performance and debugging |
| `dotnet-msbuild` | Build diagnosis and speed |
| `dotnet-nuget` | Package management |
| `dotnet-ai` | LLMs, RAG, MCP, ML.NET |
| `dotnet-maui`, `dotnet-winforms` | Client UI |
| `dotnet-advanced`, `dotnet-experimental`, `dotnet-template-engine` | Specialist scenarios |

## Layout

```
.
├── AGENTS.md              Guidance for coding agents
├── .github/
│   ├── copilot-instructions.md
│   ├── agents/            6 custom agents
│   ├── instructions/      csharp, aspnet, tests (scoped with applyTo)
│   └── prompts/           reusable prompts
├── skills/                Your notes (edit these)
├── official/              Read-only mirror of dotnet/skills plugins
├── scripts/               Installers, sync, catalog builder
└── templates/             Note template
```

## Update the official skills

```bash
scripts/sync-official-skills.sh
```

This re-clones dotnet/skills, replaces `official/dotnet-skills/`, updates the commit in `official/UPSTREAM.md`, and rebuilds the catalog. Current source: see [`official/UPSTREAM.md`](official/UPSTREAM.md).

## Add your own skill

Copy `templates/skill-template.md` to `skills/`, fill it in, and link it from `skills/00-index.md`. Do not edit `official/`.

## Credits

- Official skills: [dotnet/skills](https://github.com/dotnet/skills), MIT, .NET Foundation and Contributors. License kept in `official/dotnet-skills/LICENSE`.
- Everything else: MIT, see [LICENSE](LICENSE).
