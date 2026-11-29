#!/bin/bash
# 20 attempts aurora-only, then aurora or new shiny
out=$(TEAMRE="${STARTRE}" timeout 600 node loop.js 20 2>&1|tail -2|cut -c1-300); echo "$out"
echo "$out"|grep -q HIT && { echo FOUND; exit 0; }
for r in $(seq 1 10); do
  out=$(ANYNEW=1 bash fnloop.sh 50); echo "$out"|tail -2
  echo "$out"|grep -q HIT && { echo FOUND; exit 0; }
done
