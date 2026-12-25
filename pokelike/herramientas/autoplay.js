// autoplay.js — juega la partida actual hasta victoria/derrota (o STOP_M / deadline).
// env: STARTER, LEADRE, FFRE (regex de especies para rellenar), FILLMAP (mapa desde el que rellenar con normales),
//      TIPO, MAXSTEPS, DEBUG
const fs = require('fs');
const isNewAurora = require('./isna.js');
const { execSync } = require('child_process');
const STARTER = process.env.STARTER || 'Kangaskhan';
const LEADRE = new RegExp(process.env.LEADRE || STARTER);
const FF = new RegExp(process.env.FFRE || '^$');
const FILLMAP = +(process.env.FILLMAP || 4);
const log = (...a) => console.log(...a);
const sleep = ms => new Promise(r => setTimeout(r, ms));

require('./lib')(async p => {
  const ev = (f, a) => p.evaluate(f, a);
  const screen = () => ev(() => { const s = [...document.querySelectorAll('.screen')].find(e => e.classList.contains('active')); return s ? s.id : 'none'; });
  const text = () => ev(() => { const s = [...document.querySelectorAll('.screen')].find(e => e.classList.contains('active')); return s ? s.innerText.replace(/\s+/g, ' ') : ''; });
  const clickBtn = re => ev(s => { const r = new RegExp(s, 'i'); const b = [...document.querySelectorAll('.screen.active button, [class*=modal] button')].filter(x => x.offsetParent && r.test(x.innerText.trim())); if (!b.length) return false; b[b.length - 1].click(); return b[b.length - 1].innerText.trim(); }, re);
  const team = () => ev(() => [...document.querySelectorAll('.team-slot')].filter(e => e.offsetParent).map(e => ({ name: (e.querySelector('.team-slot-name') || e).innerText.split('\n')[0].trim(), txt: e.innerText.replace(/\s+/g, ' '), hp: e.querySelector('.hp-bar-fill')?.style.width || '' })));
  const mapNo = async () => { const t = await ev(() => document.body.innerText); const m = t.match(/MAPA (\d)|Mapa (\d)|MAP (\d)/); return m ? +(m[1] || m[2] || m[3]) : (global.MAP || 1); };
  global.MAP = +(process.env.START_MAP || 1);
  let lastScr = '', same = 0;
  for (let step = 0; step < +(process.env.MAXSTEPS || 3000); step++) {
    if (fs.existsSync('STOP_M') && process.env.HARDSTOP) { log('STOPPED'); break; }
    const s = await screen();
    if (s === lastScr) same++; else { same = 0; lastScr = s; }
    if (process.env.DEBUG) log('SCR', s);
    const ov = await ev(() => { const m = document.getElementById('item-equip-modal'); const e = document.getElementById('evo-overlay'); const v = document.getElementById('eevee-choice-overlay');
      const vis = x => x && getComputedStyle(x).display !== 'none' && x.innerText.trim();
      if (vis(m)) return { k: 'equip', t: m.innerText.replace(/\s+/g, ' ').slice(0, 300) };
      if (vis(e)) return { k: 'evo', t: e.innerText.replace(/\s+/g, ' ').slice(0, 300) };
      if (vis(v)) return { k: 'eevee', t: v.innerText.replace(/\s+/g, ' ').slice(0, 300) };
      return null; });
    if (ov) { await doOverlay(ov); continue; }
    if (s === 'map-screen') {
      const route = execSync('python3 plan.py', { encoding: 'utf8', env: { ...process.env, MAP: String(global.MAP) } }).trim().split(/\s+/).filter(Boolean);
      const clk = await ev(() => [...document.querySelectorAll('g.map-node--clickable')].map(g => g.dataset.nodeId));
      let n = route.find(x => clk.includes(x)) || clk[0];
      if (!n) { await sleep(1500); if (same > 20) { log('STUCK map'); break; } continue; }
      const spr = await ev(id => (document.querySelector(`g.map-node[data-node-id="${id}"] image.map-node-sprite`)?.getAttribute('href') || '').replace(/^.*\//, '').replace('.png', ''), n);
      const box = await ev(id => { const b = document.querySelector(`g.map-node[data-node-id="${id}"]`).getBoundingClientRect(); return [b.x + b.width / 2, b.y + b.height / 2]; }, n);
      log(`  node ${n} ${spr}`);
      if (n === 'n8_0') global.BOSS = true;
      await p.mouse.click(box[0], box[1]); await sleep(1800);
      continue;
    }
    if (s === 'battle-screen') {
      const b = await clickBtn('^(CONTINUAR|CONTINUE|SIGUIENTE)');
      if (!b) { await sleep(1500); if (same > 400) { log('STUCK battle'); break; } }
      else await sleep(1200);
      continue;
    }
    if (s === 'catch-screen') { await doCatch(); continue; }
    if (s === 'swap-screen') { await doSwap(); continue; }
    if (s === 'shiny-screen') { const t = await text(); log('  SHINY/AURORA:', t.slice(0, 120)); await ev(() => document.getElementById('btn-take-shiny')?.click()); await sleep(2000); continue; }
    if (s === 'trade-screen') { log('  reject trade'); const ok = await clickBtn('RECHAZ|NO,|DECLIN|SALTAR|SKIP'); if (!ok) await dump(s); await sleep(1500); continue; }
    if (s === 'item-screen' || s === 'passive-screen') { await doItem(); continue; }
    if (s === 'gameover-screen') { const t = await text(); const lp = global.LASTPREP || ''; const lg = lp.match(/(\S+) (Liga de [^:]+: [^)]+\))/);
      if (lg && global.MAP >= 10) log(`${lg[1]} | ${lg[2]}`); else log(`LOST at map ${global.MAP}: ${(lp.match(/^(.*?) Desafío/) || ['', ''])[1]}`); log('RESULT DERROTA'); await summary(t); break; }
    if (s === 'win-screen' || s === 'endless-stage-complete') { const lp = global.LASTPREP || ''; const lg = lp.match(/(\S+) (Liga de [^:]+: [^)]+\))/); if (lg) log(`${lg[1]} | ${lg[2]}`); const t = await text(); log('RESULT VICTORIA'); await summary(t); break; }
    // otros: volcar y probar botón de continuar
    await dump(s);
    const b = await clickBtn('^(CONTINUAR|CONTINUE|SIGUIENTE|ACEPTAR|OK|¡VAMOS|EMPEZAR|¡?LUCHAR|COMBATIR|¡VAMOS)');
    if (!b) { await sleep(2000); if (same > 15) { log('STUCK', s); break; } }
    else { log('  btn', b); await sleep(1500); }
  }

  async function doOverlay(ov) {
    if (ov.k === 'equip') {
      const r = await ev(re => { const m = document.getElementById('item-equip-modal'); const rows = [...m.querySelectorAll('.equip-pokemon-row')].filter(x => x.offsetParent);
        const row = rows.find(x => new RegExp(re).test(x.innerText) && !/dominado|mastered/i.test(x.innerText));
        const tutor = /Tutor/.test(m.innerText);
        if (row) { const b = row.querySelector('button') || row; if (tutor || !/•.*\(|lleva|holding/i.test('')) { b.click(); return (tutor ? 'tutor ' : 'equip ') + row.innerText.replace(/\s+/g, ' ').slice(0, 80); } }
        const sk = [...m.querySelectorAll('button')].find(b => /SALTAR|SKIP/i.test(b.innerText)); sk && sk.click(); return 'skip'; }, LEADRE.source);
      log('  OVERLAY ' + ov.t.slice(0, 60) + ' -> ' + r); await sleep(1800); return;
    }
    if (ov.k === 'evo' || ov.k === 'eevee') {
      log('  EVO ' + ov.t.slice(0, 120));
      await ev(() => { const o = [...document.querySelectorAll('#evo-overlay button, #eevee-choice-overlay button, #eevee-choice-overlay .poke-card, #eevee-choice-overlay [role=button]')].filter(b => b.offsetParent); o.length && o[0].click(); });
      await sleep(2500); return;
    }
  }
  async function dump(s) { const t = await text(); if (s === 'elite-prep-screen') { global.LASTPREP = t; const r = t.match(/RIVAL .*?(?=¡LUCHAR|$)/); if (r) log(r[0].slice(0, 250)); } const btn = await ev(() => [...document.querySelectorAll('.screen.active button')].filter(b => b.offsetParent).map(b => b.innerText.trim().replace(/\s+/g, ' ')).join(' | ')); log(`  SCREEN ${s} :: ${t.slice(0, 500)} ## BTN ${btn}`); }
  async function summary(t) { log(t.slice(0, 1500)); }

  async function readCards() { return require('./catch.js')(p); }
  async function doCatch() {
    let cards = await readCards();
    const tm = await team();
    const pick = async (i, why) => { log(`  catch pick ${cards[i].name} ${cards[i].cls} (${why})`); await ev(i => { const cs = [...document.querySelectorAll('.poke-choice-wrap')].filter(w => w.offsetParent).map(w => w.querySelector('.poke-card')); cs[i].click(); }, i); await sleep(2200); };
    const good = c => /aurora|shiny/i.test(c.cls + c.tags);
    let hit = cards.findIndex(isNewAurora);
    if (hit < 0) hit = cards.findIndex(c => /aurora/i.test(c.cls + c.tags));
    if (hit < 0) hit = cards.findIndex(good);
    if (hit < 0) {
      for (let i = 0; i < cards.length; i++) {
        if (cards[i].reroll !== 'avail') continue;
        await p.locator('.poke-choice-wrap').nth(i).getByRole('button', { name: /reroll|volver a tirar/i }).click({ timeout: 5000 }).catch(() => {});
        await sleep(1400); cards = await readCards();
        if (good(cards[i])) break;
      }
      hit = cards.findIndex(isNewAurora);
      if (hit < 0) hit = cards.findIndex(c => /aurora/i.test(c.cls + c.tags));
      if (hit < 0) hit = cards.findIndex(good);
    }
    log('  catch: ' + cards.map(c => c.name + (c.cls ? '[' + c.cls.replace(/card-/g, '') + ']' : '')).join(', '));
    if (hit >= 0) return pick(hit, 'shiny/aurora');
    if (tm.length < 6 && global.MAP >= FILLMAP) {
      let f = cards.findIndex(c => FF.test(c.name));
      if (f < 0) { // el más fuerte: etapa evolutiva más alta y luego nivel
        let ST = {}; try { ST = JSON.parse(require('fs').readFileSync('stage.json', 'utf8')); } catch (e) {}
        const sc = c => (ST[c.name] || 0) * 100 + (/VENENO|ACERO|POISON|STEEL/i.test(c.types || '') ? 60 : 0) + (parseInt(String(c.lv || '').replace(/\D/g, '')) || 0);
        f = 0; cards.forEach((c, i) => { if (sc(c) > sc(cards[f])) f = i; });
      }
      return pick(f, 'relleno');
    }
    log('  catch flee'); await clickBtn('SALTAR|HUIR|SKIP'); await sleep(1500);
  }
  async function doSwap() {
    // equipo lleno: si el nuevo es shiny/aurora, sustituir al peor no-shiny que no sea el inicial; si no, mantener
    const info = await ev(() => { const s = document.querySelector('.screen.active'); return { txt: s.innerText.replace(/\s+/g, ' ').slice(0, 400), cards: [...s.querySelectorAll('.poke-card')].map(c => ({ name: c.querySelector('.poke-name')?.innerText, cls: c.className, lv: c.querySelector('.poke-level')?.innerText })) }; });
    log('  SWAP', JSON.stringify(info).slice(0, 400));
    const ok = await clickBtn('MANTENER|KEEP');
    if (!ok) await dump('swap-screen');
    await sleep(1500);
  }
  async function doItem() {
    const t = await text();
    if (/Reliquia|Relic/i.test(t)) {
      const raw = await ev(() => document.querySelector('.screen.active').innerText.split('\n').map(x => x.trim()).filter(Boolean).join(' | '));
      const out = execSync('python3 autorelic.py "$RT" 2>&1 || true', { encoding: 'utf8', env: { ...process.env, RT: '| ' + raw + ' |' } }).trim();
      log(`MAP ${global.MAP} ok ${(await team()).map(x => x.txt).join(' | ').slice(0, 200)} :: ${out.slice(0, 300)}`);
      global.MAP++;
      await sleep(1500);
      if (await screen() === 'item-screen' && /Reliquia|Relic/i.test(await text())) { await clickBtn('SALTAR|SKIP'); await sleep(1500); }
      return;
    }
    log('  ITEM: ' + t.slice(0, 200));
    const ok = await clickBtn('SALTAR|SKIP|NO GRACIAS|DEJAR');
    if (!ok) await dump('item-screen');
    await sleep(1500);
  }
});
