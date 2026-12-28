// node relic.js "New relic" ["Relic to replace"]
require('./lib')(async p => {
  await p.locator('*:visible',{hasText:new RegExp('^'+process.argv[2]+'$')}).last().click(); await p.waitForTimeout(2000);
  const old=process.argv[3]; const PRI=process.env.PRI||'';
  if (old) console.log(await p.evaluate(([old,PRI,NEW])=>{ const els=[...document.querySelectorAll('*')].filter(x=>x.offsetParent && x.children.length===0 && /^(REPLACE|REEMPLAZAR|SUSTITUIR|CAMBIAR)$/i.test(x.innerText.trim())); if(!els.length) return 'no replace needed';
    let best=null; for(const x of els){ let c=x.parentElement; for(let i=0;i<5&&c;i++){ if(c.innerText.includes(old)) break; c=c.parentElement; } if(c && c.innerText.includes(old) && (c.innerText.match(/(REPLACE|REEMPLAZAR|SUSTITUIR|CAMBIAR)/g)||[]).length===1) { best=x; break; } }
    if(!best){ const pri=(PRI||'').split('|'); const prot=/Cazador Shiny|Poder Shiny|Guardia Shiny|Destello Inicial/; let cand=[]; for(const x of els){ let c=x.parentElement; for(let i=0;i<4&&c&&(c.innerText.match(/(REPLACE|REEMPLAZAR|SUSTITUIR|CAMBIAR)/g)||[]).length===1;i++){ if(c.parentElement&&(c.parentElement.innerText.match(/(REPLACE|REEMPLAZAR|SUSTITUIR|CAMBIAR)/g)||[]).length===1) c=c.parentElement; else break; } const t=c?c.innerText:''; if(prot.test(t)) continue; let r=pri.findIndex(n=>n&&t.includes(n)); if(r<0) r=999; cand.push({x,r,t:t.split('\n').filter(Boolean).slice(0,2).join(' ')}); } cand.sort((a,b)=>b.r-a.r); if(!cand.length) return 'none'; const nr=pri.indexOf(NEW); if(nr>=0 && cand[0].r<=nr) return 'none'; cand[0].x.click(); return 'replaced (fallback) '+cand[0].t; }
    best.click(); return 'replaced'; }, [old,PRI,process.argv[2]]));
  await p.waitForTimeout(2500);
  console.log(await p.evaluate(()=>[...document.querySelectorAll('#passive-badges img[title]')].map(i=>i.title).join(', ')));
});
