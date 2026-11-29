// target-only mode if TARGETS set, else any new aurora; ANYNEW=1 also accepts a shiny not yet in PC as shiny/aurora
const known=new Set(require('./known_aurora.json').concat((process.env.PENDING||'').split(',')));
const targets=process.env.TARGETS? new Set(process.env.TARGETS.split(',')) : null;
module.exports = c => {
  if (/aurora/i.test(c.cls) && !known.has(c.name) && (!targets || targets.has(c.name))) return true;
  if (process.env.ANYNEW && /shiny/i.test(c.cls) && !/variocolor|aurora|shiny/i.test(c.pc||'')) return true;
  return false;
};
