---
tags: [dotnet, async, performance]
---

# Async and performance

Back to [[00-index]]. Agent: `dotnet-performance-tuner`. Skills: the `dotnet-diag` plugin in [[01-official-catalog]].

## Async rules

- Async all the way. No `.Result`, `.Wait()`, or `GetAwaiter().GetResult()` on request paths.
- Accept `CancellationToken` and pass it down.
- No `async void` except event handlers.
- Do not fire and forget. Use a hosted service or channel with error handling.
- Return `ValueTask` only when measured to help.
- Libraries: `ConfigureAwait(false)`. Apps: not needed in ASP.NET Core.
- Parallel I/O: `Task.WhenAll`. Parallel CPU: `Parallel.ForEachAsync` with a bounded degree.

## Performance rules

- Measure first: BenchmarkDotNet in Release with `[MemoryDiagnoser]`.
- Biggest wins are fewer round trips and N+1 removal, not micro-optimizations.
- Hot paths: `Span<T>`, `ArrayPool<T>`, `FrozenDictionary`, `SearchValues`, `StringBuilder`.
- Avoid LINQ and boxing inside tight loops once measured.
- Use `HybridCache` for expensive reads. Set sizes and expirations.
- Consider ReadyToRun or Native AOT for startup-sensitive services, after checking library support.
- Report before and after numbers with the SDK version and machine.
