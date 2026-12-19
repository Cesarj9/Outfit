#!/bin/bash
# Mono-Hada (Regla primigenios). usage: hdrun.sh RUNID. STARTER, LINE (Diancie)
S=${STARTER:-Diancie}; L=${LINE:-Diancie}
export ANYRELIC=1 NEWONLY=${NEWONLY-1} PCMODE=1 FILLMAP=${FILLMAP:-4} PRIM=1 TIPO=Hada STARTER=$S MEGA="$S" DIA=${DIA:-$(date -u +%F)} TERA="${TERAG:-Efigie Antigua|Corona Antigua|Gema Hada|Hadastal Z}" TYPE=fairy NOORDER=1 LINE="$L" LEADRE="$L" FFRE="${FFRE:-^(Cleffa|Clefairy|Clefable|Azurill|Marill|Azumarill|Togepi|Togetic|Togekiss|Snubbull|Granbull|Ralts|Kirlia|Gardevoir|Mawile|Mime Jr\.|Mr\. Mime|Flabébé|Floette|Florges|Spritzee|Aromatisse|Swirlix|Slurpuff|Sylveon|Dedenne|Carbink|Cottonee|Whimsicott|Mimikyu|Comfey|Cutiefly|Ribombee|Morelull|Shiinotic|Klefki|Jigglypuff|Wigglytuff|Igglybuff)$}" PROTRE="^(Mega )?($L)"
[ -n "$STRICT" ] && export STRICTTERA=1
bash fullrun.sh $1
