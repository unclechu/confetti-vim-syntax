#!/usr/bin/env bash
set -o errexit || exit; set -o errtrace; set -o nounset; set -o pipefail

SCRIPT_DIR=$(dirname -- "${BASH_SOURCE[0]}")
ROOT=$(CDPATH='' cd -- "$SCRIPT_DIR/.." && pwd)

if (set -o xtrace; vim -Nu NONE -n -es -S "$ROOT/tests/check.vim"); then
	echo '[PASS] Vim operator highlighting tests passed.'
else
	>&2 echo '[FAIL] Vim operator highlighting tests failed!'
fi
