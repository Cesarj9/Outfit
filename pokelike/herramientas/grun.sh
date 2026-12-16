#!/bin/bash
# Mono-Fantasma (Regla primigenios). usage: grun.sh RUNID. STARTER env (default Sableye)
S=${STARTER:-Sableye}; L=${LINE:-$S}
export PCMODE=1 FILLMAP=2 PRIM=1 TIPO=Fantasma STARTER=$S MEGA="$S" DIA=$(date -u +%F) TERA="Teralito Siniestro" STRICTTERA=1 TYPE=ghost NOORDER=1 LEADRE="$L" FFRE='^$' PROTRE="^(Mega )?($L)"
[ -n "$TERAG" ] && export TERA="$TERAG"
bash fullrun.sh $1
