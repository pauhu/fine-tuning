#!/usr/bin/env sh
# SPDX-License-Identifier: Apache-2.0
# Copyright 2026 Pauhu Ltd
# Fails a recall screen with no limit or length, a limit dated after the run, or a planted passage that was missed.
[ -d screen ] || { echo "FAIL: screen/ is missing"; exit 1; }
for f in screen/*.md; do
  [ -e "$f" ] || continue
  case "$f" in screen/TEMPLATE.md) continue ;; esac
  for k in "Limit words" "Length words"; do
    n=$(sed -n "s/^$k (whole number):[[:space:]]*//p" "$f" | sed -n 1p)
    case "$n" in ''|*[!0-9]*) echo "FAIL: $f has no whole-number $k"; exit 1 ;; esac
  done
  ld=$(sed -n 's/^Limit dated:[[:space:]]*//p' "$f" | sed -n 1p)
  rd=$(sed -n 's/^Run date:[[:space:]]*//p' "$f" | sed -n 1p)
  awk -v a="$ld" -v b="$rd" 'BEGIN { exit !(a != "" && a <= b) }' || { echo "FAIL: $f has a limit not dated before the run"; exit 1; }
  grep -q "^Planted passage result (detected or missed):[[:space:]]*detected" "$f" || { echo "FAIL: $f did not detect the planted passage"; exit 1; }
done
echo "PASS: screen/"
