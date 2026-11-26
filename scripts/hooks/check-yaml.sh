#!/usr/bin/env bash
# Validate YAML syntax. Uses python3 + PyYAML when available, falls back to
# ruby's YAML, and fails closed with guidance if neither is installed.
set -euo pipefail

if command -v python3 >/dev/null 2>&1 && python3 -c 'import yaml' >/dev/null 2>&1; then
	python3 - "$@" <<'EOF'
import sys
import yaml

failed = False
for path in sys.argv[1:]:
    with open(path, "rb") as f:
        try:
            list(yaml.safe_load_all(f))
        except yaml.YAMLError as exc:
            print(f"{path}: {exc}")
            failed = True
sys.exit(1 if failed else 0)
EOF
	exit $?
fi

if command -v ruby >/dev/null 2>&1; then
	ruby -ryaml -e 'ARGV.each { |p| YAML.load_file(p) }' "$@"
	exit $?
fi

echo "check-yaml: no YAML parser found (install python3+PyYAML or ruby)" >&2
exit 1
