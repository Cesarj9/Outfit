// prints active screen id :: text  (+ visible buttons)
require('./lib')(async p => {
  const r = await p.evaluate(() => {
    const s=[...document.querySelectorAll('.screen')].find(e=>e.classList.contains('active'))||{id:'none',innerText:''};
    const modal=[...document.querySelectorAll('[class*=modal]')].filter(e=>e.offsetParent&&e.innerText.trim()).map(e=>e.innerText).slice(0,1).join('');
    const btn=[...(s.querySelectorAll?s.querySelectorAll('button'):[])].filter(b=>b.offsetParent).map(b=>b.innerText.trim().replace(/\s+/g,' ')).filter(Boolean);
    return s.id+' :: '+s.innerText.replace(/\s+/g,' ').slice(0,900)+' ## BTN '+btn.join(' | ')+(modal?' ## MODAL '+modal.replace(/\s+/g,' ').slice(0,300):'');
  });
  console.log(r);
});
