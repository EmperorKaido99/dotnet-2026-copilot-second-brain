---
tags: [dotnet, testing]
---

# Testing

Back to [[00-index]]. Agent: `dotnet-test-engineer`. Skills: the `dotnet-test` plugin in [[01-official-catalog]].

## Rules

- Match the existing framework (xUnit, MSTest, or NUnit). Prefer Microsoft.Testing.Platform for new projects.
- Name: `Method_Scenario_ExpectedResult`. One behavior per test.
- Arrange, Act, Assert. No logic in tests.
- Deterministic: `FakeTimeProvider`, no real network, clock, or random.
- Prefer fakes over mocks. Mock only at process boundaries.
- Integration: `WebApplicationFactory<Program>`, and a real database engine for query behavior.
- Bug fix means a failing test first.
- Flaky test: loop it 20 times, find shared state or timing, then fix.
- Coverage is a tool, not a goal. Cover failure paths and boundaries.

```csharp
[Fact]
public async Task GetOrder_UnknownId_ReturnsNotFound()
{
    using var client = factory.CreateClient();

    var response = await client.GetAsync($"/orders/{Guid.NewGuid()}", TestContext.Current.CancellationToken);

    Assert.Equal(HttpStatusCode.NotFound, response.StatusCode);
}
```
