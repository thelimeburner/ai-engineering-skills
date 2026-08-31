---
name: implement-change
description: Implement an approved engineering plan with a minimal production-quality diff, following repository conventions and the independent test contract. Use only after the task is sufficiently understood and planned.
---

# Implement Change

## Goal

Implement the approved behavior with the smallest maintainable diff that follows repository rules.

## Inputs

Use the task contract, investigation, approved plan, independent test contract, and repository instructions.

## Hard rules

- Keep the diff focused on the requested behavior.
- Do not perform unrelated cleanup or refactors.
- Do not weaken, skip, delete, or rewrite a valid existing test simply to make the change pass.
- Do not suppress compiler, type, lint, or security errors without addressing and explaining the cause.
- Do not claim verification has passed unless the relevant command was actually run and observed.
- Never silently deviate from the approved behavioral contract.
- Reuse existing abstractions and dependencies where reasonable.

## Workflow

1. Re-read repository instructions and the plan before editing.
2. Implement in small coherent increments.
3. Add or update tests according to the independent test contract.
4. Maintain backward compatibility where required by the plan.
5. Add validation, authorization, tenant scoping, idempotency, failure handling, and observability required by the design.
6. Run targeted checks during implementation when they shorten the feedback loop.
7. Inspect the final diff for accidental changes, generated noise, debug code, stale comments, TODOs, unsafe logs, and unnecessary dependencies.
8. If implementation reveals a material false assumption in the plan, stop and report the discrepancy instead of inventing new behavior.

## Required output

### Implementation summary
What changed and why.

### Files changed
For each file, state its purpose in the change.

### Tests added/updated
Map tests back to the test-contract IDs when available.

### Plan deviations
Return `none` or explain every deviation and why it was necessary.

### Remaining concerns
Call out any unresolved correctness, security, compatibility, or operational concern.

### Implementation verdict
Return one of:
- `READY_TO_VERIFY`
- `BLOCKED_ON_PLAN_REVISION`
- `BLOCKED_ON_REQUIRED_DECISION`

`READY_TO_VERIFY` means implementation is complete, not that the change is correct or production-ready.
