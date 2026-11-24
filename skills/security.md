---
tags: [dotnet, security]
---

# Security

Back to [[00-index]].

## Rules

- Validate all external input at the boundary. Reject, do not sanitize silently.
- Parameterize every query. EF Core `FromSql` with interpolation is parameterized. `FromSqlRaw` with concatenation is not.
- Authentication and authorization: set a fallback policy, check resource ownership, never trust client-sent IDs for access.
- Secrets never live in source, logs, or images. Use user-secrets, environment variables, or a vault. Rotate on leak.
- Passwords: use ASP.NET Core Identity or a vetted library. Never roll your own hashing.
- Use Data Protection APIs for tokens and cookies. Set `HttpOnly`, `Secure`, and `SameSite`.
- CORS: explicit origins, no wildcard with credentials.
- HTTPS and HSTS on. Security headers via middleware.
- Do not deserialize untrusted data with `BinaryFormatter` (removed) or polymorphic type-name handling.
- Keep dependencies current. Run `dotnet list package --vulnerable` in CI.
- Log security events. Never log tokens, passwords, or full PII.
