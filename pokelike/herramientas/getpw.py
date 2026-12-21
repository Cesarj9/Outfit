import json,glob,re
best=''
for f in glob.glob('/root/.claude/projects/-home-user-Outfit/*.jsonl'):
    for l in open(f):
        e=json.loads(l)
        if e.get('type')!='user': continue
        c=(e.get('message') or {}).get('content')
        t=c if isinstance(c,str) else ''.join(x.get('text','') for x in c if isinstance(x,dict) and x.get('type')=='text')
        t=t.strip()
        if t and ' ' not in t and len(t)>=8 and re.search(r'\d',t) and re.search(r'[A-Za-z]',t) and not t.startswith('<'): best=t
print(best)
