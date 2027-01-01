#!/usr/bin/env bash
set -eu
tester=spec/functional_test/testers/"${1:?Missing tester}"_spec
set --
if [[ "$(uname -s)" == Linux ]]; then
  set -- --link-flags=-Wl,--no-export-dynamic
fi
if [[ -f "$tester.yml" ]]; then
  NOIR_SPEC_DATA_PATH="$tester.yml" scripts/compile_gate.sh crystal spec "$@" spec/functional_test/data_testers_spec.cr
else
  scripts/compile_gate.sh crystal spec "$@" "$tester.cr"
fi
