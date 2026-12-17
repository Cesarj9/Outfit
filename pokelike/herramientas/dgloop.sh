#!/bin/bash
N=${1:-1}; T0=$(date +%s)
while [ ! -f STOP_M ] && [ $(( $(date +%s) - T0 )) -lt ${MAXSEC:-4500} ]; do
  ID=Dragon-${STARTER:-Rayquaza}-$N; echo "### $ID $(date -u +%H:%M)"
  bash dgrun.sh $ID | tee mrun_last.out
  grep -q "UNFINISHED" mrun_last.out && { echo "LOOPSTOP partida sin terminar ($ID)"; exit 8; }
  if [ ! -s first_$ID.txt ]; then if grep -q "NO HIT" run_$ID.log && [ "${NH:-0}" -lt 2 ]; then NH=$(( ${NH:-0}+1 )); echo "NO HIT -> reintento $NH"; continue; fi; echo "LOOPSTOP sin primer nodo (¿diario rotado?)"; exit 7; fi; NH=0
  if grep -q "^== $ID victoria" mrun_last.out; then
    { grep " aurora " first_$ID.txt | cut -d' ' -f1; grep -oE "Aurora! [A-Za-z][-A-Za-z.']*" run_$ID.log | cut -d' ' -f2; grep -oE "picked [A-Za-z][-A-Za-z.']* poke-card card-aurora" run_$ID.log | cut -d' ' -f2; } | sort -u | while read nm; do [ -n "$nm" ] && python3 -c "import json,sys;k=json.load(open('known_pc_aurora.json'));n=sys.argv[1];print('AURORA PC NUEVO',n) if n not in k else None;k=sorted(set(k)|{n});json.dump(k,open('known_pc_aurora.json','w'))" "$nm"; done
    mc=Mega-${STARTER:-Rayquaza}; m=$(MEGA=$mc node megacount.js 2>&1 | grep -oE "$mc [^M]{0,20}"); echo "MEGASTATUS $m"
    if [ "${STARTER:-Rayquaza}" = Rayquaza ] && echo "$m" | grep -q Desbloqueado; then echo "MEGA RAYQUAZA DESBLOQUEADA -> Latias"; touch MEGA_RAYQUAZA_OK; export STARTER=Latias; N=0; fi
  fi
  N=$((N+1))
done
echo "LOOPSTOP por STOP_M"
