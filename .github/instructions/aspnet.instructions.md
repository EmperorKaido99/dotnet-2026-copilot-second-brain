---
applyTo: "**/Program.cs,**/*Endpoint*.cs,**/*Controller*.cs,**/*Middleware*.cs,**/appsettings*.json"
---

# ASP.NET Core rules

- Use minimal APIs with `MapGroup` and typed results (`TypedResults`, `Results<Ok<T>, NotFound>`). Use controllers only if the project already does.
- Return `ProblemDetails` for errors via `AddProblemDetails()` and `UseExceptionHandler()`.
- Bind to request DTOs, never to EF entities. Validate at the edge.
- Require authorization by default: set a fallback policy, then opt out with `AllowAnonymous` deliberately.
- Add rate limiting, output caching, or `HybridCache` where traffic justifies it.
- Use built-in OpenAPI document generation. Keep response types declared on endpoints.
- Configuration: `IOptions<T>` with `ValidateDataAnnotations().ValidateOnStart()`. Secrets come from user-secrets, environment variables, or a vault. Never from committed files.
- Add health checks (`/health/live`, `/health/ready`) and OpenTelemetry for traces, metrics, and logs.
- Register services with the right lifetime. Do not capture scoped services in singletons.
- Use `IHttpClientFactory` or typed clients with resilience (`AddStandardResilienceHandler`). Never `new HttpClient()` per request.
