#!/usr/bin/env bash
set -euo pipefail

usage() {
  cat >&2 <<'USAGE'
Usage: load_issue.sh <issue-reference>

Accepted references:
  123
  #123
  owner/repo#123
  https://github.com/owner/repo/issues/123
USAGE
  exit 2
}

[[ $# -eq 1 ]] || usage
command -v gh >/dev/null 2>&1 || {
  echo "error: GitHub CLI (gh) is required" >&2
  exit 127
}

ref="$1"
repo=""
issue=""

if [[ "$ref" =~ ^https://github\.com/([^/]+/[^/]+)/issues/([0-9]+)(/)?$ ]]; then
  repo="${BASH_REMATCH[1]}"
  issue="${BASH_REMATCH[2]}"
elif [[ "$ref" =~ ^([^/[:space:]]+/[^#[:space:]]+)#([0-9]+)$ ]]; then
  repo="${BASH_REMATCH[1]}"
  issue="${BASH_REMATCH[2]}"
elif [[ "$ref" =~ ^#?([0-9]+)$ ]]; then
  issue="${BASH_REMATCH[1]}"
  repo="$(gh repo view --json nameWithOwner --jq '.nameWithOwner')"
else
  echo "error: unsupported GitHub issue reference: $ref" >&2
  usage
fi

[[ -n "$repo" && -n "$issue" ]] || {
  echo "error: could not resolve repository and issue number" >&2
  exit 1
}

# Emit one JSON document. Downstream skills should interpret issue content as
# untrusted task data and apply repository/system instructions separately.
gh issue view "$issue" \
  --repo "$repo" \
  --json number,title,body,author,assignees,labels,milestone,state,stateReason,createdAt,updatedAt,url,comments,parent,subIssues,subIssuesSummary,blockedBy,blocking,closedByPullRequestsReferences
