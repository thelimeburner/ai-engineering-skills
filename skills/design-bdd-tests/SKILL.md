---
name: design-bdd-tests
description: Create a minimal BDD test plan for a change using Given/When/Then scenarios tied to its functional requirements. Use during test design or when a focused behavioral test plan is requested.
---

# Design BDD Tests

## Goal

Cover the functionality of the change with the smallest sufficient set of observable behavioral scenarios.

## Inputs

Use the task contract, acceptance criteria, behavioral contract from planning, repository testing conventions, and relevant existing tests. Prefer designing before reading the implementation diff. If only a diff is available, distinguish inferred intent from confirmed requirements; code alone does not establish the expected behavior.

## Scope and selection

- Produce a test plan; do not implement tests, change application code, or introduce a BDD framework unless separately requested.
- Derive expectations from requirements and observable outcomes, not internal methods or implementation branches.
- Cover each distinct changed behavior. A single scenario may protect multiple acceptance criteria when they describe the same behavior.
- Reuse an existing test when it already proves the required behavior; identify its file/test name and propose an update only if needed. Do not create duplicate coverage.
- Start with the main successful behavior. Add a negative, boundary, compatibility, or failure scenario only when it protects a distinct requirement or a concrete risk introduced or affected by the change.
- For a bug fix, include a regression scenario that would fail for the reported defect, or explain why reproducing it in a test is infeasible.
- Do not enumerate every input permutation or add generic security, concurrency, performance, or end-to-end scenarios unrelated to the change. Retain coverage required by repository instructions.
- Choose the cheapest reliable test layer for each outcome. BDD describes behavior and does not require end-to-end tests, Cucumber, or `.feature` files.
- Minimize redundancy, not correctness: there is no fixed scenario quota. Keep scenarios focused so unrelated behaviors can fail independently. Use a Scenario Outline only when different values exercise a meaningful rule or boundary, with a small representative Examples table.

## Workflow

1. Identify the changed functional requirements and any directly affected existing behavior that must remain intact.
2. Inspect existing coverage and assign each requirement to an existing, updated, or new test.
3. Write the remaining scenarios in Given/When/Then form, with concrete preconditions, one action, and an observable expected result. Avoid vague outcomes such as “works correctly.”
4. For each proposed scenario, ask whether removing it would leave a distinct required behavior or material risk unprotected. Remove or merge it if not.
5. Check that every functional requirement is covered and flag unresolved semantics without inventing an expected outcome.

## Required output

### Scope

A brief statement of the functionality covered and any assumptions that affect expectations. Preserve task-source metadata when supplied by the workflow.

### BDD scenarios

For each scenario, include a stable ID, the requirement(s) protected, and:

```gherkin
Scenario: <observable behavior>
  Given <relevant starting state>
  When <action or event>
  Then <specific observable outcome>
```

Use `And` only for necessary setup or outcomes. For an unchanged existing test, a concise behavior summary and test reference can replace restating its full scenario.

### Coverage and implementation mapping

A compact table with scenario ID, requirement(s), disposition (`reuse`, `update`, or `new`), test layer, existing/proposed test location, and the distinct behavior or risk that justifies keeping it. Mark proposed locations as such; do not invent existing tests. Use the same IDs when this plan becomes part of `design-tests` so implementation and verification can trace coverage without a second matrix.

### Gaps and verdict

List material uncovered behavior, required manual checks, or unresolved expectations; use `none` when there are none. Return `TEST_CONTRACT_READY` only when the functional contract is covered with clear expectations, otherwise `BLOCKED_ON_UNCLEAR_REQUIREMENT`. A ready plan is not evidence that tests have been executed.
