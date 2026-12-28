#!/bin/bash
# Mono-Veneno (Regla primigenios) con Mega-Gengar. usage: vmrun.sh RUNID
S=${STARTER:-Gastly}; L=${LINE:-Gastly|Haunter|Gengar}
export ANYRELIC=1 NEWONLY=${NEWONLY-1} PCMODE=1 FILLMAP=${FILLMAP:-1} PRIM=1 TIPO=Veneno STARTER=$S MEGA="${MEGAR:-Mega Gengar}" DIA=${DIA:-$(date -u +%F)} TERA="${TERAG:-Teralito Veneno|Flecha Venenosa|Gema Veneno}" TYPE=poison NOORDER=1 LINE="$L" LEADRE="$L" FFRE="${FFRE:-^$}" PROTRE="^(Mega )?($L)"
[ -n "$STRICT" ] && export STRICTTERA=1
bash fullrun.sh $1
