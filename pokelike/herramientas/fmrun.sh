#!/bin/bash
# Mono-Fuego (Regla primigenios). usage: fmrun.sh RUNID. STARTER, LINE (Charizard)
S=${STARTER:-Charmander}; L=${LINE:-Charmander|Charmeleon|Charizard}
export ANYRELIC=1 NEWONLY=${NEWONLY-1} PCMODE=1 FILLMAP=${FILLMAP:-4} PRIM=1 TIPO=Fuego STARTER=$S MEGA="Mega Charizard Y" DIA=${DIA:-$(date -u +%F)} TERA="${TERAG:-Caramelo Exp.|Repartir Exp|Huevo Suerte|Teralito Fuego|Carbón}" TYPE=fire NOORDER=1 LINE="$L" LEADRE="$L" FFRE="${FFRE:-^$}" PROTRE="^(Mega )?($L)"
[ -n "$STRICT" ] && export STRICTTERA=1
bash fullrun.sh $1
