#!/bin/bash
# Mono-Psíquico (Regla primigenios). usage: pqrun.sh RUNID
S=${STARTER:-Mewtwo}; L=${LINE:-Mewtwo}
export ANYRELIC=1 NEWONLY=${NEWONLY-} AUR10=${AUR10:-20} NOLOOP=${NOLOOP-1} PCMODE=1 FILLMAP=${FILLMAP:-1} PRIM=1 TIPO=Psiquico STARTER=$S MEGA="${MEGAR:-Mewtwo}" DIA=${DIA:-$(date -u +%F)} TERA="${TERAG:-Teralito Psíquico|Tabla Mental|Gema Psíquica}" TYPE=psychic NOORDER=1 LINE="$L" LEADRE="$L" FFRE="${FFRE:-^$}" PROTRE="^(Mega )?($L)"
[ -n "$STRICT" ] && export STRICTTERA=1
bash fullrun.sh $1
