---
name: design-tests
description: Design behavioral tests independently from an implementation so AI-written code is checked against requirements rather than against its own assumptions. Use after planning and before or alongside implementation.
---

# Design Tests

## Goal

Turn the requirements into a verification contract that is independent of the implementation details.

## Inputs

Use the task contract, acceptance criteria, plan, repository testing conventions, and existing tests. Avoid reading the implementation diff if a pre-implementation test design is possible.

## Hard rules

- Derive expected behavior from requirements, not from code that is being tested.
- Do not create tests that merely mirror implementation branches.
- Preserve existing behavior not explicitly changed by the task.
- Include negative and boundary cases proportional to risk.
- Bug fixes require a regression test that fails for the reported defect or an explicit explanation of why such a test is not feasible.

## Workflow

1. Convert each acceptance criterion into one or more observable behaviors.
2. Identify state/input boundaries and meaningful equivalence classes.
3. Add negative cases for invalid, unauthorized, missing, duplicate, stale, or conflicting input where relevant.
4. Add authorization and tenant-isolation cases for scoped resources.
5. Add concurrency, retry, idempotency, partial-failure, timeout, or ordering cases when the code has those semantics.
6. Add compatibility tests for public APIs, schemas, events, persisted data, or old clients when relevant.
7. Decide the cheapest reliable test layer for each behavior: unit, integration, contract, end-to-end, migration, or manual verification.
8. Reuse repository test helpers and conventions rather than inventing a parallel testing framework.
9. Identify behaviors that cannot be fully automated and define explicit manual/operational checks.

## Required output

### Behavioral test matrix
For every test include:
- ID
- requirement protected
- setup/input
- expected observable outcome
- test layer
- why the test matters

### Regression protection
List existing behavior that must continue to pass.

### Non-functional checks
Only when relevant:
- authorization/security
- performance/resource use
- migration compatibility
- observability
- rollout/rollback

### Coverage gaps
List anything important that cannot be proved automatically.

### Test-design verdict
Return:
- `TEST_CONTRACT_READY`
- `BLOCKED_ON_UNCLEAR_REQUIREMENT`
