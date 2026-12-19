require('./lib')(async p=>{
  const clickTxt=async re=>p.evaluate(s=>{const r=new RegExp(s,'i');const e=[...document.querySelectorAll('button,a')].filter(x=>x.offsetParent&&r.test(x.innerText.trim())&&x.innerText.length<40);if(!e.length)return false;e[e.length-1].click();return true},re);
  await clickTxt('^(MENÚ PRINCIPAL|INICIO)$');await p.waitForTimeout(2500);
  await clickTxt('ACEPTAR DESAF');await p.waitForTimeout(2500);
  await p.evaluate(()=>document.querySelector('.chal-intro--launch:not(.chal-endless-launch)').click());await p.waitForTimeout(2500);
  const n=await p.evaluate(()=>document.querySelectorAll('.gym-pick').length);
  for(let i=0;i<n;i++){ const r=await p.evaluate(i=>{const b=document.querySelectorAll('.gym-pick')[i];b.click();return b.className},i); await p.waitForTimeout(600);
    console.log(i,r.replace('gym-pick',''),'|',await p.evaluate(()=>document.querySelector('.gym-name').innerText+' :: '+document.querySelector('.gym-banner').innerText.replace(/\s+/g,' ')+' :: '+document.querySelector('.gym-pills').innerText.replace(/\s+/g,' ')));}
});
