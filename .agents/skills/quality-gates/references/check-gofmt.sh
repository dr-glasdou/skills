#!/bin/sh
set -eu
[ "$#" -gt 0 ] || exit 0
unformatted=$(gofmt -l "$@") || exit 1
if [ -n "$unformatted" ]; then
  printf 'Run gofmt on these files:\n%s\n' "$unformatted" >&2
  exit 1
fi
