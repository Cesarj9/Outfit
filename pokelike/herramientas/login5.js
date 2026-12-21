require('./lib')(async p => {
  if(!(await p.locator('#auth-submit-btn').isVisible())){ await p.evaluate(()=>document.getElementById('btn-cloud-sync').click()); await p.waitForTimeout(1500); }
  await p.evaluate(()=>document.getElementById('auth-tab-login').click()); await p.waitForTimeout(800);
  await p.evaluate(([u,w])=>{const set=(el,v)=>{const s=Object.getOwnPropertyDescriptor(HTMLInputElement.prototype,'value').set;s.call(el,v);el.dispatchEvent(new Event('input',{bubbles:true}));el.dispatchEvent(new Event('change',{bubbles:true}));};
    for(const i of document.querySelectorAll('input')){ if(/^(Username|Usuario)/.test(i.placeholder)) set(i,u); if(/^(Password|Contraseña)$/.test(i.placeholder)) set(i,w); }},[process.env.PU,process.env.PP]);
  await p.evaluate(()=>document.getElementById('auth-submit-btn').click());
  await p.waitForTimeout(9000);
  const t = await p.evaluate(() => document.body.innerText);
  console.log(t.replace(/\s+/g,' ').match(/HALL OF FAME PC .{0,60}/)?.[0]);
  console.log(await p.evaluate(()=>{const e=document.querySelector('.auth-error,[class*=error]');return e&&e.offsetParent?e.innerText:''}));
});
