// clicks REANUDAR DESAFÍO on the title screen
require('./lib')(async p => {
  await p.evaluate(() => { const b = [...document.querySelectorAll('button,a')].find(x => x.offsetParent && /REANUDAR DESAF|RESUME CHALLENGE/i.test(x.innerText)); b && b.click(); });
  await p.waitForTimeout(4000);
});
