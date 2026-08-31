#!/usr/bin/env bash
set -euo pipefail

usage() {
  echo "Usage: detect_task_source.sh <task-reference>" >&2
  exit 2
}

[[ $# -eq 1 ]] || usage
ref="$1"

emit() {
  printf '{"provider":"%s","reference":"%s","rule":"%s"}\n' "$1" "$2" "$3"
}

# Explicit provider prefixes win unless their payload visibly names the other provider.
if [[ "$ref" =~ ^github:(.+)$ ]]; then
  inner="${BASH_REMATCH[1]}"
  if [[ "$inner" =~ atlassian\.net/ ]] || [[ "$inner" =~ ^[A-Za-z][A-Za-z0-9_]*-[0-9]+$ ]]; then
    emit "ambiguous" "$inner" "conflicting-explicit-provider"
  else
    emit "github" "$inner" "explicit-provider-prefix"
  fi
  exit 0
fi
if [[ "$ref" =~ ^jira:(.+)$ ]]; then
  inner="${BASH_REMATCH[1]}"
  if [[ "$inner" =~ ^https://github\.com/ ]] || [[ "$inner" =~ ^[^/[:space:]]+/[^#[:space:]]+#[0-9]+$ ]] || [[ "$inner" =~ ^#[0-9]+$ ]]; then
    emit "ambiguous" "$inner" "conflicting-explicit-provider"
  else
    emit "jira" "$inner" "explicit-provider-prefix"
  fi
  exit 0
fi

if [[ "$ref" =~ ^https://github\.com/[^/]+/[^/]+/issues/[0-9]+/?$ ]]; then
  emit "github" "$ref" "provider-url"
elif [[ "$ref" =~ ^https://[^/]+\.atlassian\.net/browse/([A-Za-z][A-Za-z0-9_]*-[0-9]+)/?$ ]]; then
  key="${BASH_REMATCH[1]}"
  emit "jira" "${key^^}" "provider-url"
elif [[ "$ref" =~ ^[^/[:space:]]+/[^#[:space:]]+#[0-9]+$ ]]; then
  emit "github" "$ref" "explicit-github-repository-reference"
elif [[ "$ref" =~ ^([A-Za-z][A-Za-z0-9_]*)-([0-9]+)$ ]]; then
  emit "jira" "${ref^^}" "jira-key"
elif [[ "$ref" =~ ^#?[0-9]+$ ]]; then
  emit "github" "$ref" "github-issue-number"
else
  emit "free-form" "$ref" "free-form"
fi
