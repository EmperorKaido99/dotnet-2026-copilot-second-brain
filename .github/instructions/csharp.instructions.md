---
applyTo: "**/*.cs"
---

# C# rules

- Use the language version the project sets. C# 14 features (`field` keyword, extension members, null-conditional assignment) are fine on .NET 10 and later. C# 15 features only if the SDK compiles them.
- Prefer `record` or `record struct` for immutable data, `required` and `init` for DTOs.
- Use `is null` and `is not null`. Use switch expressions and property patterns over long `if` chains.
- Collection expressions (`[1, 2, 3]`, spread `..`) over `new List<T> { }` and `Array.Empty<T>()`.
- Do not return `null` for collections. Return empty.
- Use `ArgumentNullException.ThrowIfNull` and the other `ThrowIf*` helpers.
- Dispose with `using` declarations. Prefer `await using` for async disposables.
- Avoid `static` mutable state. Avoid `DateTime.Now`; inject `TimeProvider`.
- Public APIs get XML docs. Private code gets comments only where intent is not obvious.
- Do not catch `Exception` unless you rethrow, log with context, or are at a process boundary.
- C# 15 caveat: a Span collection expression assigned to an outer-scope variable can fail safe-context checks. Use an array or move it.
