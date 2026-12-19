require('./lib')(async p => {
  const clickTxt = async re => p.evaluate(s=>{ const r=new RegExp(s,'i'); const e=[...document.querySelectorAll('button,a')].filter(x=>x.offsetParent && r.test(x.innerText.trim()) && x.innerText.length<40); if(!e.length) return false; e[e.length-1].click(); return true; }, re);
  await clickTxt('^(MENÚ PRINCIPAL|MAIN MENU|INICIO|HOME)$'); await p.waitForTimeout(2500);
  await clickTxt('ACEPTAR DESAF|TAKE CHALLENGE'); await p.waitForTimeout(2500);
  console.log(await p.evaluate(()=>[...document.querySelectorAll('[class*=chal-cta-short]')].map(x=>x.className+' :: '+x.innerText.replace(/\s+/g,' ')).join('\n')));
  console.log((await p.evaluate(()=>document.body.innerText)).replace(/\s+/g,' ').slice(0,1200));
});
