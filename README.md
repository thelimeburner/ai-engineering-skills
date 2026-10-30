# AI Engineering Skills

A portable set of Agent Skills for using coding agents as an engineering workflow rather than a code generator.

The core loop is:

`load-task -> investigate-task -> plan-change -> design-tests -> implement-change -> verify-change -> adversarial-review -> production-readiness -> explain-diff`

`develop-task` orchestrates that loop. `load-task` routes GitHub, Jira, or free-form work into one provider-neutral task contract. `debug-issue` is a separate evidence-first debugging workflow.

During `design-tests`, `design-bdd-tests` creates the functional Given/When/Then plan. Reuse existing coverage and add only the scenarios needed to protect distinct changed behaviors or material risks; BDD does not require a new framework or an end-to-end suite.

## Design principles

- AI owns execution; engineers own correctness and risk.
- Separate understanding, planning, implementation, verification, and review.
- Prefer small diffs over broad rewrites.
- Derive tests from requirements, not from the implementation.
- Never allow the implementation agent to declare its own work production-ready without independent checks.
- Treat repository instructions, CI, tests, static analysis, and security controls as hard constraints.
- Route task providers deterministically; never probe multiple trackers and guess.
- Stop rather than guess when a missing decision could materially change product behavior, security, data integrity, or compatibility.

## Included skills

| Skill | Purpose |
| --- | --- |
| `load-task` | Detect GitHub vs Jira vs free-form input and normalize provider output. |
| `load-github-issue` | Fetch a GitHub issue and normalize it into the workflow task contract. |
| `load-jira-issue` | Fetch a Jira work item and normalize it into the same task contract. |
| `investigate-task` | Trace the relevant system before changing code. |
| `plan-change` | Produce the smallest viable implementation plan and identify risks. |
| `design-tests` | Turn requirements into an implementation-independent behavioral test plan. |
| `design-bdd-tests` | Create the smallest sufficient BDD plan for the change, reusing existing functional coverage. |
| `implement-change` | Implement the approved plan with a minimal, focused diff. |
| `verify-change` | Run the repository's actual correctness checks and report evidence. |
| `adversarial-review` | Review the diff skeptically for correctness, security, and operational failures. |
| `production-readiness` | Make a GO / NO-GO readiness decision using concrete evidence. |
| `explain-diff` | Explain the change for a human reviewer and future on-call engineer. |
| `debug-issue` | Diagnose bugs using ranked hypotheses and falsifying evidence before editing. |
| `develop-task` | Orchestrate the full feature/fix workflow. |

## Task-source routing

`load-task` uses syntax, not guesses:

| Input | Provider |
| --- | --- |
| `123` | GitHub issue 123 in current repo |
| `#123` | GitHub issue 123 in current repo |
| `owner/repo#123` | GitHub |
| GitHub issue URL | GitHub |
| `VAN-1234` | Jira |
| `jira:VAN-1234` | Jira |
| `https://example.atlassian.net/browse/VAN-1234` | Jira |
| ordinary prose | Free-form requirements |

Explicit `github:` / `jira:` prefixes are supported. If a prefix contradicts the embedded reference (for example `jira:https://github.com/...`), the workflow blocks rather than guessing.

A bare number intentionally means GitHub. Jira work items should use their normal project key (`ABC-123`) or an explicit Jira reference.

## Repository instructions

Copy `templates/AGENTS.example.md` into the repository and customize it. The skills intentionally contain process, while the repository file contains local architecture, commands, security rules, and conventions.

Repository instructions are authoritative. If they conflict with a generic suggestion in a skill, follow the repository.

## Installation

Each folder under `skills/` is a self-contained Agent Skill with a `SKILL.md` file. Import the folders or the included ZIP bundles using the skills mechanism supported by your coding agent.

The combined ZIP is convenient for source control; individual ZIPs are convenient when an agent expects one skill per import.

### GitHub fallback

`load-github-issue/scripts/load_issue.sh` uses GitHub CLI (`gh`) when a native/connected GitHub tool is not available.

### Jira fallback

`load-jira-issue/scripts/load_issue.sh` uses Atlassian CLI (`acli`) and `jq` when a native/connected Jira tool is not available. It retrieves all work-item fields and paginates comments. Authenticate `acli` according to your organization's approved Jira setup before using the fallback.

Jira Cloud uses rich structured content (Atlassian Document Format) for fields such as descriptions/comments, so the loader preserves JSON and lets the skill normalize semantics rather than flattening rich text unsafely.

## Recommended usage

For GitHub Issues:

`Use develop-task to implement 123.`

`Use develop-task to implement #123.`

`Use develop-task to implement owner/repo#123.`

For Jira:

`Use develop-task to implement VAN-1234.`

`Use develop-task to implement jira:VAN-1234.`

For free-form feature work:

`Use develop-task to add request coalescing to the client.`

For a focused phase:

`Use investigate-task on <task>. Do not modify code.`

`Use design-bdd-tests to create a minimal Given/When/Then test plan for <change>.`

`Use adversarial-review on the current diff against <requirements>.`

For production bugs:

`Use debug-issue. Here are the symptoms/logs/reproduction steps: ...`

## Human gates

The workflow is designed to run autonomously when the task is well specified, but it should stop on decisions that require human ownership, including:

- a remote task source that cannot be fetched, is already resolved, explicitly targets another repository, or contains materially conflicting requirements
- a remotely sourced task that changed materially while implementation was underway
- unclear product semantics with multiple materially different behaviors
- authorization or trust-boundary changes without an established repository pattern
- destructive or irreversible data operations
- uncertain public API compatibility
- cryptographic or secret-handling design changes
- a failing verification check that cannot be explained without weakening the check

A human still owns the final merge and deployment decision.
