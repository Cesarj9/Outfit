#!/bin/bash
# Desafío de Gimnasios (medalla siguiente) con Beldum, priorizando capturas de tipo Acero. usage: gyrun.sh RUNID
S=${STARTER:-Beldum}; L=${LINE:-Beldum|Metang|Metagross}
export ANYRELIC=1 NEWONLY=${NEWONLY-1} PCMODE=1 FILLMAP=${FILLMAP:-1} PRIM=1 TIPO=${TIPO:-Acero} MODO="Desafío de Gimnasios (${MEDALLA:-Medalla Cascada})" STARTER=$S MEGA="$S" DIA=$(date -u +%F) TERA="${TERAG:-Teralito Acero}" TYPE=gym NOORDER=1 LINE="$L" LEADRE="$L" FFRE="${FFRE:-^(Beldum|Metang|Metagross|Magnemite|Magneton|Magnezone|Skarmory|Aron|Lairon|Aggron|Shieldon|Bastiodon|Bronzor|Bronzong|Klink|Klang|Klinklang|Honedge|Doublade|Aegislash|Ferroseed|Ferrothorn|Durant|Pawniard|Bisharp|Klefki|Mawile|Togedemaru|Steelix|Scizor|Forretress|Excadrill|Empoleon|Lucario|Probopass|Escavalier|Registeel|Jirachi|Dialga|Heatran|Cobalion|Genesect|Magearna|Celesteela|Kartana|Stakataka|Solgaleo)$}" PROTRE="^(Mega )?($L)"
bash fullrun.sh $1
