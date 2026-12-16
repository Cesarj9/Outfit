#!/bin/bash
# play route nodes; handles items(skip), trades(reject), tutor(Groudon first), captures(shiny only), shiny screens(take)
RES=${RES:-0}
for n in "$@"; do
  o=$(node go.js $n 2>&1 | grep -v agent-proxy)
  echo "$o" | grep -E "^TEAM" | tail -1 | cut -c1-170
  echo "$o" | grep -q "Tutor de Movimientos" && { echo "  tutor: $(node tutorauto.js 2>/dev/null | tail -1 | cut -c1-80)"; }
  for k in 1 2 3; do
  s=$(node scr.js 2>&1 | grep -v agent-proxy | head -c 400)
  case "$s" in
    map-screen*) node hastutor.js 2>/dev/null | grep -q T && { echo "  tutor: $(node tutorauto.js 2>/dev/null | tail -1 | cut -c1-80)"; continue; }; break;;
    *"Objeto Encontrado"*) if [ -n "$PRIM" ]; then echo "  ITEM: $(echo "$s"|cut -c60-300)"
         if echo "$s" | grep -q "Caramelo Raro"; then node itempick.js "Caramelo Raro" X >/dev/null 2>&1; node -e "require('./lib')(async p=>{const i=p.locator('#item-bar img[title=\"Rare Candy\"], #item-bar img[title=\"Caramelo Raro\"]').first();if(await i.count()){await i.click();await p.waitForTimeout(1500)}})" >/dev/null 2>&1; echo "  CANDY -> ${STARTER}: $(node userow.js "${LINE:-$STARTER}" 2>/dev/null | head -1)"; node skip.js >/dev/null 2>&1
         elif [ -z "$NOMT" ] && echo "$s" | grep -qE "(^| )MT [A-Z].{0,40}OBJETO USABLE"; then node itempick.js "MT" X >/dev/null 2>&1; node -e "require('./lib')(async p=>{const i=p.locator('#item-bar img').filter({hasNot:p.locator('xx')});const n=await i.count();for(let k=n-1;k>=0;k--){const t=await i.nth(k).getAttribute('title')||'';if(/^(TM|MT)/.test(t)){await i.nth(k).click();await p.waitForTimeout(1500);break}}})" >/dev/null 2>&1; echo "  MT -> ${STARTER}: $(node userow.js ${STARTER} 2>/dev/null | head -1)"; node skip.js >/dev/null 2>&1
         elif echo "$s" | grep -q "Huevo Suerte"; then fs=$(node freeslot.js 2>/dev/null); if [ -n "$fs" ]; then echo "  take Huevo Suerte -> $fs: $(node itempick.js "Huevo Suerte" "$fs" 2>/dev/null | tail -1 | cut -c1-120)"; else node skip.js >/dev/null 2>&1; echo "  skip item (sin hueco)"; fi
         else it=$(echo "$s" | grep -oE "Campana Concha|Cascabel Concha|Restos|Vidasfera|Gafas Elección|Gafas Elegidas|Gafas Especiales|Cuchara Torcida|Incienso Raro|Cinta Experto|Lente Zoom|Periscopio|Pañuelo Elegido|Seguro Debilidad|Baya Zidra" | head -1); hv=$(node -e "require('./lib')(async p=>{console.log(await p.evaluate(()=>{const e=[...document.querySelectorAll('.team-slot')].find(x=>x.offsetParent&&/${STARTER}/.test(x.innerText));return e?[...e.querySelectorAll('img')].map(i=>i.title).filter(Boolean).join(','):''}))})" 2>/dev/null); echo "  held: $hv"
           if [ "$TIPO" = Fantasma ] && [ "${MAP:-9}" -lt 5 ]; then it=""; fi; [ -n "$LINE" ] && it=""; if [ -z "$NOITEM" ] && [ -n "$it" ] && [ -z "$hv" ]; then echo "  take $it -> ${STARTER}: $(node itempick.js "$it" ${STARTER} 2>/dev/null | tail -1 | cut -c1-150)"; else node skip.js >/dev/null 2>&1; echo "  skip item"; fi; fi
       else node skip.js >/dev/null 2>&1; echo "  skip item"; fi;;
    *"Tutor de Movimientos"*) node tutorauto.js 2>/dev/null | tail -1; echo "  tutor";;
    shiny-screen*) echo "  SHINY/AURORA: $(echo "$s"|cut -c1-120)"; node -e "require('./lib')(async p=>{await p.evaluate(()=>document.getElementById('btn-take-shiny').click());await new Promise(r=>setTimeout(r,2000))})" >/dev/null 2>&1;;
    catch-screen*) r=$(node -e "require('./lib')(async p=>{const r=await p.evaluate(()=>[...document.querySelectorAll('.poke-choice-wrap')].filter(w=>w.offsetParent).map((w,i)=>{const c=w.querySelector('.poke-card');return i+':'+c.querySelector('.poke-name').innerText+':'+c.className}));console.log(r.join('|'))})" 2>/dev/null)
       echo "  catch: $r"; i=$(echo "$r" | tr '|' '\n' | grep -E "card-(shiny|aurora)" | head -1 | cut -d: -f1)
       if [ -z "$i" ] && [ "$TIPO" = Volador ]; then tm=$(node -e "require('./lib')(async p=>{console.log((await p.evaluate(()=>[...document.querySelectorAll('.team-slot-name')].map(e=>e.innerText).join(','))))})" 2>/dev/null); echo "$tm" | grep -qE "Altaria|Noibat|Noivern|Dragonite|Salamence|Flygon" || i=$(echo "$r" | tr '|' '\n' | grep -E ":(Altaria|Noivern|Noibat|Dragonite|Salamence|Flygon):" | head -1 | cut -d: -f1); [ -n "$i" ] && echo "  DRAGON pick $i"; fi
       if [ -n "$PRIM" ]; then pc=$(node psicatch.js 2>/dev/null); echo "  $(echo "$pc" | head -1)"; i=$(echo "$pc" | grep -oE "^PICK [0-9]" | cut -d' ' -f2); [ -n "$i" ] && echo "  PSI pick $i"; fi
       if [ -n "$i" ]; then node pick.js $i 2>/dev/null | tail -1; else node skiph.js >/dev/null 2>&1; fi;;
    swap-screen*) if [ -n "$PRIM" ]; then echo "  SWAP psi: $(node swappsi.js 2>/dev/null | tail -1)"; continue; fi
      echo "  SWAP: $(echo "$s"|grep -oE '[A-Z][a-z]+ Nv\. [0-9]+'|tail -1)"; if [ "$RES" = 1 ]; then node -e "require('./lib')(async p=>{await p.evaluate(()=>{const c=[...document.querySelectorAll('.screen.active .poke-card')].pop();c&&c.click()});await new Promise(r=>setTimeout(r,2000))})" >/dev/null 2>&1; else node -e "require('./lib')(async p=>{await p.evaluate(()=>[...document.querySelectorAll('.screen.active button')].find(b=>/MANTENER/.test(b.innerText)).click());await new Promise(r=>setTimeout(r,1500))})" >/dev/null 2>&1; fi;;
    *"Intercambio"*|*"intercambio"*) node rej2.js >/dev/null 2>&1; echo "  reject trade";;
    battle-screen*) echo "$s" | grep -q CONTINUAR && { echo "STOP $n :: $s"; exit 3; }; node -e "require('./lib')(async p=>{await p.keyboard.press('Space');await p.waitForTimeout(3000)})" >/dev/null 2>&1; echo "  battle stuck -> Space";;
    *) echo "STOP $n :: $s"; exit 3;;
  esac
  done
done
