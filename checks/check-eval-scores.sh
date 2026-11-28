#!/usr/bin/env sh
# SPDX-License-Identifier: Apache-2.0
# Copyright 2026 Pauhu Ltd
# Fails a score row with a blank model or error type, or a count that is not a whole number.
f=eval/scores.tsv
[ -f "$f" ] || { echo "FAIL: $f is missing"; exit 1; }
awk -F'\t' '
/^#/ || /^[[:space:]]*$/ { next }
!h { h = 1; next }
{
  if ($1 == "" || $2 == "") { printf "FAIL: %s line %d has a blank model or error type\n", FILENAME, NR; exit 1 }
  if ($3 !~ /^[0-9]+$/) { printf "FAIL: %s line %d has a count that is not a whole number\n", FILENAME, NR; exit 1 }
}' "$f" || exit 1
echo "PASS: $f"
