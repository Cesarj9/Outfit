#!/bin/bash
N=${1:-1}; T0=$(date +%s)
while [ ! -f STOP_M ] && [ $(( $(date +%s) - T0 )) -lt ${MAXSEC:-4500} ]; do
  ID=Agua-Kyogre-$N; echo "### $ID $(date -u +%H:%M)"
  bash wmrun.sh $ID | tee mrun_last.out
  grep -q "UNFINISHED" mrun_last.out && { echo "LOOPSTOP partida sin terminar ($ID)"; exit 8; }
  if [ ! -s first_$ID.txt ]; then if grep -q "NO HIT" run_$ID.log && [ "${NH:-0}" -lt 2 ]; then NH=$(( ${NH:-0}+1 )); echo "NO HIT -> reintento $NH"; continue; fi; echo "LOOPSTOP sin primer nodo (¿diario rotado?)"; exit 7; fi; NH=0
  if grep -q "^== $ID victoria" mrun_last.out; then
    bash pcaur.sh
    mc="Kyogre Primigenio"; m=$(MEGA="$mc" node megacount2.js 2>&1 | grep -oE "$mc [0-9]+/50"); echo "MEGASTATUS $m"
  fi
  N=$((N+1))
done
echo "LOOPSTOP por STOP_M"
