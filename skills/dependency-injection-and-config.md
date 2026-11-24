---
tags: [dotnet, di, config]
---

# Dependency injection and configuration

Back to [[00-index]].

## Lifetimes

- Singleton: stateless or thread-safe, expensive to create.
- Scoped: per request or unit of work (`DbContext`).
- Transient: cheap and stateless.
- A singleton must not hold a scoped service. Use `IServiceScopeFactory` in background services.
- Keep `ValidateScopes` and `ValidateOnBuild` on in development.

## Options

```csharp
builder.Services.AddOptions<MailOptions>()
    .BindConfiguration("Mail")
    .ValidateDataAnnotations()
    .ValidateOnStart();
```

- Use `IOptions<T>` for static, `IOptionsSnapshot<T>` per request, `IOptionsMonitor<T>` for live reload.
- Secrets: user-secrets in dev, environment variables or a vault in production. Never commit them.

## Rules

- Constructor injection. No service locator, no `static` access to the container.
- Depend on interfaces only when there is a second implementation or a test seam.
- Use `IHttpClientFactory` with typed clients and `AddStandardResilienceHandler`.
- Inject `TimeProvider` instead of reading the clock.
- Keyed services (`[FromKeyedServices]`) for multiple implementations of one interface.
