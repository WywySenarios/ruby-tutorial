#!/usr/bin/env bash
# Fail if any staged Ruby file has a syntax error. `ruby -c` prints
# "Syntax OK" on success; suppress that and let its error message show.
set -euo pipefail

failed=0
for f in "$@"; do
	if ! ruby -c "$f" >/dev/null; then
		failed=1
	fi
done

exit "$failed"
