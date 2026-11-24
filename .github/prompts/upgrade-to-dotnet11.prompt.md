---
mode: agent
description: Plan and run an upgrade to .NET 11 and C# 15
---

Use the `dotnet11-migrator` agent to move ${input:target:solution or project path} to `net11.0`.

Baseline build and tests first, apply the `migrate-dotnet10-to-dotnet11` skill, fix breaking changes, update packages and CI images, and report using the migrator template. Keep it in a separate commit.
