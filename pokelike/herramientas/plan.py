import sys,re,subprocess
# usage: python3 plan.py [res]   -> prints best route node ids from clickable to layer 7
res = len(sys.argv)>1 and sys.argv[1]=='res'
out=subprocess.run(['node','map.js'],capture_output=True,text=True).stdout
N={};adj={};click=[]
for l in out.splitlines():
    m=re.match(r'^(n\d+_\d+)\s+(\S+)\s+(CLICK)?.*->\s*(\S*)',l)
    if not m: continue
    i,t,c,e=m.groups(); N[i]=t
    adj[i]=[x.rstrip('*') for x in e.split(',') if x]
    if c: click.append(i)
S={'grass':2,'hiker':4,'fisher':-3,'bug-catcher':2,'team-rocket':4,'scientist':4,'fire-spitter':4,'ace-trainer':4,'policeman':4,'old-guy':1,
   'question-mark':1,'move-tutor':2,'poke-center':0,'item-icon':-1,'trade-icon':-1,'pokeball':-2,'legendary-encounter':(2 if res else -20)}
import os
if os.environ.get('TIPO')=='Volador': S.update({'grass':4,'hiker':-2,'fisher':4,'bug-catcher':5,'team-rocket':5,'scientist':-3,'fire-spitter':3,'poke-center':3,'ace-trainer':4,'policeman':5,'old-guy':2,'question-mark':0,'move-tutor':0})
if os.environ.get('PRIM'):
    # prioridad: subir nivel (entrenadores) ; capturas solo mientras haya hueco
    mp=int(os.environ.get('MAP','1'))
    tn=subprocess.run(['node','-e',"require('./lib')(async p=>{console.log(await p.evaluate(()=>[...document.querySelectorAll('.team-slot-name')].filter(e=>e.offsetParent).length))})"],capture_output=True,text=True).stdout.strip()
    tn=int(tn) if tn.isdigit() else 6
    held=subprocess.run(['node','freeslot.js'],capture_output=True,text=True).stdout.strip()!=os.environ.get('STARTER','Mewtwo')
    S.update({'grass':2,'hiker':5,'team-rocket':5,'scientist':5,'policeman':5,'bug-catcher':5,'fisher':4,'ace-trainer':4,
              'fire-spitter':(2 if mp>=5 else -2),'old-guy':(2 if mp>=5 else -1),'question-mark':-1,'move-tutor':1,'poke-center':2,
              'pokeball':(4 if tn<6 and mp>=3 else (2 if tn<6 else -3)),'item-icon':(2 if (2<=mp<=8 and not held) else -1)})
    if os.environ.get('TIPO')=='Fantasma' and mp<=2:
        # Sableye flojo al principio: más hierba (XP segura) y Centro
        S.update({'grass':5,'poke-center':4,'bug-catcher':2,'hiker':3,'team-rocket':3,'scientist':3,'policeman':3,'ace-trainer':1})
HPAVG=100
if os.environ.get('PRIM') and os.environ.get('TIPO') in ('Planta','Electrico','Veneno','Tierra','Volador','Psiquico'):
    # orden de César 25-dic: subir más de nivel, Centro Pokémon solo si hace falta, tutores para mejorar ataques
    hp=subprocess.run(['node','-e',"require('./lib')(async p=>{console.log(await p.evaluate(()=>[...document.querySelectorAll('.team-slot .hp-bar-fill')].filter(e=>e.offsetParent).map(e=>parseFloat(e.style.width)||0).join(',')))})"],capture_output=True,text=True).stdout.strip()
    v=[float(x) for x in hp.split(',') if x.strip()]
    HPAVG=sum(v)/len(v) if v else 100
    S.update({'grass':2,'hiker':6,'scientist':6,'policeman':6,'team-rocket':6,'ace-trainer':6,'old-guy':3,'bug-catcher':3,'move-tutor':4,'question-mark':0,'pokeball':(5 if tn<4 else (3 if tn<6 else -3)),
              'poke-center':(6 if HPAVG<45 else (1 if HPAVG<70 else -3))})
    if HPAVG<36:
        for k in ['grass','hiker','fisher','bug-catcher','team-rocket','scientist','fire-spitter','ace-trainer','policeman','old-guy']: S[k]=-3
        S.update({'poke-center':10,'question-mark':1,'item-icon':1,'pokeball':1})
if os.environ.get('LOWHP')=='1':
    for k in ['grass','hiker','fisher','bug-catcher','team-rocket','scientist','fire-spitter','ace-trainer','policeman','old-guy']: S[k]=-4
    S['poke-center']=10; S['question-mark']=1
memo={}
def best(n):
    if n in memo: return memo[n]
    lay=int(n[1:].split('_')[0])
    s=S.get(N.get(n,''),0)
    if lay==7:
        r=(s+(6 if N[n]=='poke-center' and HPAVG<60 else 0),[n])
    else:
        opts=[best(x) for x in adj.get(n,[]) if x in N and not x.startswith('n8')]
        if not opts: r=(s,[n])
        else:
            b=max(opts,key=lambda o:o[0]); r=(s+b[0],[n]+b[1])
    memo[n]=r; return r
cands=[best(c) for c in click if not c.startswith('n8')]
if not cands: print(''); sys.exit()
b=max(cands,key=lambda o:o[0])
print(' '.join(b[1]))
print(' '.join(N[x] for x in b[1]),file=sys.stderr)
try:
    lv=subprocess.run(['node','-e',"require('./lib')(async p=>{console.log(await p.evaluate(()=>[...document.querySelectorAll('.team-slot-lv')].filter(e=>e.offsetParent).map(e=>e.innerText.trim()).join(',')))})"],capture_output=True,text=True).stdout.strip()
    open('plan_hp.log','a').write('%s MAP%s HP%.0f [%s] %s\n'%(__import__('time').strftime('%H:%M:%S'),os.environ.get('MAP'),HPAVG,lv,' '.join(N[x] for x in b[1])))
except Exception: pass
