#!/bin/bash
# Mono-Fantasma (Regla primigenios). usage: grun.sh RUNID. STARTER env (default Sableye)
S=${STARTER:-Sableye}
export PCMODE=1 FILLMAP=2 PRIM=1 TIPO=Fantasma STARTER=$S MEGA="$S" DIA=$(date -u +%F) TERA="Caramelo Exp.|Repartir Exp|Huevo Suerte|Hechizo|Tabla Terror" TYPE=ghost NOORDER=1 LEADRE="$S" FFRE='^$' PROTRE="^(Mega )?$S"
bash fullrun.sh $1
