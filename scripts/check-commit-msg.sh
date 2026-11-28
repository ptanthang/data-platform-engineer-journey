#!/usr/bin/env bash
set -euo pipefail

pattern='^(feat|fix|docs|style|refactor|perf|test|build|ci|chore|revert)(\(.+\))?!?: .+'

subject=$(head -n1 "$1")

if ! echo "$subject" | grep -qE "$pattern"; then
  echo "Invalid commit message: $subject"
  echo "Expected format: <type>: <short summary in imperative mood>"
  echo "Allowed types: feat, fix, docs, style, refactor, perf, test, build, ci, chore, revert"
  exit 1
fi
