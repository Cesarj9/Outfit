import os,csv,sys,subprocess,re
# rec.py run_id lugar resultado capturas equipo reliquias nivel causa aprendizaje
a=sys.argv[1:]
M=os.environ.get("MODO")
if M and os.path.exists("medalla.txt") and open("medalla.txt").read().strip(): M="Desafío de Gimnasios (%s)"%open("medalla.txt").read().strip()
row=[a[0],M or "Desafío diario Mono-%s (solo)"%os.environ.get("TIPO","Tierra"),os.environ.get("TIPO","Tierra"),os.environ.get("STARTER","Groudon"),"actual",os.environ.get("DIA","2026-12-11"),a[1],a[2],os.environ.get("MEGA","Groudon Primigenio")+" (MVP)",a[3],"",os.environ.get("INTENTOS","20 sin aurora nuevo + siguientes hasta el primer shiny/aurora (número exacto no anotado)"),"sí",a[4],a[5],a[6],a[7],a[8]]
p='/home/user/Outfit/pokelike/'
with open(p+'historial_partidas.csv','a',newline='') as f: csv.writer(f).writerow(row)
s=open(p+'estado_actual.json').read(); s=re.sub(r'"ultima_partida": *"[^"]*"','"ultima_partida": "%s"'%a[0],s); open(p+'estado_actual.json','w').write(s)
subprocess.run('cd /home/user/Outfit && git add -A pokelike && git commit -qm "Pokelike: registrar %s (%s)\n\nCo-Authored-By: Claude Opus 5.5 <noreply@anthropic.com>\nClaude-Session: https://claude.ai/code/session_0116bUp3ot3o3HKiFpE3YvGA" && git push -q -u origin claude/pokelike-aurora-agent-o23lni'%(a[0],a[2]),shell=True)
