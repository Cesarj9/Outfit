#!/bin/bash
# arranca navegador + (continuar partida) + bucle, todo dentro del mismo proceso (<2h)
cd "$(dirname "$0")"
node server.js 2>&1 | grep -v agent-proxy > srv.log &
for i in $(seq 1 40); do grep -q ready srv.log && break; sleep 2; done
node reload.js >/dev/null 2>&1
node -e "require('./lib')(async p=>{await p.evaluate(()=>{const b=document.querySelector('#uwr-overlay .uwr-back');if(b&&b.offsetParent)b.click()})})" >/dev/null 2>&1
rm -f STOP_M
if [ -n "$CONTID" ]; then node resume.js >/dev/null 2>&1; START_MAP=${START_MAP:-1} CONT=1 CONT=1 bash dgrun.sh $CONTID; fi
unset START_MAP CONT
export HDEADLINE=$(( $(date +%s) + ${HUNTSEC:-4500} )); MAXSEC=${MAXSEC:-4500} bash dgloop.sh $NEXT
pkill -f "node server.js"
