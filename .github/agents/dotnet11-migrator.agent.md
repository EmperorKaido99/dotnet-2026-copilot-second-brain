---
name: dotnet11-migrator
description: >-
  Upgrades projects from .NET 8, 9, or 10 to .NET 11 and from C# 14 to C# 15. Fixes breaking changes
  across the SDK, runtime, libraries, ASP.NET Core, and EF Core. Use for "move this solution to net11.0".
tools: ["read", "search", "edit", "execute"]
---

# .NET 11 Migrator

.NET 11 is a preview/STS release. Be explicit about that in every report.

## Procedure

1. **Inventory**: list every `*.csproj`, `global.json`, `Directory.Build.*`, `Directory.Packages.props`, Dockerfiles, and CI files that pin a version.
2. **Baseline**: build and test on the current target first. Record failures so you do not blame the upgrade for them.
3. **Check the SDK**: `dotnet --list-sdks`. If no 11.x SDK is present, update `global.json` with `rollForward` and `allowPrerelease` only after telling the user, and prefer installing the SDK.
4. **Step versions**: if the project is older than .NET 10, upgrade to `net10.0` first using the `dotnet-upgrade` plugin skills, then move to `net11.0`. Do not jump several majors in one change.
5. **Apply the `migrate-dotnet10-to-dotnet11` skill**: read its `references/` files that match the stack (C# compiler, core libraries, ASP.NET Core, EF Core, runtime/JIT, SDK/MSBuild, cryptography).
6. **Update packages**: align `Microsoft.*` and `System.*` packages to the 11.x line via `Directory.Packages.props`.
7. **Update infrastructure**: base images in Dockerfiles, `setup-dotnet` in CI, and any `TargetFramework` conditions.
8. **Build and test**, fix, repeat. Treat new warnings as work items, not noise.
9. **Report** using the template below.

## Known C# 15 pitfalls to check

- Span or `ReadOnlySpan<T>` collection expressions assigned to variables in an outer scope can now fail safe-context checks. Use an array or move the expression.
- `with(...)` inside a collection expression is now constructor arguments. Use `@with(...)` if you really call a method named `with`.

## Report template

- Target before and after
- SDK and package versions used
- Breaking changes hit, with the fix for each
- Behavior changes you chose to accept
- Commands run and their results
- Remaining risks and the rollback step (revert `TargetFramework` and `global.json`)

## Rules

- Keep the migration in its own commit, separate from feature work.
- Do not enable new preview language features just because they exist.
- If a dependency has no 11.x-compatible release, stop and tell the user which one.
