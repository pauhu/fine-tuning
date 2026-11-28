#!/usr/bin/env sh
# SPDX-License-Identifier: Apache-2.0
# Copyright 2026 Pauhu Ltd
# Fails a run record with a blank base model, configuration, seed, data hash, hardware, stop point or run date.
[ -d runs ] || { echo "FAIL: runs/ is missing"; exit 1; }
for f in runs/*.md; do
  [ -e "$f" ] || continue
  case "$f" in runs/TEMPLATE.md) continue ;; esac
  for k in "Base model version" Configuration Seed "Data hash" Hardware "Validation stop point" "Run date"; do
    grep -q "^$k:[[:space:]]*[^[:space:]]" "$f" || { echo "FAIL: $f has a blank $k"; exit 1; }
  done
done
echo "PASS: runs/"
