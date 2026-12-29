#!/bin/bash
# Mono-Tierra (Regla primigenios) con Groudon. usage: tmrun.sh RUNID
S=${STARTER:-Groudon}; L=${LINE:-Groudon}
export ANYRELIC=1 NEWONLY=${NEWONLY-1} PCMODE=1 FILLMAP=${FILLMAP:-1} PRIM=1 TIPO=Tierra STARTER=$S MEGA="${MEGAR:-Groudon Primigenio}" DIA=${DIA:-$(date -u +%F)} TERA="${TERAG:-Teralito Tierra|Arena Fina|Gema Tierra}" TYPE=ground NOORDER=1 LINE="$L" LEADRE="$L" FFRE="${FFRE:-^$}" PROTRE="^(Mega )?($L)"
[ -n "$STRICT" ] && export STRICTTERA=1
bash fullrun.sh $1
