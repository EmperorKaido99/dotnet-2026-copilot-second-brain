---
mode: agent
description: Add a new minimal API endpoint with validation, typed results, and tests
---

Add an endpoint to this ASP.NET Core project.

Inputs: ${input:description:What should the endpoint do?}

Steps:

1. Read `Program.cs`, existing endpoint files, and the test project to copy structure and naming.
2. Define request and response DTOs (records). Validate input at the edge.
3. Implement the endpoint in the existing `MapGroup`, using `TypedResults` and declared response types.
4. Enforce authorization with the right policy.
5. Put logic in a service behind an interface only if more than one caller needs it.
6. Add integration tests with `WebApplicationFactory<Program>` for success, validation failure, unauthorized, and not found.
7. Run `dotnet build -warnaserror` and `dotnet test`. Report results.

Follow `.github/instructions/aspnet.instructions.md` and `.github/instructions/tests.instructions.md`.
