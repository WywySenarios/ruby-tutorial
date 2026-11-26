#!/usr/bin/env bash
# Remove trailing whitespace from the given files. Modifies files in place;
# pre-commit will ask you to re-stage them.
set -euo pipefail

if sed --version >/dev/null 2>&1; then
	# GNU sed
	sed -i -E 's/[[:blank:]]+$//' "$@"
else
	# BSD sed (macOS)
	sed -i '' -E 's/[[:blank:]]+$//' "$@"
fi
