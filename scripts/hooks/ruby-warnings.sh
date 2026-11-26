#!/usr/bin/env bash
# Surface Ruby warnings for staged files. -w turns warnings on and -c parses
# without executing. Any warning fails the hook so dead code and shadowed
# variables do not slip into the tutorials.
set -uo pipefail

failed=0
for f in "$@"; do
	if ! out=$(ruby -w -c "$f" 2>&1); then
		# Syntax errors are ruby-syntax's job; report them here too.
		printf '%s\n' "$out" >&2
		failed=1
		continue
	fi
	if printf '%s\n' "$out" | grep -q 'warning:'; then
		printf '%s\n' "$out" >&2
		failed=1
	fi
done

exit "$failed"
