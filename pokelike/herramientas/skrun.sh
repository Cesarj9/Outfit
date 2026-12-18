#!/bin/bash
# Mono-Siniestro (Regla primigenios). usage: skrun.sh RUNID. STARTER (Carvanha), LINE (Carvanha|Sharpedo)
S=${STARTER:-Carvanha}; L=${LINE:-Carvanha|Sharpedo}
export NEWONLY=1 PCMODE=1 FILLMAP=${FILLMAP:-2} PRIM=1 TIPO=Siniestro STARTER=$S MEGA="$S" DIA=$(date -u +%F) TERA="${TERAG:-Teralito Siniestro}" TYPE=dark NOORDER=1 LINE="$L" LEADRE="$L" FFRE='^$' PROTRE="^(Mega )?($L)"
[ -n "$STRICT" ] && export STRICTTERA=1
bash fullrun.sh $1
