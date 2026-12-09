#!/bin/sh
# Checks the examples against stackledger: every valid example passes with no problem, and every
# invalid example does what its EXPECT file says: "error RULE" (exactly one error and no warning),
# "warning RULE" (exactly one warning, no error) or "unchecked RULE" (no problem: a rule the tool does not
# check yet). Run from anywhere; needs Node.js 22.12 or later.
#   STACKLEDGER_VERSION=0.18.0 scripts/check.sh
set -u
version="${STACKLEDGER_VERSION:-0.18.0}"
root="$(cd "$(dirname "$0")/.." && pwd)"
failures=0

run() { npx --yes "@brunosouzas/stackledger@$version" skills validate "$@" 2>&1; }

summary() { printf '%s\n' "$1" | sed -n 's/.*errors: \([0-9]*\), warnings: \([0-9]*\).*/\1 \2/p' | tail -1; }

fail() { printf 'FAIL %s: %s\n' "$1" "$2"; failures=$((failures + 1)); }

for dir in "$root"/examples/*/valid/*/; do
  name="${dir#"$root"/}"
  out="$(run "$dir")"; code=$?
  set -- $(summary "$out")
  # A valid case may carry the one warning its EXPECT file names (a remote plugin is skipped with one).
  want=0; [ -f "$dir/EXPECT" ] && want=1
  if [ "$code" -ne 0 ] || [ "${1:-x}" != 0 ] || [ "${2:-x}" != "$want" ]; then fail "$name" "expected no problem, got exit $code: $out"; else printf 'ok   %s\n' "$name"; fi
done

for dir in "$root"/examples/*/invalid/*/; do
  name="${dir#"$root"/}"
  set -- $(cat "$dir/EXPECT")
  expect="$1"
  out="$(run "$dir")"; code=$?
  set -- $(summary "$out")
  errors="${1:-x}"; warnings="${2:-x}"
  case "$expect" in
    error) [ "$code" -eq 1 ] && [ "$errors" = 1 ] && [ "$warnings" = 0 ] ;;
    warning) [ "$code" -eq 0 ] && [ "$errors" = 0 ] && [ "$warnings" = 1 ] ;;
    unchecked) [ "$code" -eq 0 ] && [ "$errors" = 0 ] && [ "$warnings" = 0 ] ;;
    *) false ;;
  esac && printf 'ok   %s (%s)\n' "$name" "$expect" || fail "$name" "expected $expect, got exit $code, errors $errors, warnings $warnings: $out"
done

# STR-5 is generated: the example is a private-key header, which must not be kept in the repository.
tmp="$(mktemp -d)"; trap 'rm -rf "$tmp"' EXIT
mkdir -p "$tmp/leaky"
printf -- '---\nname: leaky\ndescription: Use when showing a skill that holds a private key.\n---\n\n# Leaky\n\n```\n-----BEGIN %s-----\nAAAA\n-----END %s-----\n```\n' 'PRIVATE KEY' 'PRIVATE KEY' > "$tmp/leaky/SKILL.md"
out="$(run "$tmp")"; code=$?
if [ "$code" -eq 1 ]; then printf 'ok   generated STR-5 (error)\n'; else fail "generated STR-5" "expected exit 1, got $code: $out"; fi

[ "$failures" -eq 0 ] && echo "all examples behave as documented (stackledger $version)" || { echo "$failures failure(s)"; exit 1; }
