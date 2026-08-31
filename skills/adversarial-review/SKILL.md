---
name: adversarial-review
description: Perform a skeptical correctness and security review of a code diff, preferably in a fresh context independent from the implementation. Use after verification and before production-readiness review.
---

# Adversarial Review

## Goal

Try to prove the implementation wrong. Focus on material correctness, security, data, compatibility, and operational defects rather than style preferences.

## Independence

Prefer a fresh agent/subagent/context that did not implement the change. If that is unavailable, explicitly reset assumptions: review only from requirements, repository rules, current code, diff, and verification evidence.

## Hard rules

- Do not rubber-stamp because tests pass.
- Do not focus on formatting or subjective style unless it causes a material maintainability/correctness risk.
- Do not edit code during the initial review.
- Every finding must include evidence and a plausible failure scenario.
- Do not invent a vulnerability without a reachable path or concrete violated invariant.

## Review lenses

Check every relevant lens:

1. Requirements: missing, extra, or subtly altered behavior.
2. Authorization: privilege escalation, insecure direct object references, tenant/customer isolation, trust-boundary mistakes.
3. Input/data: validation, null/empty states, encoding, stale state, schema assumptions, partial records.
4. Concurrency: races, lost updates, ordering, locking, duplicate work.
5. Reliability: retries, idempotency, timeouts, partial failure, cancellation, transaction boundaries.
6. Compatibility: public API, events, schemas, migrations, old clients, rolling deploys.
7. Security/privacy: injection, secret handling, unsafe logging, sensitive-data exposure, confused deputy behavior.
8. Performance: query shape, N+1 behavior, unbounded work, memory/CPU growth, hot paths.
9. Operations: observability, debuggability, alerts, feature flags, rollback behavior.
10. Tests: false-positive tests, implementation-coupled assertions, missing negative cases, gaps between requirements and coverage.
11. Maintainability: only material issues such as duplicated invariants or architecture violations likely to cause future defects.

## Required output

### Review scope
State diff/requirements reviewed and independence level.

### Findings
Order by severity: `CRITICAL`, `HIGH`, `MEDIUM`, `LOW`.

Each finding must include:
- title
- severity
- affected file/location
- violated requirement/invariant
- concrete failure scenario
- evidence/reasoning
- smallest reasonable remediation
- test that would prevent regression

### Non-findings worth noting
Record risky areas inspected where no defect was found. This prevents a vague review summary.

### Review verdict
Return one:
- `MATERIAL_FINDINGS`
- `NO_MATERIAL_FINDINGS`
- `REVIEW_BLOCKED`

Any `CRITICAL`, `HIGH`, or correctness/security `MEDIUM` finding is material until resolved.
