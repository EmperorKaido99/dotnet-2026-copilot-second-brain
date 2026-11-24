---
tags: [dotnet, aspnet]
---

# ASP.NET Core minimal APIs

Back to [[00-index]].

```csharp
var app = builder.Build();

var orders = app.MapGroup("/orders").RequireAuthorization();

orders.MapGet("/{id:guid}", async Task<Results<Ok<OrderDto>, NotFound>> (
    Guid id, IOrderService svc, CancellationToken ct) =>
    await svc.FindAsync(id, ct) is { } o ? TypedResults.Ok(o) : TypedResults.NotFound());
```

## Rules

- Group routes with `MapGroup`. Apply auth, filters, and OpenAPI tags per group.
- Use `TypedResults` and `Results<...>` so response types are real and documented.
- Errors: `AddProblemDetails()` plus `UseExceptionHandler()`. Return RFC 9457 problem responses.
- Validate request DTOs at the edge. Do not bind entities.
- Set a fallback authorization policy. Opt out explicitly with `AllowAnonymous`.
- Built-in OpenAPI: `AddOpenApi()` and `MapOpenApi()`.
- Add rate limiting and output caching for public endpoints.
- Health: `/health/live` and `/health/ready`.

Related: [[dependency-injection-and-config]], [[security]], [[testing]].
