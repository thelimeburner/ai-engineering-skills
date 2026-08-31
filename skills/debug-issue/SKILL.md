---
name: debug-issue
description: Diagnose and fix an engineering defect using evidence-first hypothesis testing. Use for production incidents, failing tests, regressions, unexpected behavior, or difficult bugs where premature code edits could cause thrashing.
---

# Debug Issue

## Goal

Find the root cause with evidence before changing code, then implement the smallest fix and prove the regression is covered.

## Hard rules

- Do not modify production code until a root-cause hypothesis has sufficient supporting evidence.
- Separate symptoms from causes.
- Prefer experiments that discriminate between hypotheses rather than broad speculative fixes.
- Preserve evidence such as logs, failing test output, traces, and reproduction steps.
- Do not make multiple speculative fixes at once.

## Workflow

1. Define expected behavior, actual behavior, impact, frequency, and known timeline.
2. Establish a reliable reproduction or the strongest available observable signal.
3. Trace the relevant code/data path without editing.
4. Generate 3-7 plausible root-cause hypotheses.
5. Rank hypotheses by likelihood and impact.
6. For each hypothesis, state evidence that would confirm it and evidence that would falsify it.
7. Run the cheapest high-information experiment that distinguishes the top hypotheses.
8. Update rankings based on observed results. Repeat until one hypothesis has sufficient evidence.
9. State the root cause and why competing hypotheses were rejected.
10. Design a regression test from the expected behavior.
11. Implement the smallest root-cause fix.
12. Run targeted and repository-required verification.
13. Inspect whether the same defect pattern exists elsewhere only after the primary fix is proven. Do not broaden the patch automatically.

## Required output

### Symptom contract
Expected vs actual behavior and reproduction/signal.

### Hypothesis table
For each hypothesis:
- rank
- hypothesis
- supporting evidence
- falsifying evidence
- next discriminating experiment
- status

### Root cause
Concrete causal explanation with evidence.

### Fix
Smallest change and why it addresses the cause rather than the symptom.

### Regression protection
Test(s) proving the defect and fix.

### Verification
Commands/checks actually executed and results.

### Debug verdict
Return one:
- `ROOT_CAUSE_FIXED_AND_VERIFIED`
- `ROOT_CAUSE_FOUND_FIX_NOT_VERIFIED`
- `ROOT_CAUSE_NOT_ESTABLISHED`
- `BLOCKED_BY_MISSING_EVIDENCE`
