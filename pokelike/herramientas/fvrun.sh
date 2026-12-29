#!/bin/bash
# Mono-Volador (Regla primigenios) con Rayquaza. usage: fvrun.sh RUNID
S=${STARTER:-Rayquaza}; L=${LINE:-Rayquaza}
export ANYRELIC=1 NEWONLY=${NEWONLY-1} PCMODE=1 FILLMAP=${FILLMAP:-1} PRIM=1 TIPO=Volador STARTER=$S MEGA="${MEGAR:-Mega Rayquaza}" DIA=${DIA:-$(date -u +%F)} TERA="${TERAG:-Teralito Volador|Tabla Cielo|Gema Voladora}" TYPE=flying NOORDER=1 LINE="$L" LEADRE="$L" FFRE="${FFRE:-^$}" PROTRE="^(Mega )?($L)"
[ -n "$STRICT" ] && export STRICTTERA=1
bash fullrun.sh $1
