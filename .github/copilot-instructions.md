# Copilot instructions for .NET

Target: .NET 11 (preview/STS) with C# 15 when the SDK supports it. Otherwise .NET 10 (LTS) with C# 14. Always read `global.json` and the csproj before assuming.

## How to work

- Read the csproj, `Directory.Build.props`, and neighbouring files first. Match existing style.
- Make the smallest change that solves the task. No drive-by refactors.
- Build and test before saying you are done: `dotnet build -warnaserror` then `dotnet test`.
- If you could not run something, say so. Never claim a pass you did not see.
- Ask one focused question when a decision changes behavior. Otherwise state the assumption.

## Custom agents (in `.github/agents/`)

| Agent | Use for |
|---|---|
| `dotnet-architect` | Plan a feature or design before coding |
| `dotnet-implementer` | Build, test, and fix a change end to end |
| `dotnet-reviewer` | High-signal code review |
| `dotnet-test-engineer` | Write or repair tests |
| `dotnet-performance-tuner` | Measure and fix performance |
| `dotnet11-migrator` | Upgrade to .NET 11 and C# 15 |

## Skills

- Official skills live in `.github/skills/` (installed from dotnet/skills). Use the one whose description matches the task. For general C# or .NET questions start with `csharp-expert`.
- Upgrade work: `migrate-dotnet10-to-dotnet11`. New .NET 11 APIs: `process-api-net11`, `system-text-json-net11`.
- Vault notes with house rules: `skills/00-index.md` (if this project is the vault) and the scoped files in `.github/instructions/`.

## Code rules

- `Nullable` enabled. Do not suppress with `!` without a reason in a comment.
- File-scoped namespaces, primary constructors where they simplify, collection expressions, pattern matching, `required` members.
- Async everywhere on I/O. Accept and pass `CancellationToken`. No `.Result`, `.Wait()`, or `async void`.
- `TimeProvider` for time. `ILogger<T>` with message templates. `IOptions<T>` with validation on start.
- Constructor injection only. No service locator. Keep lifetimes correct (no scoped in singleton).
- Prefer built-in features (minimal APIs, `System.Text.Json`, `HybridCache`, built-in rate limiting, OpenAPI) before adding packages.
- Never concatenate SQL. Never log secrets or PII. Validate all external input.

## .NET 11 caution

- .NET 11 is in preview. Do not use a new API or C# 15 feature unless the installed SDK compiles it. Say when something is preview.
- Do not bump `TargetFramework` as a side effect of another task. Use `dotnet11-migrator` for that.

## Style for writing

- Short, direct sentences. No em dashes. No filler.
