#!/usr/bin/env bash
# Ensure every non-empty file ends with exactly one newline. Modifies files in
# place; pre-commit will ask you to re-stage them.
set -euo pipefail

for f in "$@"; do
	# Command substitution strips trailing newlines, so "$(cat "$f")" is the
	# file content without any; printf restores exactly one.
	if [ -s "$f" ]; then
		printf '%s\n' "$(cat "$f")" >"$f"
	fi
done
