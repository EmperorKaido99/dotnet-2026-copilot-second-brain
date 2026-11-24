---
tags: [dotnet, csharp]
---

# C# 14 and C# 15

Back to [[00-index]].

## Version map

- C# 14 ships with .NET 10 (LTS).
- C# 15 ships with .NET 11, which is in preview. Confirm with `dotnet --version` and set `<LangVersion>` only if needed.

## C# 14 features worth using

`field` keyword in properties, no backing field boilerplate:

```csharp
public string Name
{
    get;
    set => field = value?.Trim() ?? throw new ArgumentNullException(nameof(value));
}
```

Null-conditional assignment:

```csharp
customer?.Order = LoadOrder();
```

Extension members, including properties:

```csharp
public static class StringExtensions
{
    extension(string value)
    {
        public bool IsBlank => string.IsNullOrWhiteSpace(value);
    }
}
```

## Everyday idioms

- Primary constructors for services: `public class OrderService(IOrderRepo repo, TimeProvider time)`.
- Collection expressions: `int[] a = [1, 2, 3]; List<int> b = [..a, 4];`.
- `required` members for DTOs, `record` for value-like data.
- Pattern matching: `if (x is { Count: > 0 } list)`.
- `ArgumentNullException.ThrowIfNull(x)`.

## C# 15 watch-outs

- `with(...)` in a collection expression is constructor arguments. Use `@with(...)` to call a method named `with`.
- Span collection expressions have a narrower safe context. Assign to an array or move the expression into the right scope.
- See `migrate-dotnet10-to-dotnet11` in [[01-official-catalog]].
