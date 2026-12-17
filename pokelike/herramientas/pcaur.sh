#!/bin/bash
# Lee el PC real (líneas) y avisa de auroras nuevos respecto a known_pc_aurora.json
cd "$(dirname "$0")"
node open.js PC >/dev/null 2>&1; node pcdump.js none >/dev/null 2>&1; node closepc.js >/dev/null 2>&1
python3 - <<'P'
import json
a={c['name'] for c in json.load(open('pc_none.json'))['arr'] if 'aurora' in c['cls']}
if len(a)<200: print('PCAUR lectura dudosa',len(a)); raise SystemExit
k=set(json.load(open('known_pc_aurora.json')))
for n in sorted(a-k): print('AURORA PC NUEVO',n)
json.dump(sorted(a),open('known_pc_aurora.json','w'),ensure_ascii=False)
print('PCAUR total',len(a))
P
