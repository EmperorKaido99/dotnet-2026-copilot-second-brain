---
tags: [dotnet, efcore]
---

# EF Core

Back to [[00-index]]. Deeper skill: `optimizing-ef-core-queries` in [[01-official-catalog]].

## Rules

- `DbContext` is scoped and short-lived. Never share it across threads or keep it in a singleton.
- Read paths: `AsNoTracking()` and project with `Select` into DTOs. Fetch only needed columns.
- Avoid N+1: use `Include` or, better, a projection. For large graphs use `AsSplitQuery()`.
- Never return `IQueryable` out of a repository. Materialize with `ToListAsync(ct)`.
- Page with keyset pagination for large tables. Always bound result sets.
- Bulk writes: `ExecuteUpdateAsync` and `ExecuteDeleteAsync` instead of load-modify-save loops.
- Migrations are code reviewed. Generate with `dotnet ef migrations add Name`, review the SQL, and apply in a deploy step, not at app start in production.
- Index columns used in filters and joins. Check query plans for slow queries.
- Do not use the in-memory provider to test query behavior. Use SQLite or Testcontainers.
- Log SQL in dev with `LogTo`. Do not enable sensitive data logging in production.
- Use concurrency tokens (`rowversion` or `IsConcurrencyToken`) for contested rows.
