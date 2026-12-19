#!/bin/bash
# Mono-Acero (Regla primigenios). usage: skrun.sh RUNID. STARTER (Carvanha), LINE (Beldum|Metang|Metagross)
S=${STARTER:-Beldum}; L=${LINE:-Beldum|Metang|Metagross}
export NEWONLY=${NEWONLY-1} PCMODE=1 FILLMAP=${FILLMAP:-2} PRIM=1 TIPO=Acero STARTER=$S MEGA="$S" DIA=$(date -u +%F) TERA="${TERAG:-Teralito Acero}" TYPE=steel NOORDER=1 LINE="$L" LEADRE="$L" FFRE='^$' PROTRE="^(Mega )?($L)"
[ -n "$STRICT" ] && export STRICTTERA=1
bash fullrun.sh $1
