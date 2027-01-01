#!/usr/bin/env bash
set -uo pipefail
# On macOS, the OS caps the soft limit at 65520 KB.
ulimit -s 65520 2>/dev/null || true
logs=$(mktemp -d)
trap 'rm -rf "$logs"' EXIT
./bin/noir_spec --tag '~functional' > "$logs/unit.log" 2>&1 & unit_pid=$!
./bin/noir_spec --tag functional > "$logs/functional.log" 2>&1 & functional_pid=$!
failed=0
wait $unit_pid || failed=1
wait $functional_pid || failed=1
for half in unit functional; do
  echo "--- $half half ---"
  cat "$logs/$half.log"
done
exit $failed
