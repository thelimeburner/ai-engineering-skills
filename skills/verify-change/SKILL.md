---
name: verify-change
description: Verify a code change using the repository's real compiler, typechecker, linters, tests, static analysis, and other required checks. Use after implementation and before review or merge.
---

# Verify Change

## Goal

Produce evidence, not confidence language, that the change satisfies the repository's automated correctness gates and behavioral test contract.

## Inputs

Use repository instructions, CI configuration, package/build scripts, the current diff, test contract, and implementation report.

## Hard rules

- Never say a check passed if it was not executed successfully.
- Never silently replace a required check with a narrower or weaker one.
- Never fix a failing check by weakening the check unless the task explicitly changes the requirement it protects.
- Distinguish environment/tooling failures from code failures.
- Verification may make narrowly scoped fixes only when explicitly asked to repair failures. Otherwise report failures without editing.

## Workflow

1. Discover the authoritative verification commands from repository instructions and CI. Do not guess when they are available.
2. Inspect the diff and select additional targeted tests needed for changed behavior.
3. Run required formatting/check commands if the repository uses them.
4. Run compile/build/typecheck.
5. Run lint/static analysis/security scanning required by the repository.
6. Run targeted unit/integration tests for the change.
7. Run the broader required test suites proportionate to the repository and risk.
8. Verify migrations/generated artifacts/config validation when relevant.
9. Compare test results with every item in the independent test contract.
10. Inspect command output for warnings that represent real correctness or production risks even when exit status is zero.

## Required output

### Verification table
For every command/check report:
- check
- exact command or mechanism
- result: `PASS`, `FAIL`, `BLOCKED`, or `NOT_APPLICABLE`
- concise evidence/details

### Test-contract coverage
For each test-contract ID:
- `PROVED`
- `PARTIALLY_PROVED`
- `NOT_PROVED`

### Failures and warnings
Separate code failures from environment/tooling failures.

### Unverified areas
Anything relevant that could not be executed or observed.

### Verification verdict
Return exactly one:
- `VERIFIED`
- `NOT_VERIFIED`
- `VERIFICATION_BLOCKED`

Return `VERIFIED` only when all required checks passed and no material test-contract item is unproved.
