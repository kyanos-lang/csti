#!/usr/bin/env bash
# In-process TAXII dispatch loopback. Exit 0 on csti_loopback_ok.
set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$ROOT"

if [[ -z "${KYANOS_LIB:-}" ]]; then
  echo "check-loopback: set KYANOS_LIB to your kyanos lib/ directory" >&2
  exit 1
fi

KYANOS="${KYANOS:-kyanos}"
mkdir -p "$ROOT/target"
"$KYANOS" build --manifest-path "$ROOT/kyanos.loopback.toml" -o "$ROOT/target/csti_loopback"
set +e
# Line-buffer stdout so `csti_loopback_ok` is visible even if process aborts in Drop.
out="$(stdbuf -oL -eL "$ROOT/target/csti_loopback" 2>&1)"
rc=$?
set -e
echo "$out"
if grep -q "csti_loopback_ok" <<<"$out"; then
  exit 0
fi
echo "check-loopback: FAILED (rc=$rc)" >&2
exit 1
