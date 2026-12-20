#!/bin/bash
# usage: fullrun.sh RUNID
ID=$1; LOG=run_$ID.log
if [ -z "$CONT" ]; then : > $LOG
bash newrun.sh > /tmp/claude-0/-home-user-Outfit/bac26459-8273-5c91-8ad8-2db81d3dfcf3/scratchpad/nr.out 2>&1
h=$(grep HIT nr.out | tail -1)
if [ -n "$h" ]; then echo "NEW AURORA HIT: $h" | cut -c1-250 | tee -a $LOG
  echo "$h" | grep -qE '"name":"(Bulbasaur|Ivysaur|Venusaur)"' && { echo "BULBA - STOP" | tee -a $LOG; exit 9; }
elif [ -n "$NEWONLY" ]; then
  while [ -z "$h" ]; do
    [ -f STOP_M ] && { echo "UNFINISHED caza (STOP_M)"; exit 8; }
    [ -n "$HDEADLINE" ] && [ $(date +%s) -gt $HDEADLINE ] && { echo "UNFINISHED caza (tiempo de sesión)"; exit 8; }
    h=$(TEAMRE="${STARTER:-Groudon} Nv5$" timeout 1200 node loop.js 100 2>&1 | grep -v agent-proxy | grep HIT | tail -1)
    if [ -z "$h" ]; then s=$(node scr.js 2>&1 | grep -v agent-proxy | head -c 40); echo "$s" | grep -q "catch-screen\|map-screen" || bash newrun.sh > nr.out 2>&1; h=$(grep HIT nr.out | tail -1); fi
  done
  echo "NEW AURORA HIT: $h" | cut -c1-250 | tee -a $LOG
elif [ -n "$AUR10" ]; then
  h=$(TEAMRE="${STARTER:-Groudon} Nv5$" timeout 900 node loop.js ${AUR10} 2>&1 | grep -v agent-proxy | grep HIT | tail -1)
  [ -z "$h" ] && h=$(TEAMRE="${STARTER:-Groudon} Nv5$" timeout 1500 node loop.js 200 any 2>&1 | grep -v agent-proxy | grep HIT | tail -1)
else
  h=$(TEAMRE="${STARTER:-Groudon} Nv5$" timeout 1500 node loop.js 200 any 2>&1 | grep -v agent-proxy | grep HIT | tail -1)
fi
i=$(echo "$h" | grep -oE '"i":[0-9]+' | head -1 | cut -d: -f2); nm=$(echo "$h" | grep -oE '"name":"[^"]+"' | head -1 | cut -d'"' -f4); cls=$(echo "$h" | grep -oE '"cls":"[^"]+"' | head -1 | cut -d'"' -f4); pc=$(echo "$h" | grep -oE '"pc":"[^"]*"' | head -1 | cut -d'"' -f4)
[ -z "$i" ] && { echo "NO HIT" | tee -a $LOG; exit 4; }
node pick.js $i 2>&1 | grep -v agent-proxy | tail -1 | tee -a $LOG
FIRST="$nm ${cls#card-} (primer nodo)$([ -z "$pc" ] && echo ' NUEVO')"
echo "$FIRST" > first_$ID.txt
fi
FIRST=$(cat first_$ID.txt)
bash autorun.sh 2>&1 | tee -a $LOG
res=$(grep -oE "RESULT [A-Z?]+" $LOG | tail -1 | cut -d' ' -f2)
place=$(grep -oE "[A-Za-zá-ú]+ \| Liga[^|]*" $LOG | tail -1 | sed 's/ | / — /'); lost=$(grep -oE "LOST at map [0-9]+: .*" $LOG | tail -1)
[ -n "$lost" ] && place="$lost"
caps=$(grep -oE "variocolor! [A-Za-z]+ Nv\. [0-9]+|Aurora! [A-Za-z]+ Nv\. [0-9]+|picked [A-Za-z]+ poke-card card-(shiny|aurora)" $LOG | sed 's/variocolor! /shiny /;s/Aurora! /aurora /;s/picked //;s/ poke-card card-/ /' | tr '\n' ';')
lvl=$(grep -oE "Nivel máximo|[0-9]+ Nivel máximo" $LOG | grep -oE "[0-9]+" | tail -1)
rel=$(grep -oE "RELIQUIAS .*" $LOG | tail -1 | cut -c11-120)
verd=$(grep -oE "Verdugo .{0,45}" $LOG | tail -1)
rival=$(grep -oE "^RIVAL .*" $LOG | tail -1 | cut -c1-200)
{ [ -z "$res" ] || [ "$res" = "?" ] || grep -q "^STOPPED" $LOG; } && { echo "UNFINISHED - not recorded"; exit 5; }
[ "$res" = "DERROTA" ] && node cont.js >/dev/null 2>&1
R=$([ "$res" = VICTORIA ] && echo victoria || echo derrota)
python3 rec.py "$ID" "${place:-?}" "$R" "$FIRST; $caps" "ver reliquias/resumen" "$rel" "${lvl:-?}" "$([ $R = derrota ] && echo "$rival")" "Modo automático. $verd" >/dev/null 2>&1
echo "== $ID $R :: $place :: $FIRST :: $verd"
