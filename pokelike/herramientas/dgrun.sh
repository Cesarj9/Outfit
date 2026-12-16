#!/bin/bash
# Mono-Dragón (Regla primigenios). usage: dgrun.sh RUNID. STARTER env (Rayquaza|Latias)
S=${STARTER:-Rayquaza}; L=${LINE:-$S}
export PCMODE=1 FILLMAP=${FILLMAP:-4} PRIM=1 TIPO=Dragon STARTER=$S MEGA="$S" DIA=$(date -u +%F) TERA="${TERAG:-Teralito Dragón|Tabla Draco|Colmillo Dragón}" TYPE=dragon NOORDER=1 LEADRE="$L" FFRE='^$' PROTRE="^(Mega )?($L)"
[ -n "$STRICT" ] && export STRICTTERA=1
bash fullrun.sh $1
