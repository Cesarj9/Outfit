#!/bin/bash
# Mono-Normal (Regla primigenios). usage: hdrun.sh RUNID. STARTER, LINE (Kangaskhan)
S=${STARTER:-Kangaskhan}; L=${LINE:-Kangaskhan}
export ANYRELIC=1 NEWONLY=${NEWONLY-1} PCMODE=1 FILLMAP=${FILLMAP:-4} PRIM=1 TIPO=Normal STARTER=$S MEGA="$S" DIA=${DIA:-$(date -u +%F)} TERA="${TERAG:-Poké Muñeco}" TYPE=normal NOORDER=1 LINE="$L" LEADRE="$L" FFRE="${FFRE:-^$}" PROTRE="^(Mega )?($L)"
[ -n "$STRICT" ] && export STRICTTERA=1
bash fullrun.sh $1
