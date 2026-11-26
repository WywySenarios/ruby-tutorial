#!/usr/bin/env bash
# Reject files above the size limit. Default is 500 KiB, override with
# CHECK_ADDED_LARGE_FILES_MAX (in KiB).
set -euo pipefail

limit_kib=${CHECK_ADDED_LARGE_FILES_MAX:-500}
max_bytes=$((limit_kib * 1024))

failed=0
for f in "$@"; do
	size=$(wc -c <"$f" | tr -d ' ')
	if [ "$size" -gt "$max_bytes" ]; then
		printf '%s: %d bytes exceeds the %d KiB limit\n' "$f" "$size" "$limit_kib"
		failed=1
	fi
done

exit "$failed"
