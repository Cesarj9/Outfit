#!/bin/bash
# Mono-Agua (Regla primigenios) con Kyogre. usage: wmrun.sh RUNID
S=${STARTER:-Kyogre}; L=${LINE:-Kyogre}
export ANYRELIC=1 NEWONLY=${NEWONLY-1} PCMODE=1 FILLMAP=${FILLMAP:-4} PRIM=1 TIPO=Agua STARTER=$S MEGA="Kyogre Primigenio" DIA=${DIA:-$(date -u +%F)} TERA="${TERAG:-Gema Agua|Agua Fresca}" TYPE=water NOORDER=1 LINE="$L" LEADRE="$L" FFRE="${FFRE:-^$}" PROTRE="^(Mega )?($L)"
[ -n "$STRICT" ] && export STRICTTERA=1
bash fullrun.sh $1
