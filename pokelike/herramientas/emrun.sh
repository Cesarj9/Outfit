#!/bin/bash
# Mono-Eléctrico (Regla primigenios) con Mega-Ampharos. usage: emrun.sh RUNID
S=${STARTER:-Mareep}; L=${LINE:-Mareep|Flaaffy|Ampharos}
export ANYRELIC=1 NEWONLY=${NEWONLY-1} PCMODE=1 FILLMAP=${FILLMAP:-4} PRIM=1 TIPO=Electrico STARTER=$S MEGA="${MEGAR:-Mega Ampharos}" DIA=${DIA:-$(date -u +%F)} TERA="${TERAG:-Teralito Eléctrico|Velocidad X}" TYPE=electric NOORDER=1 LINE="$L" LEADRE="$L" FFRE="${FFRE:-^$}" PROTRE="^(Mega )?($L)"
[ -n "$STRICT" ] && export STRICTTERA=1
bash fullrun.sh $1
