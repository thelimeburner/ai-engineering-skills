#!/usr/bin/env bash
set -euo pipefail

usage() {
  cat >&2 <<'USAGE'
Usage: load_issue.sh <jira-reference>

Accepted references:
  VAN-1234
  jira:VAN-1234
  https://example.atlassian.net/browse/VAN-1234
USAGE
  exit 2
}

[[ $# -eq 1 ]] || usage
command -v acli >/dev/null 2>&1 || {
  echo "error: Atlassian CLI (acli) is required" >&2
  exit 127
}
command -v jq >/dev/null 2>&1 || {
  echo "error: jq is required" >&2
  exit 127
}

ref="$1"
ref="${ref#jira:}"
key=""
requested_site=""

if [[ "$ref" =~ ^https://([^/]+\.atlassian\.net)/browse/([A-Za-z][A-Za-z0-9_]*-[0-9]+)/?$ ]]; then
  requested_site="${BASH_REMATCH[1]}"
  key="${BASH_REMATCH[2]}"
elif [[ "$ref" =~ ^[A-Za-z][A-Za-z0-9_]*-[0-9]+$ ]]; then
  key="$ref"
else
  echo "error: unsupported Jira reference: $ref" >&2
  usage
fi

key="${key^^}"

issue_json="$(acli jira workitem view "$key" --fields '*all' --json)"
comments_json="$(acli jira workitem comment list --key "$key" --paginate --json)"

# Emit one JSON envelope. Jira uses Atlassian Document Format for many rich-text
# fields, so downstream normalization should parse semantic content rather than
# assuming description/comment bodies are plain strings.
jq -n \
  --arg key "$key" \
  --arg requestedSite "$requested_site" \
  --argjson issue "$issue_json" \
  --argjson comments "$comments_json" \
  '{key:$key, requestedSite:($requestedSite | select(length > 0)), issue:$issue, comments:$comments}'
