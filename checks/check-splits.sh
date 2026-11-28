#!/usr/bin/env sh
# SPDX-License-Identifier: Apache-2.0
# Copyright 2026 Pauhu Ltd
# Fails a split row with a blank field, or a source document in more than one split.
f=data/splits/hashes.tsv
[ -f "$f" ] || { echo "FAIL: $f is missing"; exit 1; }
awk -F'\t' '
/^#/ || /^[[:space:]]*$/ { next }
!h {
  h = 1; for (i = 1; i <= NF; i++) c[$i] = i
  if (!("split" in c) || !("source_document" in c)) { print "FAIL: splits need split and source_document columns"; exit 1 }
  next
}
{
  sp = $(c["split"]); d = $(c["source_document"])
  if (sp == "" || d == "") { printf "FAIL: %s line %d has a blank split or source document\n", FILENAME, NR; exit 1 }
  if ((d in seen) && seen[d] != sp) { printf "FAIL: source document on line %d is in two splits\n", NR; exit 1 }
  seen[d] = sp
}' "$f" || exit 1
echo "PASS: $f"
