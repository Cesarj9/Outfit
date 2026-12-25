#!/bin/bash
# Mono-Eléctrico (Regla primigenios) con Mega-Ampharos. usage: emrun.sh RUNID
S=${STARTER:-Bulbasaur}; L=${LINE:-Bulbasaur|Ivysaur|Venusaur}
export ANYRELIC=1 NEWONLY=${NEWONLY-1} PCMODE=1 FILLMAP=${FILLMAP:-1} PRIM=1 TIPO=Planta STARTER=$S MEGA="${MEGAR:-Mega Venusaur}" DIA=${DIA:-$(date -u +%F)} TERA="${TERAG:-Teralito Planta|Semilla Milagro|Gema Planta}" TYPE=grass NOORDER=1 LINE="$L" LEADRE="$L" FFRE="${FFRE:-^$}" PROTRE="^(Mega )?($L)"
[ -n "$STRICT" ] && export STRICTTERA=1
bash fullrun.sh $1
