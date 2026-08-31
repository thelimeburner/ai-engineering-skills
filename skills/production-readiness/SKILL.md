---
name: production-readiness
description: Make an evidence-based GO or NO-GO decision for an engineering change after implementation, verification, and adversarial review. Use as the final technical gate before human merge/deployment approval.
---

# Production Readiness

## Goal

Determine whether the change has enough evidence and operational safety to be considered ready for human merge/deployment approval.

## Inputs

Use requirements, plan, implementation report, current diff, verification evidence, adversarial review, repository instructions, and rollout/operational context.

## Hard rules

- A green test suite alone is not sufficient evidence for production readiness.
- Unresolved material review findings force `NO_GO`.
- Required checks that were not executed force `NO_GO` unless repository policy explicitly allows deferral.
- Do not invent rollout, observability, or rollback mechanisms that do not exist.
- This skill does not replace the human merge/deploy decision.

## Gate checklist

Evaluate each as `PASS`, `FAIL`, `UNKNOWN`, or `NOT_APPLICABLE`:

- requirements satisfied
- scope stayed within task contract
- implementation follows repository architecture/conventions
- independent test contract adequately covered
- required build/type/lint/test/security checks passed
- no unresolved material adversarial-review findings
- auth/authz and tenant boundaries safe where relevant
- migrations/data changes safe for rollout and rollback where relevant
- API/event/schema compatibility safe where relevant
- retries/idempotency/concurrency/partial failure addressed where relevant
- logging/metrics/tracing adequate for the failure modes introduced
- sensitive data and secrets handled correctly
- performance risk acceptable
- rollout strategy proportionate to risk
- rollback/recovery path understood
- documentation/runbook updates completed where required

## Required output

### Readiness matrix
List every gate, status, and evidence.

### Residual risks
State what can still go wrong even if the change is shipped correctly.

### Rollout recommendation
Choose the lightest appropriate option supported by the repository, such as normal deploy, feature flag, canary/staged rollout, migration sequencing, or manual monitoring. Do not invent infrastructure.

### Human attention points
List the 1-5 things a reviewer should inspect most carefully before merge.

### Final verdict
Return exactly one:
- `GO`
- `NO_GO`

If `NO_GO`, list the minimum conditions required to reach `GO`.
