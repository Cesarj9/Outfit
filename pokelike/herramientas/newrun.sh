#!/bin/bash
node -e "require('./lib')(async p=>{await p.keyboard.press('Escape');await p.evaluate(()=>{const b=[...document.querySelectorAll('button')].find(x=>x.offsetParent&&/^(INICIO|MENÚ PRINCIPAL)$/.test(x.innerText.trim()));b&&b.click()});await new Promise(r=>setTimeout(r,1500))})" >/dev/null 2>&1
for t in $(seq 1 40); do
  o=$(TYPE=${TYPE:-ground} timeout 200 node startrun.js ${STARTER:-Groudon} 2>&1 | grep -v agent-proxy | tail -1)
  echo "$o" | cut -c1-500
  [ -z "$STRICTTERA" ] && break
  echo "$o" | grep -q "$TERA" && { echo "TERA OK intento $t"; break; }
  echo "NOTERA intento $t: $(echo "$o" | cut -c1-250)"
done
node -e "require('./lib')(async p=>{await p.evaluate((L)=>{const ns=[...document.querySelectorAll('.item-name')].filter(e=>e.offsetParent);let n=null;for(const t of L){n=ns.find(e=>e.innerText.includes(t));if(n)break}n=n||ns[0];(n.closest('.item-card')||n.parentElement).click()},(process.env.TERA||'Teralito Tierra').split('|'));await new Promise(r=>setTimeout(r,1500));await p.evaluate(()=>{const m=document.querySelector('#mega-stones-modal');if(m){const b=[...m.querySelectorAll('button')].pop();b&&b.click()}});})" >/dev/null 2>&1
node scr.js 2>&1 | grep -v agent-proxy | head -c 80; echo
[ -z "$NOLOOP" ] && TEAMRE="${STARTER:-Groudon} Nv5$" timeout 1500 node loop.js 20 2>&1 | grep -v agent-proxy | grep -E "HIT|STATE" | tail -1 | cut -c1-200
