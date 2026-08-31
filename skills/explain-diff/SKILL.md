---
name: explain-diff
description: Explain a completed code change for a human reviewer or future on-call engineer, focusing on behavior, control flow, data, assumptions, failure modes, and operational consequences rather than line-by-line narration.
---

# Explain Diff

## Goal

Make the change understandable enough that a human engineer can review, operate, and debug it without relying on the implementation agent.

## Inputs

Use the task requirements, plan, current diff, tests, verification evidence, and production-readiness output.

## Workflow

1. Explain the user/system behavior before and after the change.
2. Walk the important control flow and data flow.
3. Explain changed invariants, state transitions, or schema semantics.
4. Explain authorization/trust boundaries if relevant.
5. Explain failure behavior, retries, idempotency, transactionality, and concurrency if relevant.
6. Explain observability and what signals would indicate a problem.
7. Explain rollout/rollback considerations.
8. Identify the code locations a future debugger should inspect first.
9. Avoid narrating trivial syntax or mechanical test setup.

## Required output

### What changed
A concise behavioral summary.

### How it works
The important control/data flow.

### Why this approach
Architecture/pattern rationale and important tradeoffs.

### Failure modes
What can fail and how the system behaves.

### Operational notes
Logs, metrics, flags, migrations, rollout, rollback, or `none`.

### Verification evidence
What was actually executed/proved.

### Debugging map
If this breaks in production:
1. first signal to check
2. first code path to inspect
3. likely state/dependency to validate

### Reviewer questions
List any assumptions or areas where human judgment is still valuable.
