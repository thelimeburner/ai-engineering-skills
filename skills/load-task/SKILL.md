---
name: load-task
description: Detect the provider for an engineering task reference and route it to the appropriate source loader, producing one provider-neutral task source contract. Use before develop-task when the input may be a GitHub issue, Jira work item, explicit provider reference, or free-form requirements.
---

# Load Task

## Goal

Resolve a task reference deterministically, fetch it from the correct provider when needed, and return one normalized task-source contract for the rest of the engineering workflow.

Downstream skills must not need provider-specific logic.

## Routing precedence

Use the first matching rule. Do not guess based on repository history, issue titles, or which integrations happen to be available.

1. Explicit provider prefix:
   - `github:<reference>` -> GitHub
   - `jira:<reference>` -> Jira
2. Provider URL:
   - `https://github.com/<owner>/<repo>/issues/<number>` -> GitHub
   - `https://<site>.atlassian.net/browse/<KEY-NUMBER>` -> Jira
3. Explicit GitHub repository reference:
   - `<owner>/<repo>#<number>` -> GitHub
4. Jira work-item key:
   - `<PROJECT>-<number>` where project is letters followed by letters/digits/underscores -> Jira
   - matching is case-insensitive; normalize the key to uppercase for lookup
5. GitHub issue number:
   - `#<number>` -> GitHub issue in the current repository
   - `<number>` -> GitHub issue in the current repository
6. Otherwise treat the input as free-form task requirements. Do not try to interpret arbitrary prose as a Jira/GitHub reference.

Examples:

- `123` -> GitHub
- `#123` -> GitHub
- `owner/repo#123` -> GitHub
- `github:#123` -> GitHub
- `VAN-1234` -> Jira
- `jira:VAN-1234` -> Jira
- `https://acme.atlassian.net/browse/VAN-1234` -> Jira
- `Fix the flaky session refresh test` -> free-form task

## Ambiguity policy

- A bare numeric identifier is GitHub by convention for this workflow.
- A Jira numeric database ID without a project key is not accepted implicitly. Require `jira:<id>` or a Jira URL if numeric Jira IDs must be supported by the environment.
- If an explicit provider prefix conflicts with the embedded URL/provider syntax, return `BLOCKED_AMBIGUOUS_TASK_SOURCE` rather than picking one.
- Do not probe multiple providers to see which happens to contain the identifier. Provider detection must be syntax-driven.

## Provider loading

### GitHub

Run `load-github-issue` with the provider prefix removed.

### Jira

Run `load-jira-issue` with the provider prefix removed.

### Free-form

Create the provider-neutral contract directly from the user's supplied requirements and mark the source as `free-form`. Do not invent missing acceptance criteria.

## Provider-neutral task source contract

Every source loader must normalize to these fields even when some are empty:

### Source identity
- `provider`: `github`, `jira`, or `free-form`
- `canonical_id`: provider-stable human-readable ID, e.g. `owner/repo#123` or `VAN-1234`
- `url`: canonical source URL when available
- `title`
- `state`
- `updated_at`
- `fetched_at` when remotely fetched
- `source_method`

### Requested behavior
- user/system-visible behavior requested
- explicit acceptance criteria
- constraints
- non-goals
- reproduction steps/examples for bugs

### Context
- labels/components/tags
- assignee/owner
- priority when available
- parent/epic/milestone when available
- dependencies/blockers/linked work
- relevant comments/clarifications

### Source conflicts and unknowns
For every unresolved ambiguity:
- statements/interpretations in conflict
- source of each statement
- whether repository investigation may resolve it
- whether human/product/security input is required

### Source integrity
- fetch status
- whether the task appears already resolved
- implementation repository consistency when provider metadata makes that check possible
- source revision marker (`updated_at` or equivalent) for later stale-source checks

## Required output

### Task routing
- original reference
- detected provider
- matched routing rule
- normalized provider reference

### Task source contract
Return the provider-neutral contract above.

### Load verdict
Return exactly one:
- `READY_FOR_INVESTIGATION`
- `BLOCKED_AMBIGUOUS_TASK_SOURCE`
- `BLOCKED_SOURCE_UNAVAILABLE`
- `BLOCKED_SOURCE_ALREADY_RESOLVED`
- `BLOCKED_SOURCE_MISMATCH`
- `BLOCKED_ON_REQUIREMENT_CONFLICT`

Preserve a provider loader's blocked verdict by mapping it to the nearest provider-neutral verdict rather than discarding the reason.
