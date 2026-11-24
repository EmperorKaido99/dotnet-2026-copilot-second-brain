---
applyTo: "**/*Tests*/**/*.cs,**/*Test*.cs,**/*Spec*.cs"
---

# Test rules

- Use the framework the test project already uses. Do not mix xUnit, MSTest, and NUnit.
- One behavior per test. Name tests `Method_Scenario_ExpectedResult`.
- Arrange, Act, Assert. No loops or conditionals inside a test.
- Deterministic only: use `FakeTimeProvider`, no real clock, network, random, or shared files.
- Prefer real objects and fakes over mocks. Mock only process boundaries.
- Integration tests: `WebApplicationFactory<Program>`; real database engine via Testcontainers or SQLite when query behavior matters.
- Pass the test cancellation token into async calls.
- Cover null, empty, boundary, cancellation, and failure paths.
- A new bug fix needs a test that fails without the fix.
