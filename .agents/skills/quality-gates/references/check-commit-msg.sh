#!/bin/sh
# Validate a Conventional Commit subject without a language-specific runtime.
set -eu
if [ "$#" -ne 1 ] || [ ! -r "$1" ]; then
  printf '%s\n' 'Usage: check-commit-msg.sh <commit-message-file>' >&2
  exit 2
fi
if ! LC_ALL=C awk '
  NR == 1 {
    sub(/\r$/, "")
    valid = ($0 ~ /^(feat|fix|refactor|perf|test|docs|build|ci|chore|style|config|revert)(\([A-Za-z0-9][A-Za-z0-9._\/-]*\))?!?: [^[:space:]].*$/)
  }
  END { exit(valid ? 0 : 1) }
' "$1"; then
  printf '%s\n' 'Use a semantic commit subject, e.g. feat(users): add profile endpoint' >&2
  exit 1
fi
