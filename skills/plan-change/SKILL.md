---
name: plan-change
description: Create a minimal, production-conscious implementation plan from a task and repository investigation. Use after understanding the existing system and before writing code.
---

# Plan Change

## Goal

Convert the task contract and investigation evidence into the smallest correct implementation plan.

## Inputs

Use the task requirements, `investigate-task` output when available, repository instructions, and relevant source/tests.

## Hard rules

- Do not edit code.
- Do not broaden scope for cleanup or aesthetic refactoring.
- Prefer an established repository pattern before introducing a new abstraction.
- Call out assumptions instead of burying them in the plan.
- Design for backward compatibility, failure handling, and operability where applicable.

## Workflow

1. Confirm the task contract and unresolved questions from investigation.
2. Define the minimal behavior change and what must remain unchanged.
3. Choose the repository pattern to follow and cite concrete examples from the codebase.
4. List files/components expected to change and why.
5. Describe the implementation sequence in dependency order.
6. Identify data/schema/migration changes and their forward/backward compatibility strategy.
7. Identify auth/authz, validation, tenant isolation, privacy, and secret-handling effects.
8. Identify concurrency, retries, idempotency, partial-failure, and external-side-effect concerns where relevant.
9. Define observability and rollout needs proportional to risk.
10. Define the verification strategy and exact repository commands if known.
11. State rollback/recovery considerations for medium/high-risk changes.

## Required output

### Plan summary
One concise paragraph.

### Behavioral contract
- New behavior
- Unchanged behavior
- Explicit non-goals

### Implementation steps
Numbered, ordered, and file/component specific.

### Expected diff
- Files likely modified
- Files likely added
- Migrations/config/generated artifacts

### Risk controls
For each material risk, state the mitigation built into the plan.

### Verification contract
State what evidence will be required before the change can be called correct.

### Plan assumptions
Label each assumption `verified`, `low-risk`, or `decision-required`.

### Plan verdict
Return one of:
- `READY_TO_TEST_DESIGN`
- `BLOCKED_ON_REQUIRED_DECISION`

Do not proceed when a `decision-required` assumption is unresolved.
