# Reglas de César para Pokelike

Fuente: prompt de traspaso del 2026-11-20. Orden de prioridad: instrucción actual de César > excepción temporal activa > regla permanente > estrategia verificada.

## A. Reglas permanentes (preferencias de César)

**Trabajo**
- Ejecutar, no proponer. Decisiones rutinarias sin pedir permiso (nodos, capturas, objetos, orden, tutores, reinicios autorizados).
- Respetar modo, inicial, objetivo, nº de partidas y condición de parada. No sustituir un desafío por otro ni entrar en Endless/Historia/Torre por iniciativa propia.
- «Para» = parar. Si pide ver una selección, enseñarla antes de decidir.
- Hablar poco: auroras nuevos, victorias, derrotas, bloqueos y decisiones importantes. En español.
- No afirmar nada sin comprobarlo (captura ≠ registro; animación ≠ victoria).
- No jugar «en segundo plano» tras terminar la respuesta.

**Primer nodo de captura**
- Intento = entrar en el primer encuentro y revisar sus opciones (3 cartas + 1 reroll por carta = hasta 6 candidatos).
- Revisar las 3 cartas, luego cada reroll inmediatamente. Usar todos los rerolls salvo que ya haya algo a conservar (no rerollear encima de un aurora objetivo).
- **LEY (César, 2026-11-23): el primer nodo NUNCA se salta.** Intentos 1–20: solo aurora NUEVO (o aurora objetivo activo). Tras el 20 sin aurora nuevo: seguir reiniciando hasta encontrar cualquier aurora o shiny útil (ya registrado vale). No aceptar un normal. (Antes el límite era 50; César lo bajó a 20.)
- Shiny ≠ aurora. Aurora ya registrado ≠ «aurora nuevo».
- Revisar rerolls también en capturas/eventos posteriores.
- Contador real de intentos en `estado_actual.json`; separar confirmados de inciertos.
- Verificar cada reinicio (partida, inicial, equipo, mapa, sin modal). No re-elegir reliquia inicial si se conserva.

**Registro de auroras**
- Objetivo aurora conseguido solo con: victoria + comprobación en PC de la marca aurora.
- Capturado = «pendiente de registro». No liberarlo ni cambiarlo hasta terminar.
- Evoluciones de la misma línea no son objetivos nuevos.
- Forma mega, megapiedra, shiny y aurora son dimensiones distintas.

**Equipo y ruta**
- (César, 2026-11-22) Llegar a la Liga con MUCHO más nivel: el nivel es la prioridad; elegir rutas con el máximo de entrenadores aunque cueste capturas/objetos.
- Nivel = prioridad alta; favorecer entrenadores si no compromete captura objetivo/curación/mejora decisiva.
- Mapa 1: normalmente solo una captura además del inicial. ~6 nodos de Pokéball en total como orientación.
- 1–3 combatientes fuertes + apoyos para rasgos. No sobrepriorizar tutores.
- Banda Focus antes que Caza Shiny si hubiera que elegir (comprobar primero si hay conflicto real; los amuletos no ocupan hueco).

**Navegador**
- Solo información visible (UI, accesibilidad, DOM mostrado). Nada de leer/modificar guardados internos o código para obtener ventaja.
- No borrar caché, cerrar sesión, cambiar de cuenta ni reiniciar con captura pendiente sin autorización.

## B. Excepciones temporales activas

- 2026-11-22: César pidió parar antes del Alto Mando y luego jugarlo con él (yo propongo orden, él decide). En Veneno 6 me pidió terminarlo yo («sigue tú»).
- 2026-11-22: diario Mono-Veneno con Tentacool: no salir del primer nodo hasta tener Gastly o Bulbasaur aurora (sin límite de 50 intentos); después ganar el desafío para registrarlo.

- 2026-11-21: búsqueda dirigida Heracross/Meditite aurora en el diario Mono-Lucha (Riolu ya conseguido). Con Heracross: su ataque se queda en nivel 1 (Mega, Skill Link).
- Ninguna otra activa más allá del objetivo de traspaso.
- Objetivo de traspaso (por defecto, si César no indica otro): **Squirtle aurora** en el desafío Agua con la línea Staryu/Starmie, si ese desafío o su partida siguen disponibles. Si no, preguntar solo esa decisión. Búsqueda dirigida → otro shiny/aurora no sustituye a Squirtle aurora.

## C. Objetivos históricos (NO vigentes salvo nueva orden)

Gible/Bagon/Axew aurora, Mawile, Ralts, Absol, Pawniard, Beldum, línea Bagon, Latias/Mega Latias, Aggron Mono-Acero. Solo contexto.

Histórico de traspaso (no verificado por este agente):
- Charmander aurora: registrado según el agente anterior (16/11/2026).
- Tentacool aurora: registrado según el agente anterior (17/11/2026, #072).
- Squirtle aurora: pendiente. Segunda búsqueda: 45 intentos confirmados sin éxito (Staryu shiny Nv5, Shiny Hunter, Big Pearl).
Verificar todo en el PC real antes de usarlo.

**Tierra / Groudon Primigenio (2026-11-23)**
- Meta de César: Groudon Primigenio = 50 victorias de desafío con Groudon como MVP (contador en Brazalete Mega, botón `btn-mega-nav`).
- Reliquias prioritarias Tierra: Roca Suave, Geostal Z, Disco Tierra, Banda Atadura + Cascabel Alivio, Servicio Raro, Incienso Acua. Groudon delante salvo contra voladores/Agua/Hielo.
- Cuando cambie el diario, seguir con el Desafío de Gimnasios normal usando Groudon (las victorias MVP en cualquier desafío cuentan).

**Volador / Mega-Rayquaza (2026-11-24)**
- Meta: Mega-Rayquaza = 50 victorias de desafío con Rayquaza MVP. Misma ley de primer nodo.
- En los mapas, Rayquaza va DETRÁS (la exp se reparte igual entre todos); delante solo en jefes. Si va delante en el mapa sin curas, cae y se queda atrás de nivel (Volador 9 y 13).
- Llegar a la Liga con Nv100+ (en Volador 7 se perdió contra Lance Nv140 con Nv78). Tutores/MT para Dragon Ascent pronto; Huevo Suerte o Caramelo Raro en Rayquaza.
- (César 2026-11-24) Prioridad máxima: conseguir el ataque fuerte (Dragon Ascent) cuanto antes con tutores y MT; elegir rutas con tutor. Con Dragon Ascent, Rayquaza va PRIMERO casi siempre (mapas y jefes). Excepción: Alto Mando, donde se decide por tipo. Si el Campeón lleva tipo Dragón, Rayquaza primero para que los dragones rivales no se hagan más fuertes con KOs.
- Campeones vistos con Volador: Lance (Johto, Dragón: Rayquaza 1º, hace falta Nv110+), Blue (Kanto: Scizor 1º contra Aerodactyl ganó en Volador 36; Pelipper/Gyarados 1º ganó en 11-12; Mantine 1º perdió), Cynthia (Sinnoh, Dragón: Rayquaza 1º), Diantha (Kalos, Dragón), Alder (Teselia), Steven (Hoenn: 3 Metagross; Dragon Ascent resistido; hace falta Fuego/Agua/Lucha fuertes y llegar con ellos vivos: no gastarlos contra Glacia). Kanto y Johto no curan entre combates del Alto Mando.
- Equipo ganador: Rayquaza + Fuego (Fletchling→Talonflame) + Agua (Ducklett→Swanna) + Roca (Aerodactyl) + Lucha (Hawlucha) + Siniestro (Vullaby). Steven (Acero) gana a equipos sin Fuego/Agua/Lucha.
- Rayquaza detrás en combates de mapa hasta tener Ascenso Draco y nivel; delante en jefes salvo contra Hielo.

## Mono-Psíquico con Abra (Mega-Alakazam), 2026-11-25
- Muy frágil al principio. Nodos de hierba (salvajes) muy peligrosos y solo dan +1 nivel: evitarlos (GRASSSC=0.3); entrenadores dan +2.
- CORREGIDO (Psíquico 8): Abra/Kadabra/Alakazam PRIMERO en mapas y gimnasios. Al final del orden no gana nivel y el resto cae; delante arrasa con la salpicadura y gana todo el nivel.
- Pasar siempre por Centro Pokémon antes del gimnasio (CENTERSC=15). Llevar 4+ Pokémon antes del gimnasio 2 (Bugsy Bicho / Whitney Normal).
- Liga de Hoenn (Sidney Siniestro): solo Agua/Lucha le hacen daño; Slowbro le ganó.

## Mono-Psíquico con Mewtwo (Mega-Mewtwo Y), 2026-11-25
- (César) Reliquia inicial SIEMPRE Teralito Psíquico (salpicadura −1 DEF esp.). Ley primer nodo: 20 intentos aurora nuevo, luego cualquier aurora/shiny.
- Mewtwo primero en mapas y gimnasios; tutores pronto (Psicorrayo→Psíquico→Onda Mental). En Alto Mando, por tipo (Acero: Fuego delante).
- Shiny/aurora/legendario cuentan doble para el rasgo Psíquico: al liberar, mantener T6 (12+).
- Psíquico-Mewtwo 1: victoria en Kalos (Diantha) con Mewtwo Nv83 MVP.
- Mewtwo 2-4: derrotas por nivel (Drake Hoenn; rival Hugh; Científico mapa 6). NO coger Cebo Legendario (quita entrenadores). No liberar shinies/auroras si baja el rasgo Psíquico. Evitar hierba con el equipo bajo.
- Cenizas Sagradas: en la pantalla «Elige tu Orden» del Alto Mando, clic en el objeto de la BOLSA y elegir el Pokémon debilitado.
- Mewtwo 6: perdida ante Karen (Siniestro). Para el Alto Mando, llevar SIEMPRE un atacante Hada/Lucha fuerte (Gardevoir/Gallade/Medicham) contra Siniestro.
- (César 2026-11-25) Centrarse en subir el máximo de nivel (rutas con más entrenadores, la hierba también suma) y en mejorar pronto el ataque de Mewtwo (tutores). Hada baja el ATK rival. Mewtwo 7 llegó a la Liga con Nv89 y casi gana a Blue.
- Mewtwo 9: NO encadenar hierba sin Centro en mapas 1-4 (equipo debilitado antes del gimnasio). La hierba vale para niveles solo si hay Centro después.
- Mewtwo 11 GANADA: sin objetos equipados + Incienso Puro (+60%), Porcehelado+Baya Arabol, Roca Lluvia. Mewtwo al final contra Karen y solo contra Lance.
- (Análisis de la partida de César, Mono-Psíquico Mewtwo, mapa 8 sin problemas) Equipo: Mewtwo + 5 shiny/aurora (Alakazam, Musharna, Espeon, Mr. Mime aurora, Chimecho) → rasgo Psíquico 12/14 T6 desde pronto, Hada T1; dos reliquias iniciales (borde turquesa); solo 2 objetos equipados. Nivel similar al mío (Nv74-77 en mapa 8): la diferencia NO es el nivel sino el T6 (60% de salpicadura) gracias a que todos son shiny/aurora (cuentan doble). REGLA: priorizar SIEMPRE shiny/aurora en capturas y eventos y sustituir a los normales por ellos; buscar T6 antes del mapa 5. Pokémon fuertes: Alakazam, Espeon, Musharna, Mr. Mime.
- (César, antes del gimnasio 8 Siniestro) Cambió Chimecho shiny por Gardevoir normal: Psíquico baja a 11/12 T5 pero Hada sube a 4/6 T2 (rivales −2 ATK y AT.ESP al empezar) CORRECCIÓN de César: el motivo es SOLO el rasgo Hada T2 (rivales −2 ATK y AT.ESP al inicio), no tener otro atacante: en el juego casi siempre solo importan 2-3 Pokémon del equipo (los que pelean); el resto está para los rasgos. Regla: los miembros de relleno se eligen por los rasgos que activan (Psíquico shiny/aurora, Hada hasta T2), no por su ataque.
- (César) Su run Mono-Psíquico solo cayó ante Steven (Campeón de Hoenn, 3 Metagross Acero/Psíquico): Psíquico y Hada no le hacen nada. Para Hoenn llevar cobertura anti-Acero dentro del tipo Psíquico: Fuego (Delphox, Victini), Tierra (Claydol con Tierra Viva/Fuerza Telúrica), Fantasma (Hoopa) o Siniestro (Malamar). Reservarlos (no gastarlos con Sidney/Glacia/Drake) y ponerlos delante contra Steven.

### Victoria Mewtwo 12 (Sinnoh, Cynthia) — receta
- Recuento de rasgos confirmado en UI: Mewtwo (legendario) cuenta 1, shiny 2, aurora 3. Con 5 shiny + Mewtwo = 11 (T5); para T6 hace falta al menos un aurora.
- Hada T1 desde el mapa 4 (Ralts→Gardevoir + Mr. Mime) aunque baje Psíquico a T4 un rato; luego un aurora (Slowbro) devolvió T5.
- Tabla Duende: en Gardevoir gana el gym 8 Siniestro; si Gardevoir cae en la Liga, pasarla a Mr. Mime en la pantalla «Elige tu Orden» (badge Restos → CAMBIAR en Gardevoir; badge Tabla → EQUIPAR en Mr. Mime).
- Cascabel Concha en Mewtwo: en Liga sin Centro se recupera del todo pegando (80 → 355 PS en un combate).
- Reliquias de bajadas: Baya Enigma + Roca Lluvia (+10% de daño por cada bajada) + Hada.

### Derrota Mewtwo 13 — lecciones
- Mega-Gardevoir (Megasinfonía) DESACTIVA el rasgo Psíquico: no equipar Gardevoirita en Mono-Psíquico.
- En mapas 6-7, los «?», Caballeros y Científicos van 20-25 niveles por encima: no encadenar más de 2 combates fuertes sin Centro; evitar «?» si no hay Centro justo después.
- Destello Inicial (el 1.º Pokémon cuenta como shiny): poner el relleno de Hada delante SOLO en gimnasios y Liga; en el mapa, Mewtwo delante.

## Desafío Bicho (César, 2026-11-25 noche)
- Inicial Scyther o Weedle (ambos aurora) hasta conseguir **Heracross aurora**; después usar Heracross con su ataque en nivel 1 (no mejorarlo con tutores: Mega/Skill Link).
- Misión: el máximo número de auroras posible. Ley del primer nodo (César, 2026-11-25 noche): **50 intentos** aurora nuevo, luego cualquier aurora/shiny. Si se pierde una partida, empezar otra (seguir toda la noche).
- Tarea automática cada 2 h para reiniciar el navegador si se cierra por el límite.
- (Bicho 1-3) Receta: Disco Bicho (si no sale, REINICIAR en la pantalla de reliquia inicial vuelve a sortear) + llenar el equipo de shinies/auroras de los «?» hasta Bicho T7 (+1 nivel por combate). Rutas con muchos entrenadores, evitando escupefuegos (Fuego). Al volver a tirar en un «?», no relanzar shinies (attempt.js corregido).
- (Bicho 8) Si el navegador hay que reiniciarlo a mitad de partida: NO hacer logout; el menú muestra REANUDAR DESAFÍO y la partida sigue igual.
- (Bicho 20) ERROR: en un «?» se huyó después de volver a tirar y se perdió un Nincada aurora nuevo. Desde ahora usar wild.sh (vuelve a tirar y, si sale un aurora nuevo, NO huye). Tampoco pulsar SALTAR en los objetos sin leerlos (se perdió una Heracronita).

### Objetivos aurora Bicho restantes (César, 2026-11-26)
- Importantes: **Heracross** (prioridad máxima), Dwebble, Scatterbug.
- Shedinja viene de Nincada (ya aurora): no buscarlo. Genesect no saldrá en aurora: ignorarlo.
- Próxima partida (Bicho 24): primer nodo SIN límite de intentos hasta aurora nueva.

### Desafío Semanal «Lista del Entrenador» (aprendido 2026-11-26)
- Fácil: 1 objetivo (logro de Desafío al azar), 3,000 ₽. Difícil: 2 objetivos, 8,000 ₽ + avatar «Entrenador Guay». Difícil parece bloqueado hasta superar Fácil.
- El objetivo se ve en el panel OBJETIVOS (botón `.achx-goal`, title con progreso). Si se rompe uno, la partida termina.
- «¡Hazte con Ellos!»: capturar 15 en la partida. Los legendarios NO cuentan. Con el equipo lleno, liberar a un miembro que ya estuviera (no se puede soltar al nuevo). Conviene un hueco «comodín» que se va rotando.
- Error de Semanal-1: demasiados nodos de captura dejaron al equipo a −30 niveles. Capturar pronto y luego subir de nivel.
- `NOREROLL=1 CATCH=1 bash route.sh nodo` evita que cnode tire de nuevo las cartas (no perder buenas opciones).
- Elección Táctica (aprendido 2026-11-26): cumplirla en el MAPA 1 con el inicial solo. tryboss.sh reinicia hasta que coinciden el objetivo y un jefe que el inicial resiste. Funcionó con Kyogre contra el jefe Agua del mapa 1. El jefe del mapa 9 ya cuenta como combate final (la partida fracasa si el objetivo no está cumplido).
- Objetos usables en la pantalla de orden: al pulsar el objeto se abre un menú con el equipo para elegir a quién usarlo (Cenizas Sagradas).

## Mono-Roca (aprendido 2026-11-27)
- Los nodos de mapa `grass` son entrenadores de tipo Planta: evitarlos (barren equipos de Roca). Montañero (hiker) = Roca/Tierra/Lucha, también peligroso desde el mapa 6.
- Reliquias útiles: Corona Antigua (inicial, rerollear con REINICIAR), Brazal Firme, Bola Férrea, Litostal Z, Banda Focus, Polvo Metálico, Blanco, Gema Acero.
- No usar itempick.js sobre un Pokémon con objeto: sustituye el objeto (quitó la Aggronita en Roca-3).
- Legendarios Roca vistos en mapas 5-8: Regirock, Terrakion, Diancie.
- Zumo de Baya (Roca) + rasgo Roca = curación constante: equipo al 100% en toda la Liga (Roca-11).
- tutor.js con "Aron" a veces no aplica; repetir el tutor sobre Lairon/Mega Aggron y comprobar el movimiento.
- Montañero (hiker) desde el mapa 5 = Nv56+ Tierra/Roca/Lucha: evitar como la Planta (barrió Roca-6 y Roca-13).
- Antes de CADA combate de Liga: mirar BOLSA y usar Cenizas Sagradas (node ash.js Pokemon) si hay alguien dañado (olvidado en Roca-14).
- Disco Roca (con +10 DEF refleja daño) + Litostal Z + Bola Férrea: combinación muy fuerte para Mono-Roca.
- Consejo de César (funcionó en Roca-27): potenciar primero el ataque de Aerodactyl (Metrónomo = ataques Volador contra el jefe Lucha del mapa 3, Aerodactylita, tutores a Roca Afilada) y después centrarse en Aggron.

### Lecciones Mono-Roca (Roca-33 a Roca-45, 2026-11-27)
- Combo ganador: Incienso Roca + Zumo de Baya + Baya Zidra + Tabla Pradal → Mega Aggron llega a +10 DEF/DEF esp. y se cura cada turno (Roca-39 ganó solo a Steven).
- Piedra Lunar en los mapas 1-2 sobre Aron/Lairon → Mega Aggron temprano (Roca-35 arrasó).
- Mapa 1: hacer siempre 3-4 combates de entrenador; llegar Nv5-7 al mapa 2 = derrota (Roca-41).
- Mapas 2-6: los nodos «?» pueden ser entrenadores fuertes; con el equipo tocado, no entrar en otro combate antes del Centro.
- Científicos pueden llevar Eléctricos: con Archen/Omanyte/Kabuto delante, evitarlos (Roca-42).
- Cenizas Sagradas: usarlas también contra jefes de mapa igualados, no solo en la Liga (Roca-45 perdió con ellas en la bolsa).
- Tras reiniciar el servidor a mitad de partida: botón REANUDAR DESAFÍO en el menú.
- Si la reliquia inicial no trae Corona Antigua: herramientas/rerollrelic.js.

## Mega-Latias (César 2026-11-29): 50 victorias con Latias MVP
- El MVP es el «Verdugo» del resumen final (más daño total de la partida). Dragon-16 ganada con Verdugo Zygarde → no cuenta.
- Latias delante en todos los combates; objetos (Huevo Suerte, Gafas Elección) para ella; NO meter legendarios atacantes (Zygarde, Rayquaza…) que le roben el daño. Compañeros = relleno para rasgos.
- Receta que funciona en ella: Gafas Elección + Brazal Firme + Baya Aranja + Garra Afilada + Gafas Especiales (barrió sola el Alto Mando de Kalos en Dragon-15). Corona Antigua ayuda.
- Diantha (Kalos): su Mega-Gardevoir Nv135 (Psíquico/Hada) barre equipos Dragón (Dragón no afecta a Hada; Psíquico resistido). Capturar Skrelp/Dragalge (Veneno) o Dialga (Acero) para ella.
- Campeones Nv135-140: sin Égida Legendaria + varios legendarios no se ganan (Lance y Diantha nunca; Cynthia y Steven sí con Égida). Plan: Latias delante en mapas, gimnasios y Alto Mando (acumula daño) y legendarios para el Campeón.
- Huevo Suerte en Latias pronto = Latias 6-7 niveles por delante y barre los mapas.
- Diantha: Giratina (Golpe Umbrío, Fantasma ×2 contra Gardevoir) delante + Banda Focus casi gana (Dragon-26: solo quedó Xerneas).
- Ligas sin curación entre combates (Sinnoh, Hoenn, Johto parcial): Latias delante solo contra tipos a los que pega neutro/eficaz (no Bicho, Acero, Siniestro, Fantasma, Psíquico).
- Build Latias tanque (Dragon-30): Cuchara Torcida + Gafas Especiales + Zumo de Baya + Incienso Roca + Nerviosfera → barre SOLA el Alto Mando a vida completa (Bruno, Agatha, Lance). El Campeón sigue necesitando legendarios + Égida.
- ★ RECETA GANADORA MVP LATIAS (Dragon-33, 12/50): Latias SIEMPRE delante. Objeto: Huevo Suerte al principio → Cuchara Torcida. Reliquias: Gafas Especiales (+1 ATK esp. por turno) + Incienso Roca (+1 DEF/DEF esp. por turno) + Zumo de Baya (cura 5% por mejora) + Piedra Hoja (+1 stat por cada 5% curado) + Baya Aranja. Escala sin límite dentro del combate: barrió sola Alto Mando y Campeona Diantha a vida completa (85.784 daño, 133 KO).
- Dragon-38: en mapa 5 los Cazabichos (Nv56, Forretress/Illumise/Volbeat) barren a Latias. Evitar nodos bug-catcher en mapa 5+.
- Dragon-39: Liga de Sinnoh: Aaron (Bicho, Nv106-110) mata a Latias aunque gane; abrir con Garchomp y guardar a Latias. Rayquaza solo vence a Bertha (Tierra) y Garchomp a Flint (Fuego). Lucian (Psíquico) desgasta mucho.
- Dragon-40: Cebo Legendario + Poder Legendario = equipo de 5 legendarios; perdió con Karen por 23 PS. En Liga de Johto Latias cae ante Koga; Karen (Siniestro) es el muro.
- Dragon-41/42: el mapa 5 es un muro de nivel (salvajes y ? con Nv56 contra Latias ~Nv37). Llegar con más nivel: priorizar entrenadores en mapas 2-4 y Caramelos Raros; en el mapa 5, ir nodo a nodo y elegir ítems/entrenadores normales.
- ★ Dragon-43: Baya Aranja + Garra Afilada (+35% crít) + Baya Zidra + Cascabel Concha en Latias = barre Malva y Siebold sola al 100%. En Kalos: contra Wikstrom (Acero) NO abrir con Latias (Psíquico resistido); abrir con Garchomp (Tierra) o Reshiram (Fuego) y guardarla para Drasna/Diantha.
- Gym-L1: en el mapa 5 no saltarse todos los combates; los legendarios del Cebo entran a nivel bajo y el gimnasio 5 es Nv55+. Hace falta llegar a Nv50+.
- Gym-L2: route.sh con varios nodos NO para si cae Latias (solo cuenta sanos). Desde el mapa 4, de uno en uno y comprobar la PS de Latias.
- Gym-L4 (Desafío de Gimnasios): Restos + Piedra Hoja en Latias funciona (Nv76, 25k de daño). Contra Phoebe (Fantasma) el relleno cae; meter a Latias antes (resiste mal pero se cura).
- Gym-L3/L5/L6: el gimnasio 6 del Desafío de Gimnasios (Nv70-73) es el muro con el equipo a Nv45-48. Priorizar nivel: rutas con muchos entrenadores en mapas 4-6, Caramelos Raros y reliquias de nivel.
- Gym-L7: NUNCA lanzar varios route.sh en la misma tanda; esperar al resultado de cada nodo. Entrenadores del mapa 6 = Nv62.
- Gym-L11 (Desafío de Gimnasios): ★ récord del modo — 8 gimnasios + Alto Mando Teselia 4/4, derrota ante el Campeón Alder (Nv135-140 vs Nv104). Receta: rutas por entrenadores en mapas 1-6 (el equipo llega siempre al 100%), Repartir Exp (reliquia del gimnasio 3), Restos + Baya Zidra en Latias, Cráneo Dragón, legendarios de mapas 7-8 (Giratina, Dialga). Gimnasio 5 a Nv55, gimnasio 8 (Nv102-106) a Nv85. Falta ~30 niveles para el Campeón: considerar Huevo Suerte en mapa 8-9.
- Gym-L12: derrota en el mapa 5 (Nv43 vs entrenadores Nv55: old-guy + científico seguidos sin centro). En el Desafío de Gimnasios, en el mapa 5 elige rutas que pasen por el Pokémon Center antes de encadenar combates.
- 2026-12-01 (César): cargado el guardado de la nube. Objetivo: Mega-Metagross (10 MVP con Metagross en el diario Mono-Acero, empezando con Beldum). Primer nodo: 20 intentos aurora (cualquiera), luego cualquier shiny/aurora.
- Acero-M1 ★ VICTORIA (Liga de Johto). Receta Mono-Acero: Disco Acero (inicial) + Cuerpo Pesado en Metang/Metagross (tutor) + Bola Férrea + Gema Acero + Metalostal Z + Banda Focus; legendarios Acero (Genesect, Jirachi). El rasgo Acero sube a T4-T6 y aguanta 30-40 niveles de desventaja. Koga (Veneno) aún puede debilitar a Metagross; guardar Cenizas Sagradas para el Alto Mando.
- Acero-M2 ★ VICTORIA. Fallo de la página: tras ganar, un evento aurora de la partida anterior puede quedar en el DOM y takeshiny.js lo coge (metió un Beldum Nv60 en el mapa 1). Recargar la página (reload.js + REANUDAR DESAFÍO) antes de empezar la siguiente partida. Koga tumba a Metagross en Johto: ponerlo atrás contra Koga (Acero es inmune a Veneno, pero Muk/Drapion pegan Tierra).
- Acero-M3 ★ VICTORIA (Sinnoh). Piedra Lunar = Metagross temprano. Polvo Metálico es la mejor reliquia defensiva del Mono-Acero. Mega-Metagross 5/10.
- Acero-M4 ★ VICTORIA (Kanto). Mega-Metagross 6/10. Caramelos Raros siempre a Metagross.
- Acero-M5: derrota ante Lance. No poner a Beldum delante en los mapas 1-2 si va por debajo del nivel de los entrenadores; guardar Cenizas Sagradas para la Liga (Johto no cura). Contra Koga, Metagross atrás funciona.
- Acero-M6 ★ VICTORIA (Sinnoh). Mega-Metagross 7/10. Proteger a Beldum en los mapas 1-2 con otro Acero delante.
- Acero-M7: derrota ante Cynthia. Sin Polvo Metálico, Flint barre al equipo Acero en Sinnoh; guardar Cenizas y preferir Polvo Metálico a cualquier otra reliquia.
- Acero-M8: derrota en Kalos (Drasna). Llegar a la Liga con Nv69 sin Polvo Metálico ni Cenizas no basta. Nunca encadenar route.sh aunque sea hierba.
- Acero-M9 ★ VICTORIA (Kalos). Mega-Metagross 8/10. Seis Acero en el equipo = rasgo Acero T6: la Liga apenas hace daño.
- Acero-M10: derrota ante Lance; llegar a Johto con Nv65 sin Cenizas no basta. Mega-Metagross 8/10.
- Acero-M11: derrota ante Steven. Sin Cenizas Sagradas y sin Polvo Metálico, las Ligas sin cura (Johto/Sinnoh/Kalos/Hoenn) se pierden en el Campeón.
- Acero-M12 ★ VICTORIA (Kalos). Mega-Metagross 9/10. Incienso Puro + equipo sin objetos funciona muy bien.
- ★★ 2026-12-01: MEGA-METAGROSS DESBLOQUEADO (Acero-M14, 14 partidas: 7 victorias). Despertador desactivado. Receta final Mono-Acero: Disco Acero, Beldum protegido en mapas 1-3, Cuerpo Pesado, Piedra Lunar/Caramelos a Metagross, Polvo Metálico o Resonancia+legendarios Acero, Cenizas Sagradas para el Campeón.
- 2026-12-02 (César): recargado el guardado (197.886). Objetivo: Mega-Diancie (50 MVP con Diancie en Mono-Hada). Primer nodo: 20 intentos aurora NUEVO, luego cualquier shiny/aurora.
- Hada-D1: derrota ante Alder. Contra Marshal (Lucha) Diancie (Roca/Hada) cae: ponerla atrás contra Lucha/Acero/Tierra. Guardar Cenizas.
- Hada-D3 (2-dic): derrota vs Flint 3/5 Sinnoh. Lección: guardar Xerneas/Azumarill para Flint; vs Bertha abrir con Azumarill costó 2 KOs. Mega-Diancie 2/50.
- Hada-D4 (2-dic): derrota vs Misty en gym 1 con solo 3 Pokémon. Lección: en mapa 1 priorizar capturas (pokeball/grass) para llegar con 4-5.
- Hada-D5 (2-dic): derrota vs Misty gym 1 (Nv7). Misty (Staryu+Lapras Nv10-11) castiga; en mapa 1 elegir nodos de combate (grass/entrenadores) para llegar ≥Nv10 y 4+ Pokémon.
- Hada-D6 (2-dic): derrota vs Campeón Lance (Johto) tras ganar 9 gyms + 4 Alto Mando. Combo Efigie Antigua + Incienso Roca + Semilla Bruma muy bueno. Falta nivel/daño para el campeón (Nv135+).
- Hada-D7 (2-dic): derrota vs Archie (mapa 8, Agua/Tierra). Sin Efigie/Semilla Bruma el equipo queda corto en daño.
- Hada-D8 (2-dic): derrota vs Siebold (Kalos 2/5). Error: no usar Cenizas Sagradas tras Alto Mando 1. Regla: usar Cenizas en cuanto Diancie baje de 50% en Liga.
- Hada-D9 (2-dic): derrota vs Koga (Johto 2/5) llegando al 100%. La Liga (Nv112+) supera al equipo Nv74-83; hace falta más daño (Incienso Roca/Semilla Bruma) o Cenizas.
- Hada-D10 (2-dic): derrota vs Wally (gym 7) con Nv52-55. Priorizar rutas con más combates de entrenador para nivel.
- Hada-D11 (2-dic): VICTORIA, Diancie Verdugo. RECETA Mono-Hada: Efigie Antigua de inicio + reliquias Roca de DEF (Piedra Eterna, Piedra Dura, Litostal Z) + Semilla Bruma + Zumo de Baya; Diancie con Diamond Storm y Cola Plúmbea; rutas con muchos combates; Diancie siempre delante (con Semilla Bruma no le afectan debilidades).
- Nota: los auroras capturados (Igglybuff, Swirlix, Azurill...) aparecen ya en "Pokédex variocolor" aunque se pierda la partida.
- Hada-D12 (2-dic): VICTORIA (Kalos), Diancie Verdugo. Bola Férrea (−50% de rivales más rápidos) + Efigie + Piedra Dura + Zumo de Baya muy sólido. En Liga: Azumarill vs Agua/Acero, Diancie delante vs Dragón y Campeón.
- Hada-D13 (2-dic): VICTORIA (Johto). Efigie + Lazo Rosa + Roca Lluvia + Lente Recia + Incienso Roca. Aromatisse aurora nuevo.
- Hada-D14 (2-dic): derrota vs Archie (mapa 8). Sin reliquias defensivas (Bola Férrea/Zumo/Incienso Roca/Semilla Bruma) Diancie no aguanta.
- Hada-D15 (2-dic): derrota vs Lucian (Sinnoh 4/5). Azumarill aurora.
- Hada-D16 (2-dic): derrota en mapa 5 vs Team Rocket Nv56 (equipo Nv40). Ojo: nodos Team Rocket de mapas 5+ superan mucho el nivel; evitarlos si el equipo va bajo. Togepi aurora nuevo.
- Hada-D17 (2-dic): derrota vs Byron (gym 6). Clave de las victorias: reliquias que dan DEF por turno o al recibir golpe (Incienso Roca, Piedra Dura reliquia) + curación (Zumo de Baya) o Bola Férrea.
- Hada-D18 (2-dic): derrota gym 4 por nivel bajo (Nv24 vs 40). Regla: en mapas 3-5 priorizar nodos de combate (grass/entrenadores) sobre objetos.
- Hada-D19 (2-dic): VICTORIA (Kanto). Efigie + Piedra Dura + Zumo de Baya + Litostal Z = Diancie se cura sola; llegó a la Liga al 100%. Dedenne aurora nuevo.
- Hada-D20 (2-dic): VICTORIA (Sinnoh). Restos + Piedra Hoja + Incienso Puro (resto del equipo sin objeto) + Incienso Roca. Rechazar Xerneas en nodo legendario.
- Hada-D21 (2-dic): VICTORIA (Kalos). Táctica: si no sale Efigie Antigua en la reliquia inicial, REINICIAR (rerollany.js) hasta que salga. Bola Férrea + Raíz Grande + Cola Plúmbea.
- Hada-D22 (2-dic): VICTORIA (Sinnoh). Cottonee aurora y Slurpuff aurora.
- Hada-D23 (2-dic): derrota vs Wikstrom (Kalos 3/5). En Kalos Siebold+Wikstrom castigan sin Cenizas; guardar Azumarill+Mawile para ellos.
- Hada-D24 (2-dic): VICTORIA (Kalos) sin bajas en la Liga. Semilla Bruma + Incienso Roca + Corona Antigua (vía Catálogo Rotom).
- Hada-D25 (2-dic): derrota vs Flint (Sinnoh 3/5) por poco.
- Hada-D26 (2-dic): VICTORIA (Kanto) sin bajas. Lazo Rosa + Tubérculo + Piedra Hoja + Semilla Bruma. Togekiss aurora.
- Hada-D27 (2-dic): derrota gym 3 vs Jasmine (Skarmory). No saltar reliquias tempranas aunque sean flojas; ir con Azumarill/Mawile vs Acero.
- Hada-D28 (2-dic): derrota en Liga Teselia (2/5). Teselia es la liga más dura para Mono-Hada.
- Hada-D29 (2-dic): derrota en Liga Kalos (3/5). Banda Focus/Poder Shiny/Escama Bella no bastan: priorizar reliquias de DEF/sustain sobre daño.
- Hada-D30 (2-dic): derrota en mapa 5 por salvajes Nv55 en hierba con equipo Nv28. Si un combate de hierba deja el equipo bajo, evitar más hierba hasta el centro. Usar siempre CATCH=1 en nodos Poké Ball para no huir de shinies.
- Hada-D31 (2-dic): derrota Liga Sinnoh vs Lucian (4/5). Equipo de apoyo 12 niveles por debajo de Diancie: repartir Caramelos y usar las Cenizas Sagradas antes de cada Alto Mando si hay bajas, no guardarlas.
- Hada-D32 (2-dic): VICTORIA (Kalos). Semilla Bruma + Incienso Roca + Zumo de Baya + Efigie Antigua = receta clave; con Semilla Bruma Diancie puede ir primero en todos los combates.
- Hada-D33 (2-dic): VICTORIA (Kalos). Combo nuevo muy fuerte: Roca Suave (enemigo -5 VEL/turno) + Servicio Raro (gana esa VEL como DEF/DEF esp.) + Zumo de Baya (cura 5% por mejora) + Tabla Petrea (+10 DEF => +10 ATK/VEL). Diancie 96% del dano.
- Hada-D34 (2-dic): VICTORIA (Kanto). Shinies/auroras cuentan doble para el rasgo Hada (T5 con 6 miembros). Roca Suave + Roca Lluvia + Hada T5 = mucho dano.
- Hada-D35 (2-dic): DERROTA ante Ghetsis (mapa 8, Nv102-106) con equipo Nv55. Sin combo de reliquias de sustain; priorizar niveles (Huevo Suerte/Caramelos) y combos A/B/C.
- Hada-D36 (2-dic): DERROTA ante Campeon Steven (Hoenn, Acero T4). Resonancia => Hada T6. Contra Liga Hoenn hace falta respuesta a Acero (Agua/Fuego fuertes, Semilla Bruma, Bola Ferrea no basta). Cazador Shiny es fijo (no sustituible).
- Hada-D37 (2-dic): VICTORIA (Johto). Combo D: Lazo Rosa + Tabla Duende (reliquia: el Hada activo ataca cada vez que se activa el rasgo) + Gafas Especiales + Zumo de Baya. Diancie 98% del dano.
- Gym-D38 (2/3-dic): El diario rota a medianoche UTC (ahora Mono-Normal). Desafio de Gimnasios con Medalla Cascada (entrenadores con rasgos) es mucho mas duro: equipo Nv50 cae en mapa 7 ante Nv86-90. Diancie cae a menudo en nodos normales.
- 3-dic: Megas ya desbloqueadas incluyen Altaria y Kangaskhan (Diancie 15/50, Mewtwo Y 17/50, Latias 12/50, Rayquaza 18/50). Nuevo objetivo: Kangaskhan aurora en el PC (solo cuenta si se gana la partida).
- Normal-D39 (3-dic): Kangaskhan aurora en el intento 3982 (~10 s/intento). Derrota ante Cynthia (Nv135-140) con equipo Nv68-72; los gimnasios/liga van ~40-60 niveles por encima. Legendarios de ruta (Regigigas m7, Arceus m8, Meloetta m9) y Vidasfera+Lazo Destino+Energia Potenciadora llevaron al equipo hasta el Campeon. Kangaskhanite sale como objeto; no se pudo equipar junto a Mega-Altaria (sin confirmar si el limite es una mega o fallo del arrastre).
- Regla de César (3-dic): en la partida con Kangaskhan aurora, priorizar subir de nivel; en cada objeto, cada reliquia y cada combate con jefe, mandar captura y preguntarle antes de decidir.
- Normal-D40 (3-dic): VICTORIA con Kangaskhan aurora (intento 4857). Receta: rutas por entrenadores + Centro antes de cada jefe, MT/tutores para Gigaimpacto (Kangaskhan) y Cometa Draco (Mega Altaria), Vidasfera + Teralito Normal + Normastal Z + Baya Jaboca. En la liga, Sylveon (40 POT) nunca debe ir primero; Mega Altaria abre contra Lucha/Fantasma/Dragon, Kangaskhan segundo.
- Criterios de César aprendidos en D40 (aplicar al decidir solo en fase 2):
  - Ases: Kangaskhan aurora y Mega Altaria. Todo (MT, tutores, objetos de daño) va primero a ellos: Kangaskhan Golpe Cuerpo -> Gigaimpacto; Altaria Dragoaliento -> Pulso Dragón -> Cometa Draco.
  - Orden en jefes: Kangaskhan primero por defecto; Mega Altaria primero solo contra Lucha, Fantasma o Dragón, con Kangaskhan segundo. Sylveon (40 POT) nunca abre en la liga.
  - Rutas: hierba y entrenadores (científico, excursionista, comefuegos, viejo, Rocket) para subir nivel; preferir terminar en entrenadores aunque no haya Centro si el equipo llega al 100%. Tutores sí; legendarios no son prioridad.
  - Capturas: coger auroras nuevas (Meowth, Zigzagoon) aunque haya que soltar a un Normal fuerte (se soltó Slaking); mantener a un Volador (Unfezant) por el rasgo. Huir de Normales sin shiny/aurora y de shinies que obliguen a romper el equipo (Munchlax).
  - Reliquias: valorar defensa/aguante (Incienso Roca, Baya Jaboca) por encima de combos que no usa el primero (Tabla Duende, Lazo Destino); Vidasfera, Teralito Normal y Normastal Z sí. Saltar si nada mejora.
  - Objetos: Mega-Kangaskhan lleva la Kangaskhanita (no se le pueden poner otros objetos). En D40 el Pañuelo de Seda fue a Kangaskhan porque aún no era mega.
- CORRECCIÓN de César (3-dic), objetivos por mapa en fase 2:
  1. Asegurar la aurora nueva (primer nodo).
  2. Después, subir de nivel y de ataque (MT, tutores, objetos de daño) al menos a 2 Pokémon fuertes (Mega-Kangaskhan + otro).
  3. Reliquias centradas en aguante y daño. Normastal Z es súper importante: cogerlo siempre.
  4. Mega-Kangaskhan lleva la Kangaskhanita: no ponerle otros objetos.
- Normal-D41 (3-dic): derrota vs Diantha (Nv135-140) con equipo Nv79-89 tras ganar los 4 alto mando. Regigigas legendario (mapa 9) sustituyo a Chansey. Leccion: el nivel es el cuello de botella; priorizar entrenadores en todos los mapas y no dejar al volador muy por detras (Talonflame Nv79).
- Normal-D42 (3-dic): VICTORIA vs Alder con Rufflet/Braviary aurora (intento 4876). Receta: ruta por todos los entrenadores, Centro antes del jefe, legendarios (Regigigas, Arceus) sustituyendo a los mas flojos, Gigaimpacto por tutor a Kangaskhan y Ursaring, voladores abren contra Fantasma/Lucha. Gimnasio 8 ganado con 30 niveles de desventaja.
- Normal-D43 (3-dic): VICTORIA vs Steven con Farfetch'd aurora (intento 4880). Huevo Suerte en el segundo fuerte (Tauros Nv110) funciona muy bien; MT a Kangaskhan pronto; Cebo Legendario es amuleto y no ocupa hueco de reliquia.
- Normal-D44 (3-dic): VICTORIA vs Blue con Skitty aurora (intento 4908). Tercera victoria seguida en fase 2 con la receta: maximo de entrenadores por mapa, Gigaimpacto a Kangaskhan, legendarios por los mas flojos, Normastal Z.
- Normal-D45 (3-dic): VICTORIA vs Diantha con Rattata aurora (intento 4925). Con Nv99 en la liga se gana a Diantha (D41 perdio a Nv89): confirma que subir nivel por entrenadores es la clave.
- Normal-D46 (3-dic): VICTORIA vs Alder con Slakoth aurora (intento 4954). Con 2 legendarios, Egida Legendaria + Poder Legendario son muy fuertes. Liga en Nv98-101.
- Normal-D47 (3-dic): DERROTA vs Blue (cayo con Mewtwo Nv140) en Nv84-92. Eevee aurora (mapa 6) quedo en el PC igualmente. Si el mapa 9 tiene pocos entrenadores, se llega corto de nivel: priorizar entrenadores tambien en mapas 7-8.
- Normal-D48 (3-dic): VICTORIA vs Blue con Whismur aurora (intento 5035). Liga en Nv95 con 4-5 entrenadores por mapa; Meloetta con Metronomo lidera vs Lucha/Fantasma. Banda Focus + Bola Ferrea + Gafas Especiales muy buenas.
- Normal-D49 (3-dic): VICTORIA vs Lance con Spinda aurora (intento 5054). Mega Altaria (Altarianita) muy buena como 2o atacante y lider vs Lucha. Incienso Puro (+10% por miembro sin objeto) encaja con Kangaskhan que no lleva objetos extra.
- Normal-D50 (3-dic): DERROTA vs Steven (Acero) en Nv89. CONFIRMADO: las auroras de una partida perdida NO se guardan en el PC. Nunca soltar al unico Fuego/Lucha/Tierra del equipo: el Campeon puede ser Acero.
- Normal-D51 (3-dic): VICTORIA vs Alder con Smeargle aurora (intento 5299). Equipo con Talonflame (Fuego) y Altaria (Volador/Dragon) cubre Fantasma/Lucha/Acero. Amuleto Oval (4 opciones por captura) no ocupa hueco.
- Normal-D52 (3-dic): VICTORIA vs Blue con Aipom aurora (intento 5327). Liga en Nv88-98. Cola Plumbea (+100% dano) buena para el 2o atacante.
- Normal-D53 (3-dic): DERROTA vs Steven (2a vez). REGLA: capturar SIEMPRE un Fuego/Lucha/Tierra (Litleo, Fletchling, Bunnelby/Diggersby, Hawlucha...) cuando aparezca en un nodo de captura, aunque haya que soltar a otro; sin el, la Liga de Hoenn es imposible. Usar mapord.js tras cada jefe para poner a Kangaskhan delante.
- Normal-D54 (3-dic): DERROTA vs Cynthia (Nv135-140) con Helioptile aurora (intento 5381, no guardado). Liga en Nv81-89: insuficiente para Sinnoh. La MT elegida en un nodo de objeto va a la bolsa: usarla con usetm.js + tmpick.js. Tomar Huevo Suerte/Repartir Exp cuando salgan.
- Normal-D55 (3-dic): VICTORIA vs Diantha (Kalos) con Kecleon aurora (intento 5455) + Bouffalant aurora (nodo ?). Eevee permite ELEGIR evolucion: Flareon = cobertura Fuego. 4-5 entrenadores por mapa -> Liga en Nv90.
- Normal-D56 (3-dic): VICTORIA vs Diantha con Audino aurora (intento 5535). Liga en Nv95 con rutas de 4-5 entrenadores. Cascabel Alivio (rasgos x2) muy fuerte con Teralito Normal. Diggersby shiny = cobertura Tierra.
- Normal-D57 (3-dic): VICTORIA vs Lance (Johto) con Litleo aurora (intento 5647). Pyroar = Fuego con Gafas Eleccion. Liga en Nv85.
- Normal-D58 (3-dic): VICTORIA vs Cynthia (Sinnoh) con Lillipup aurora (intento 5884). Claves: 3 atacantes con Gigaimpacto pronto (tutor/MT), Diggersby Tierra, combo Poke Flauta + Energia Potenciadora + Cascabel Alivio + Teralito Normal.
- Normal-D59 (3-dic): VICTORIA vs Cynthia con Hoothoot aurora (intento 5973). Si el servidor se reinicia con la oferta del primer nodo abierta, reload+resume conserva la oferta.

- D60 (derrota vs Steven, Nv97): Happiny aparece en el PC tras la derrota pero SOLO como variocolor (sin clase aurora); ver D63. Contra Hoenn/Steven hace falta Fuego + Tierra; sin Fuego quedaron Heatran y Jirachi intactos. Baya Atania (Normal) es buena reliquia de aguante.

- D61 (victoria Liga Johto, Nv88): Vidasfera + Baya Atania + Normastal Z + Teralito Normal + Bola Ferrea fue combo suficiente contra Lance Nv135-140. Arceus aparece en nodo legendario: liberar al miembro mas debil para cogerlo.

- D62 (victoria Liga Johto, Nv95): coger legendarios Normal (Meloetta, Regigigas, Arceus) liberando miembros debiles; el objeto del liberado vuelve a la bolsa y se reequipa (equip.js tras clic en el item de la bolsa).

- D63 (derrota vs Diantha, Nv90-98): confirmado que una derrota deja la especie como variocolor en el PC pero NO como aurora (pc-dex-card--aurora solo tras victoria). Pidgey aurora sigue pendiente. Sin Normastal Z ni Vidasfera el dano no basta para el ultimo legendario del campeon.

- D64 (victoria Liga Hoenn vs Steven, Nv97): con Cascabel Alivio + Teralito Normal + Vidasfera + Normastal Z + Bola Ferrea y Regigigas/Arceus/Meloetta se gana a Steven incluso sin Fuego/Tierra.

- D65 (victoria Liga Hoenn vs Steven, Nv90): Mega-Lopunny (Lopunnita en nodo objeto) con Tajo Cruzado -> A Bocajarro por tutor da cobertura Lucha; abrir con ella contra Steven. Gafas Especiales + Zumo de Baya = sustento y dano crecientes.

- D66 (victoria Liga Sinnoh vs Cynthia, Nv98): Puno Suerte + Poke Flauta + Teralito Normal escalan PS de forma enorme. Objetos usables (Caramelo Raro) desde la bolsa: clic en #item-bar y luego userow.js "<Poke>".

- D67 (victoria Liga Sinnoh vs Cynthia, Nv96): con 6 reliquias la bolsa esta llena (Cazador Shiny fijo). Blanco (+35% a enemigos heridos) junto a Teralito/Cascabel/Banda Focus/Normastal Z gano todo. Para rechazar un legendario con equipo lleno: boton MANTENER EQUIPO.

- D68 (victoria Liga Sinnoh vs Cynthia): Sentret aurora (intento 6451) + Happiny aurora de un nodo ? en mapa 4. No salio Normastal Z; Poke Flauta + Baya Atania + Arceus/Regigigas bastaron.

- D69 (victoria Liga Johto vs Lance, Nv78): Pidove aurora (intento 6740). Abrir con el Volador (Unfezant) contra Lucha. Normastal Z tras jefe mapa 6; Regigigas (mapa 8) y Arceus (mapa 9) llevaron la Liga.

- Fuego-D70 (4-dic): DERROTA en mapa 5 contra un PESCADOR (Agua Nv51 vs Fuego Nv31). En Mono-Fuego evitar SIEMPRE nodos fisher; preferir excursionista/escupefuegos/bicho/Rocket. Numel aurora perdido.

- Fuego-D71 (4-dic): VICTORIA Liga Kalos (Diantha, Nv85) con Ponyta aurora (intento 6866). Heatran/Reshiram/Ho-Oh capturados en mapas 7-9; Reshiram abre contra Agua; sin Pescadores. Pirostal Z salio tras jefe mapa 7.

- Fuego-D72 (4-dic): VICTORIA Liga Hoenn (Steven, Nv76) con Magby aurora (intento 6973). Mega-Charizard Y (Volador) abre contra Tierra; Lucha (Blaziken/Emboar) contra Siniestro/Hielo; Litwick contra Lucha. Sin Pirostal Z tambien se gana.

- Fuego-D73 (4-dic): VICTORIA Liga Sinnoh (Cynthia, Nv95) con Vulpix aurora variocolor (intento 7027). Coger legendarios Fuego del camino (Heatran mapa 5, Volcanion mapa 6); Volcanion abre contra jefes Agua/Tierra, Camerupt contra Flint, Heatran contra Lucian/Hada. Pirostal Z cogido en mapa 4.

- Fuego-D74 (4-dic): DERROTA vs Campeon Lance (Liga Johto, Dragon Nv140) con Slugma aurora (intento 7035) -> aurora perdida. Mono-Fuego necesita reliquias de aguante (Egida Legendaria + legendarios) para el campeon; no saltar reliquias defensivas en mapas 7-8.

- Fuego-D75 (4-dic): VICTORIA Liga Teselia (Nv87) con Slugma aurora (intento 7081). Combo de reliquias Tabla Llama + Cascabel Alivio + Lente Recia (potencia el rasgo Fuego) gana a jefes 40 niveles por encima. Se pueden llevar dos megas (Charizard Y + Blaziken).

- Fuego-D76 (4-dic): DERROTA en mapa 8 vs Archie (Agua Nv106) con equipo Nv52 y Numel aurora (intento 7108) -> perdida. Sin legendarios ni Tabla Llama/Cascabel Alivio el nivel se queda corto; priorizar rutas con legendario y entrenadores.

- Fuego-D77 (4-dic): DERROTA en mapa 2 (escupefuego + Caballero/old-guy sin pasar por Centro) con Growlithe aurora (intento 7135) -> perdida. No entrar en old-guy con miembros KO; en mapas 1-3 evitar old-guy y escupefuego seguidos.

- Fuego-D78 (4-dic): DERROTA vs Campeon Alder (Teselia) a Nv82 con Tepig aurora (7345) y Torchic aurora -> perdidas. El Alto Mando no cura: priorizar reliquias de curacion/aguante y multiplicadores del rasgo Fuego antes de la liga.

- Fuego-D79 (4-dic): DERROTA vs Campeona Diantha (Kalos) a Nv80 con Numel aurora (7355). ERROR: un bucle go+flee en nodos ? huyo de un Darmanitan AURORA (Darumaka faltante). Nunca encadenar flee a ciegas en nodos ?/grass: leer si es Aurora y si falta en known_aurora.

- D80: tras aviso LOW HP, NO encadenar más nodos (los ? pueden ser entrenadores). Ir directo al Centro o parar a evaluar.

- Centro (César, D81): ir al Centro SOLO antes del Alto Mando si el equipo puede no llegar al 100%, o si el equipo está mal de salud. Con el equipo sano, no gastar nodo en Centro: ir a entrenador/objeto.
- D82 VICTORIA (Liga de Johto) con Torchic aurora (intento 7552). Ruta sin Centros con equipo sano -> Nv80+ en la Liga y llegada al Campeón con todo el equipo. Dos megas: Charizard Y + Blaziken.
- D83: hui de un nodo de captura con Arcanine AURORA (linea Growlithe, falta) y Pansear aurora por encadenar listar+huir. REGLA: en nodos pokeball usar ballchk.sh flee (no huye si hay aurora); revisar siempre las auroras de nodos intermedios contra la lista de faltantes.
- D83 VICTORIA con Numel aurora (intento 7648). Liga entera al 100% de PS con Lente Recia + Gafas Especiales + Cascabel Alivio.
- D85: derrota ante Campeón Roca/Agua (Aerodactyl, Gyarados, Tyranitar...) con equipo solo Fuego. Llevar Camerupt/Volcanion o similar como cobertura.
- D86: derrota ante Campeón con Nv73-77. Las victorias (D82, D83) fueron con Nv84-89: en mapas 7-9 priorizar entrenadores para llegar a Nv85+.
- D88 VICTORIA (Liga de Teselia) con Tepig aurora (intento 8101). Sin pasar por Centros, solo entrenadores en mapas 6-9 -> Nv80-93. Metronomo en Emboar (Fuego/Lucha) da cobertura Lucha. Faltan: Growlithe, Darumaka, Heatmor.
- D89: derrota en mapa 2 ante Comefuegos (Vulpix Nv16) con Growlithe aurora y equipo Nv13. Con equipo pequeño en mapa 2, ir nodo a nodo revisando PS (no encadenar 3 entrenadores).
- D90: derrota en mapa 2 por combate salvaje forzado (Rotom Nv20) en nodo ?, equipo de 3 Nv17. Con 3 Pokemon en mapa 2 llevar un 4o miembro y mirar PS tras cada nodo ? (no encadenar).
- D91: derrota en mapa 2 por Druddigon salvaje Nv15 en nodo de hierba (equipo Nv10). REGLA: no usar go.js con salida oculta; todos los nodos por route.sh para ver combates y PS. En mapa 2 evitar hierba/? si hay alternativa de entrenador/objeto.
- D92 VICTORIA (Liga de Kalos) con Growlithe aurora (intento 8374). Equipo de 4 en mapa 2, 6 en mapa 4, todos los nodos por route.sh, sin Centros -> Nv100+ en la Liga. Blaziken (Metronomo + A Bocajarro) de lider vs Agua/Roca. Faltan: Darumaka, Heatmor.
- D93 VICTORIA (Liga de Hoenn) con Darumaka aurora (intento 8559). Legendarios Ho-Oh y Heatran sustituyen a los mas flojos; Mega Houndoom como segunda Mega. Falta solo Heatmor.
- D94 VICTORIA (Liga de Kalos) con Heatmor aurora (intento 9012). MISION FUEGO COMPLETADA: todas las auroras de Fuego del primer nodo guardadas (Vulpix, Ponyta, Slugma, Magby, Torchic, Numel, Tepig, Growlithe, Darumaka, Heatmor).

**Agua / Kyogre Primigenio (César 2026-12-05)**
- Meta: Kyogre Primigenio = 50 victorias con Kyogre MVP (Verdugo). Estado inicial: 1/50.
- Desafío diario Mono-Agua con Kyogre de inicial + reliquia Gema Agua (opciones: Agua Fresca, Gema Agua, Perla Grande). Scripts: startwater.sh, waterloop.sh.
- Primer nodo: aurora NUEVA siempre hasta completar las auroras de Agua no legendarias; luego 20 intentos de aurora nueva y después cualquier shiny/aurora.
- Auroras de Agua que faltan (PC 5-dic): Alomomola, Barboach, Basculin, Buizel, Clamperl, Corphish, Feebas, Finneon, Lapras, Luvdisc, Magikarp, Mudkip, Panpour, Piplup, Poliwag, Qwilfish, Remoraid, Seel, Shellder, Shellos, Spheal, Squirtle, Wailmer, Wooper.
- Kyogre siempre delante con los objetos de daño para que sea el Verdugo.
- Agua-A1 (5-dic): VICTORIA (Kalos), Kyogre Verdugo -> Primigenio 2/50. Luvdisc aurora (intento 9032). Receta: MT+tutor Origin Pulse temprano, Agua Mistica, no dar objetos de dano a los demas, Incienso Roca + Nerviosfera + Lente Recia. Ludicolo delante solo vs jefe Agua (Kyogre rival).
- Agua-A2 (2026-12-05): victoria, Lapras aurora (9127 intentos), Kyogre Verdugo → Primigenio 3/50. Contra el rival Kyogre del mapa 8, Lanturn delante.
- Agua-A3 (2026-12-05): derrota ante el Campeón Alder (dragones/Reshiram Nv135-140). Buizel aurora perdido. Coger Brazal Recio/daño y llevar cobertura Hielo/Eléctrico.
- Agua-A4 (2026-12-05): derrota en el Alto Mando 2 con Nv75. Poliwag aurora perdido. Con nivel bajo se pierde: hacer más combates contra entrenadores; no darle Cola Plúmbea a Kyogre.
- Agua-A5 (2026-12-05): derrota en el Alto Mando 3 con Nv96. Basculin aurora perdido. Priorizar Incienso Acua/Marino y curación (Tubérculo + Baya Zidra), como en A2.
- Agua-A6 (2026-12-05): derrota en el Alto Mando 3 (Acero) con Nv85. Clamperl aurora perdido. El HP se arrastra entre combates del Alto Mando: priorizar curación y nivel (Nv90+).
- Agua-A7 (2026-12-05): victoria jugando el Alto Mando con César. Corphish + Barboach aurora. Kyogre Primigenio 4/50. Clave: Nv95+, cobertura Hielo/Eléctrico/Tierra y cambiar el orden en cada combate del Alto Mando.
- César (2026-12-05, tras A7): seguir solo sin detenerse. Ir al Centro solo si hace falta. Priorizar reliquias de Agua (Incienso Acua/Marino, Hidrostal Z, Porcehelado, Agua Fresca, Perla Grande, Roca Lluvia…). Excepción: si llego al Alto Mando con un Blastoise aurora (Squirtle aurora evolucionado), PARAR y esperar a César para jugarlo juntos. Solo en ese caso.
- Agua-A8 (2026-12-05): victoria aplastante (equipo al 100% en todo el Alto Mando). Shellos aurora. Kyogre Primigenio 5/50. Receta: Tubérculo + Baya Zidra + Tabla Linfa + Hidrostal Z + Brazal Firme; Huevo Suerte en Kyogre hasta la Liga y luego Agua Mística.
- Agua-A9 (2026-12-05): derrota ante Cynthia (Nv135-140 vs Kyogre Nv112). Wooper aurora perdido. Faltó curación (Baya Zidra/Tabla Linfa) y el Agua Mística no llegó a equiparse.
- Agua-A10 (2026-12-05): victoria, Kyogre MVP (138 KO). Kyogre Primigenio 6/50. Buizel aurora guardado. Piplup aurora PERDIDO: lo solté ya evolucionado a Empoleon. Regla: antes de soltar, comprobar que no sea aurora.
- Agua-A11 (2026-12-05): derrota en el Alto Mando 4/5 (Drake). Feebas aurora perdido. Sin reliquias de curación el equipo no aguanta; priorizar curación.
- Agua-A12 (2026-12-05): victoria, Kyogre MVP (110 KO). Kyogre Primigenio 7/50. Basculin aurora guardado. Combo de curación: Zumo de Baya + Gafas Especiales + Baya Aslac + Tabla Linfa + Incienso Marino.
- Agua-A13 (2026-12-05): derrota ante el Campeón Blue (Nv135-140 vs Kyogre Nv102). Wailmer aurora perdido. Faltó nivel (sin Huevo Suerte) y un Tierra contra Zapdos.
- Agua-A14 (2026-12-05): derrota ante Cynthia (Kyogre Nv93). Clamperl aurora perdido. Falta nivel; en los mapas 7-9 priorizar entrenadores.
- Agua-A15 (2026-12-05): derrota ante Cynthia (Kyogre Nv96). Alomomola + Seel aurora perdidos. Patrón: con Kyogre por debajo de Nv100 y sin Brazal Firme, el Alto Mando nos deja sin PS para la Campeona.
- Agua-A16: VICTORIA. Aurora Alomomola guardada. Kyogre Verdugo (8/50). Curación por turno (Tubérculo, Raíz Grande, Restos) clave.
- Agua-A17: DERROTA ante Diantha (Xerneas Nv140). Aurora Poliwag perdida. Kyogre Nv91 al entrar en liga: falta nivel.
- Agua-A18: VICTORIA. Aurora Clamperl guardada. Kyogre Verdugo (9/50), Nv96 en liga gracias a Huevo Suerte temprano.
- Agua-A19: VICTORIA. Aurora Feebas guardada. Kyogre Verdugo (10/50). Sinergia bajadas+curación (Baya Enigma, Tabla Linfa, Tubérculo, Banda Atadura).
- Agua-A20: DERROTA ante Blue (Nv140). Aurora Poliwag perdida otra vez. Kyogre Nv79 en liga: insuficiente.
- Agua-A21: DERROTA ante Drasna (Alto Mando Dragón). Aurora Piplup perdida. Sin Hada para Dragón.
- Agua-A22: VICTORIA. Aurora Spheal guardada. Kyogre Verdugo (11/50). Hielo para Dragón + Zumo de Baya/Servicio Raro/Gafas Especiales.
- Agua-A23: DERROTA en mapa 7 (Barry Nv90). Aurora Piplup perdida. Equipo Nv68-71, sin Huevo Suerte.
- Agua-A24: VICTORIA. Auroras Wooper y Mudkip guardadas. Kyogre Verdugo (12/50). Palkia legendario + Hidrostal Z/Geostal Z/Porcehelado/Roca Lluvia.
- Agua-A25: VICTORIA. Aurora Panpour guardada. Kyogre Verdugo (13/50). Huevo Suerte temprano, Kyogre Nv93 en Liga Kalos; Roca Suave + Banda Atadura.
- Agua-A26: VICTORIA. Aurora Remoraid guardada. Kyogre Verdugo (14/50). Liga Teselia con Kyogre Nv79; Roca Suave + Banda Atadura + Hidrostal Z.
- Agua-A27: VICTORIA. Aurora Qwilfish guardada. Kyogre Verdugo (15/50). Liga Johto con Kyogre Nv91; Brazal Firme + Perla Grande + Hidrostal Z + Porcehelado.
- Agua-A28: DERROTA ante Norman (mapa 5). Aurora Seel perdida. Kyogre Nv32 sin Caramelos, ruta sin Centro tras LOW HP.
- Agua-A29: DERROTA ante Científico Nv52 (mapa 5). Aurora Seel perdida. Equipo Nv33 sin Huevo Suerte; no encadenar entrenadores en mapa 5 con equipo bajo.
- Agua-A30: DERROTA ante Campeón Steven (Hoenn). Aurora Poliwag perdida. Kyogre Nv78 al entrar; sin Caramelos ni Roca Suave/Banda Atadura.
- Agua-A31: DERROTA ante Chuck (mapa 3). Aurora Poliwag perdida. Equipo Nv15: rutas sin entrenadores ni tutor; equilibrar exp en mapas 1-3.
- Agua-A32: VICTORIA, Kyogre Verdugo Nv116 (16/50). Aurora Poliwag guardada; aurora Seel perdida al liberar Dewgong (no liberar la aurora del primer nodo). Ruta con entrenadores en cada mapa.
- Gym-A33 (diario rotó a Eléctrico, Gimnasios normal): DERROTA ante el Campeón Lance (Dragón Nv140). Alto Mando 4/4 ganado; Kyogre Nv90. Aurora Petilil perdida. Falta nivel/Huevo Suerte y respuesta a Dragón.
- Planta-P1 (nueva misión: todas las auroras Planta, Treecko): DERROTA en mapa 2 ante Cazabichos (Pinsir). Aurora Bellsprout perdida. Evitar Bicho/Fuego con poca vida.
- Planta-P2: DERROTA en mapa 2 ante Caballero (old-guy, Aipom Nv17) con equipo Nv11. Aurora Budew perdida. Subir nivel en mapa 1 y evitar old-guy con equipo bajo.
- Planta-P3: DERROTA ante Bugsy (Bicho) en mapa 2 con 3 miembros Nv18. Aurora Petilil perdida. Llegar con 4 y Nv20+, Planta/Veneno o Acero.
- Planta-P4: DERROTA en mapa 1 ante Policía (equipo Nv8). Aurora Cacnea perdida. Evitar policeman/ace-trainer al principio.
- Planta-P5: DERROTA ante Lysandre (mapa 8, Nv102-106) con equipo Nv66-71. Mejor partida Planta: Mega Sceptile, Virizion, Disco Planta+Raíz Grande+Baya Zidra. Falta nivel para mapa 8.
- Planta-P6: DERROTA ante Bugsy (mapa 2) con 5 miembros Nv18-19. Aurora Chespin perdida. Bugsy necesita Nv25+.
- Planta-P7: DERROTA en mapa 2 (Croagunk salvaje Nv15) con equipo Nv9. Aurora Cacnea perdida. Mapa 1: entrenadores/hierba, no capturas.
- Planta-P8: DERROTA en mapa 3 ante Durant salvaje Nv25 (hierba). Aurora Cherubi perdida. Evitar hierba al empezar un mapa; preferir excursionista/pescador.
- Planta-P9: DERROTA en mapa 2 (Entrenador Guay en nodo ?) tras hierba que dejó KO a Treecko. Aurora Chikorita perdida. Rutas de un nodo cada vez en mapa 2.
- Planta-P10: DERROTA ante Misty (mapa 1) con 2 miembros Nv7: ruta sin combates. Aurora Pansage perdida.
- Planta-P11: DERROTA en mapa 2 ante Yanma salvaje Nv18 (hierba). Aurora Chespin perdida. Evitar hierba desde el mapa 2.
- Planta-P12: DERROTA en jefe del mapa 4 (Blaine, Fuego Nv40-42) con equipo Nv27-31. Aurora Bulbasaur perdida. Llegar al mapa 4 con más nivel.
- Planta-P13: DERROTA en jefe del mapa 2 (Whitney, Miltank Nv18) con equipo Nv13-19; Miltank quedó intacto. Aurora Cacnea perdida.
- Planta-P14: DERROTA en hierba del mapa 2 (Braixen salvaje Nv21) con 6 miembros Nv13. Regla firme: NO hierba desde el mapa 2; no llenar el equipo a 6 tan pronto (reparte exp).
- Planta-P15: DERROTA ante Whitney (mapa 2) con equipo Nv13-15; Miltank a 6 PS. Auroras Carnivine y Budew perdidas.
- Planta-P16: DERROTA ante Cazabichos (Volbeat Nv16) en mapa 2. Aurora Sunkern perdida. Nunca Cazabichos; no saltar Centro con debilitados.
- Planta-P17: DERROTA ante Team Rocket (Grimer Nv17, Veneno) en mapa 2 con 4 miembros Nv15 al 100%. Auroras Pansage y Snover perdidas. Evitar Rocket/Cazabichos/Escupefuegos/Hierba en mapa 2.
- Planta-P18: DERROTA ante Bugsy (mapa 2) con 4 miembros Nv23 (Butterfree quedó a 40/51). Aurora Skiddo perdida.
- Planta-P19: DERROTA ante Grant (mapa 2, Amaura Nv18-19) con equipo Nv11-14. Auroras Bellsprout y Cacnea perdidas.
- Planta-P20: DERROTA en jefe del mapa 5 (Clair, dragones Nv55-58) con equipo Nv36-38 (Mega Sceptile). Aurora Maractus perdida. Hace falta mucha más exp en mapas 3-5.
- Planta-P21: DERROTA ante Valerie (mapa 6, Hada Nv70-73) con equipo Nv53-56; solo quedó Togekiss. Aurora Bellsprout perdida. Ancianos/montañeros dan mucha exp.
- Planta-P22: DERROTA ante Team Rocket (Roselia Nv18) en mapa 2 con 3 miembros Nv15. Aurora Sunkern perdida.
- Planta-P23: DERROTA ante anciano (Zangoose Nv16) en mapa 2 con 4 miembros Nv13. Aurora Chespin perdida.
- Planta-P24: DERROTA ante Larvesta salvaje Nv5 en hierba del mapa 1 (equipo Nv7). Aurora Cacnea perdida. La hierba da poca exp y puede traer Bicho/Fuego: preferir entrenadores.
- Planta-P25: DERROTA ante Escupefuegos del mapa 4 (Magmortar/Arcanine Nv40) forzado por la ruta, equipo Nv29-33. Aurora Carnivine perdida. Planificar la ruta completa evitando ramas que obliguen a Escupefuegos.
- Planta-P26: DERROTA ante Janine (mapa 2, Veneno Nv18-19) con equipo Nv14. Aurora Tangela perdida.
- P27: Chikorita aurora llegó a mapa 6; ganó jefe Psíquico m5; perdió vs Team Rocket Nv61 en m6. Con desventaja de ~20 niveles, evitar trainers opcionales en m6.
- P28: Tangela aurora; perdió vs Cazabichos (Butterfree Nv17) en m2. REGLA: nunca elegir bug-catcher con equipo planta.
- P29: Cacnea aurora; ganó Grant m2; perdió vs Team Rocket Nv26 (Veneno) en m3 con equipo Nv14. REGLA: Team Rocket ≈ +12 niveles y Veneno, evitarlo.
- P30: Snover aurora; perdió vs Oddish salvaje Nv17 en hierba m2 (equipo Nv12). Evitar hierba en m2.
- P31: Pansage aurora (Simisage con Piedra Lunar); ganó m1 y Grant m2; perdió vs Morty (3 Haunter Nv28-30) en m3 con Nv23, por un Haunter.
- P32: Petilil aurora; perdió en m1 vs Entrenador Guay (Heracross) con solo 2 Pokémon. Tener 3 antes de entrenadores en m1.
- P33: Chikorita aurora (Bayleef con Piedra Lunar); perdió vs Stunky salvaje Nv16 en hierba m2 (forzada) con equipo Nv10 de 3.
- P34: Tangela aurora; ganó m1 (Agua); en m2 hierba + ? (combate) desgastaron y perdió vs Tangela salvaje Nv20.
- P35: Snover aurora (Abomasnow con Piedra Lunar); ganó m1; perdió vs Científico (Grimer Nv20) en m2 con Nv13. Evitar científicos (Veneno).
- P36: Chespin aurora; ganó m1 y Grant m2 (equipo 6, Nv20); perdió vs Jasmine (Acero) m3 por poco. Hierba en m3 desgasta mucho.
- P37: Petilil aurora (Lilligant); 3 entrenadores en m2 con éxito; Bugsy (Bicho) barrió al equipo Nv19 sin apenas daño.
- P38: Cacnea aurora (Cacturne); Bugsy m2 de nuevo; Tropius+Metrónomo no bastó a Nv15.
- P39: Cacnea aurora; ganó m1; perdió vs viejo (Tauros Nv17) en m2 con equipo Nv12.
- P40: Pansage aurora; ganó m1; perdió vs Janine (Veneno) m2 con Nv15. Jefes m2 Bicho/Veneno = muro.
- P41: Pansage aurora; ganó m1; perdió vs Whitney m2 (Nv16, equipo 4).
- P42: Budew aurora (Roselia); ganó m1-m3; perdió en m4 vs Entrenador Guay (Heracross Nv38) en un ?.
- P43: Chikorita aurora; 6 Pokémon Nv20-21 y aún así perdió vs Bugsy m2. Bugsy ≈ imbatible en mono-planta.
- P44: Skiddo aurora; ganó m1 (Agua) con 2 Pokémon; perdió vs montañero (Gligar Nv18) en m2 con equipo Nv8-13.
- REGLA (César, 7-dic): el juego se centra en como máximo 3 Pokémon del equipo, no en los 6. Caramelo Raro SIEMPRE al Pokémon principal (el carry), nunca a los de nivel bajo. Objetos y orden de combate también para los 3 principales. Ruta con el máximo de entrenadores posible.
- REGLA (7-dic): NUNCA dejar una pantalla de elección (reliquia, Catálogo Rotom, objeto) abierta esperando a César: si el navegador/contenedor cae, al recargar la elección se pierde (se perdió Abono Brote del Catálogo Rotom). Pedir la decisión completa ANTES de coger algo que abre otra elección; si hay una elección pendiente y cae el navegador, avisar antes de recargar.
- REGLA (César, recordada 7-dic): en TODOS los nodos de captura (Pokéball, hierba con captura, ?), si no sale shiny ni aurora, refrescar (reroll) las cartas antes de elegir. No refrescar encima de un shiny/aurora. No usar NOREROLL en capturas.

## Regla (7-dic, partida conjunta Bulbasaur aurora): no dar información sin verificar
- El panel de ficha muestra textos sueltos de otros elementos (p. ej. "Objeto | Metrónomo" aparece aunque el Pokémon no lo lleve). Verificar objetos equipados leyendo los iconos de cada `.team-slot` (alt/title de las imágenes), nunca deducirlos del texto del panel.
- Si un dato no está claro, decir "no lo sé / lo compruebo" en vez de afirmarlo.
- (7-dic) Si una orden de ruta con varios pasos es ambigua (p. ej. a qué nodo se refiere "pon primero a X"), preguntar ANTES de empezar. Error real: "pones primero a mega sceptile montañero" se aplicó a los cazabichos → Sceptile y Abomasnow debilitados.
- Avisar a César en cuanto un Pokémon se debilite durante una ruta, antes de seguir.
- Al ganar a un jefe (que no sea Alto Mando) el equipo se cura entero. Comprobar PS con las barras .hp-bar-fill del mapa antes de afirmar que alguien está debilitado.

## P45 (7-dic, conjunta con César, Bulbasaur aurora): derrota contra la Campeona Diantha
- Llegamos a la Liga de Kalos: ganamos Alto Mando 1-4, perdimos con Diantha (Nv135-140) con equipo Nv94-106. Puntuación 1015.
- En el Alto Mando no hay curación entre combates; las bajas se arrastran.

## Lección P46 (Bulbasaur aurora, derrota en mapa 3)
- NUNCA entrar en un combate de entrenador (Team Rocket, etc.) con el líder por debajo del ~50% de PS: reordenar antes para poner delante a un Pokémon sano y sin daño.
- Tras un combate con bajas, no meterse en hierba con 1 solo Pokémon vivo si hay alternativa; priorizar rutas con Centro Pokémon justo después de los Team Rocket.

## Lección P48-P49 (Mono-Planta, mapa 2)
- En el mapa 2 los Pokémon salvajes de la hierba son Nv16 y el equipo llega a Nv10-12: dos derrotas seguidas (Sigilyph, Pinsir). EVITAR la hierba al principio del mapa 2; preferir entrenadores, objetos, capturas y ? hasta tener ventaja de nivel.
- P51: en el mapa 2 del diario Mono-Planta todas las rutas pasaban por hierba; Farfetch'd Nv17 (Volador) barrió al equipo Nv13. Antes de esa hierba, el líder debe llegar a ~Nv16 o más y llevar un movimiento que no sea Planta si hay tutor.
- P52 (mejor Mono-Planta, mapa 5): ruta sin hierba en el mapa 2 funcionó. Intercambiar Pokémon debilitados en nodos de intercambio (vuelven +3 niveles y con PS llenos). En el mapa 5 el Team Rocket es Nv52 contra equipo Nv24-29: evitarlo. Mirar siempre las cartas antes de rerollear (rr3.sh ya conserva shiny/aurora).
- P53 (Mono-Lucha, Heracross): no mejorar nunca el movimiento de Mega Heracross (pega 3 veces con el inicial). Primer nodo: refrescar hasta aurora nuevo; resto de capturas: si no hay aurora nuevo, refrescar los 3 y elegir aurora > shiny > normal (César, 9-dic). El Alto Mando del mapa 9 son 5 combates seguidos sin curar (Nv106-116+).

- (P60) Los nodos 'old-guy' (Caballero) son combates duros (~+9 niveles, Staraptor/Porygon-Z). No entrar con el MVP bajo de PS ni sin margen de nivel; preferir hierba/entrenadores normales antes del Centro.
- (P60) cap.sh solo detecta aurora nuevo en la primera lectura: tras refrescar, revisar si alguna carta aurora no tiene 'Ya está en tu PC' (Machop y Hitmonchan aurora eran nuevos).

## Reglas de César para el diario Mono-Lucha (9-dic)
- No ir nunca a por nodos legendarios. Si la ruta obliga a pasar por uno, capturar solo si hay hueco libre en el equipo o si el legendario es shiny/aurora; si el equipo está lleno, no capturar.
- No capturar el tercer Pokémon hasta el mapa 3, salvo que sea obligatorio. Excepción: si es shiny o aurora, sí se captura.
- Primer nodo: refrescar siempre hasta conseguir un aurora nuevo.

## Regla primigenios (César, 13-dic)
Se aplica cuando César diga "Regla primigenios" e indique un Pokémon:
- Jugar con el Pokémon que indique César y ganar el máximo de partidas posibles.
- Primer nodo: 20 intentos de aurora nuevo; si no sale, el siguiente aurora o shiny que salga.
- No capturar más Pokémon hasta el mapa 4.
- Procurar tener el equipo lleno de auroras o shinys; si no salen en los nodos de captura, capturar alguno aunque no lo sea.
- Centrarse en subir de nivel, priorizando siempre llegar al Alto Mando con el máximo nivel posible.
- Activar el despertador (tarea programada) cada 2 horas.
- Aclaraciones (César, 13-dic):
  - Mapas 1-3: sí capturar shiny o aurora; normales nunca antes del mapa 4.
  - Modo de juego: César lo indica cada vez junto con el Pokémon.
  - Legendarios solo con Resonancia o reliquias similares.
  - No buscar objetos en general. Excepción: si el inicial no tiene megapiedra y vamos bien de nivel, buscar un par de objetos y darle el que mejor le venga (preferible Campana Concha, Restos o uno que potencie su ataque un 40%).
  - Si el inicial es legendario o mega, va primero hasta el Alto Mando casi siempre. Si un combate parece un suicidio, cambiarlo por otro, salvo que sea un jefe de mapa y sea seguro que gana.
  - El despertador de 2 h se actualiza cuando César indique el Pokémon.
  - Todas las demás reglas anteriores de partida quedan ANULADAS mientras se aplique la Regla primigenios, salvo que se acuerde lo contrario.
- Ajustes aprobados por César (13-dic, "ajusta todo lo que necesites para ganar"):
  - En los nodos de captura, si no hay shiny/aurora, refrescar (volver a tirar) antes de decidir; rellenar con normales solo tras refrescar.
  - Se pueden capturar normales de tipo Hada o Lucha (Ralts, Kirlia, Gardevoir, Gallade, Mr. Mime, Mime Jr., Meditite, Medicham, Hatenna…) en cualquier mapa, también antes del mapa 4, si hay hueco.
  - Ante jefes y Liga, reordenar el equipo según el rival: contra Siniestro/Bicho delante Hada o Lucha; contra Fantasma un Normal (inmune) o Hada; contra Acero un Lucha o Fuego; si no, Mewtwo delante.
  - Mewtwo sin megapiedra: los nodos de objeto suman un poco en los mapas 2-6 para buscar Campana Concha o Restos.
- (César 13-dic) Prioridad máxima: subir de nivel; objetivo llegar al Alto Mando con Nv90+. Ruta: entrenadores (montañero, Team Rocket, científico, policía, cazabichos) con peso alto; Comefuegos y Caballeros también desde el mapa 5; hierba poco (≈+1 nivel frente a ≈+2 de un entrenador); Pokéball solo mientras haya hueco en el equipo. Reliquias: Repartir Exp y Huevo Suerte primero.
- (César 13-dic, tras 2 victorias en 20) Tres cambios aprobados: (1) coger Caramelo Raro y dárselo a Mewtwo; (2) equipar a Mewtwo cualquier objeto de ataque o curación (Campana Concha, Restos, Vidasfera, Gafas Elegidas/Especiales, Cuchara Torcida, Incienso Raro, Cinta Experto, Lente Zoom, Periscopio…); nodos de objeto con algo más de peso en mapas 2-8; (3) reservar siempre un hueco para un Hada/Lucha (Gardevoir, Mr. Mime, Medicham…) aunque sea normal, liberando un shiny poco útil si hace falta (nunca un aurora).

## Misión Heracross (César, 14-dic)
- Desafío diario Mono-Bicho con Heracross (regla primigenios). Primera reliquia siempre **Cinto Recio**; si no aparece, reiniciar la elección hasta que salga.
- Heracross: gracias a su mega, su ataque debe quedarse en nivel 1 → **nunca MT ni tutor de movimientos** a Heracross. No se le equipan objetos (lleva la megapiedra).
- Objetivo: auroras de los Pokémon Bicho que faltan (no legendarios): Burmy, Mothim, Grubbin, Charjabug, Vikavolt, Cutiefly, Ribombee, Dewpider, Araquanid, Wimpod, Golisopod. Genesect, Buzzwole y Pheromosa solo cuentan si aparecen.
- Buscar en el primer nodo (reiniciando) hasta que salga un aurora objetivo; al salir, capturarlo y jugar la partida para ganarla.
- Si se llevan 5000 primeros nodos seguidos sin ver ningún objetivo (aunque sea normal), fin de la misión. (Comprobado el 14-dic: Grubbin, Cutiefly, Dewpider y Wimpod sí salen en el primer nodo.)
- Al conseguirlos todos o terminar por el límite: desafío semanal con Mega-Mewtwo, regla primigenios, partidas hasta nueva orden.

## Diancie (César, 15-dic)
- Diario Mono-Roca con Diancie, regla primigenios. Sin megapiedra desbloqueada → puede buscar un par de objetos.
- Ajuste aprobado: desde el mapa 2 se capturan también Pokémon Roca normales para rellenar el equipo (había derrotas tempranas en mapas 2-3 con 2-3 Pokémon). Revertido el 15-dic tras 0/7 victorias con el ajuste (antes 6/20): se vuelve a rellenar desde el mapa 4.
- (César, 15-dic) Los auroras que importan son los del **PC**, no los de la Pokédex. La búsqueda del primer nodo considera "aurora nuevo" a la especie que no está como aurora en el PC (los auroras solo se guardan en el PC al ganar la partida).

## Mono-Fantasma con Sableye (César 2026-12-16)
- Diario Mono-Fantasma con Sableye (aurora) y regla primigenios hasta desbloquear Mega-Sableye (1 victoria MVP).
- Después: jugar con quien sea para conseguir los auroras Fantasma que faltan en el PC (Misdreavus, Sandygast, Mimikyu, Dhelmise). Solo cuentan si se gana la partida.
- PROHIBIDO usar la Ficha Mega bajo ningún concepto (César 16-dic). No volver a proponerlo.
- 16-dic tras 0/44: César pide mucho más nivel para Sableye (sin MVP de Sableye no vale). Cambios: rellenar equipo desde mapa 2 (autorizado), objeto de Sableye reservado para Huevo Suerte hasta mapa 5, Caramelos Raros a Sableye, rutas mapas 1-2 con más hierba/Centro.
- ★ 16-dic: MEGA-SABLEYE DESBLOQUEADA en Fantasma-Sableye-55 (victoria vs Diantha, Sableye Verdugo 54.841 daño, Nv107; 1/55). Claves: Teralito Siniestro inicial (reroll), relleno desde mapa 2, Caramelos a Sableye. Sandygast aurora al PC.
- Fase 2: seguir con Mega-Sableye (lidera, lleva la megapiedra) buscando Misdreavus, Mimikyu y Dhelmise aurora en el primer nodo.
- 16-dic: Fantasma-Sableye-62 VICTORIA vs Cynthia con Mega-Sableye (Verdugo). Misdreavus aurora al PC. Faltan Mimikyu y Dhelmise.
- 16-dic noche: Mega-Gengar (Gastly) con NEWONLY (primer nodo solo aurora nuevo). Gastly-1: Dhelmise aurora, derrota vs Archie m8. Diario 17-dic = Mono-Dragón: parado a la espera de César.
- 17-dic: César: diario Mono-Dragón con Rayquaza (primigenios) hasta Mega-Rayquaza (31/50 MVP al empezar); después Latias (Mega-Latias 12/50). Reliquias iniciales Dragón: Cráneo Dragón, Gema Dragón, Disco Volador.
- 17-dic: Dragon-Rayquaza-6 VICTORIA (Diantha). Auroras al PC: Jangmo-o (primer nodo) y Turtonator (shiny-screen mapa 8). Mega-Rayquaza 34/50.
- 17-dic: Dragon-Rayquaza-40 VICTORIA (Alder). Hydreigon aurora al PC (shiny-screen). Mega-Rayquaza 40/50 (victorias 37, 38, 40).
- 17-dic: Dragon-Rayquaza-41 VICTORIA (Diantha). Hakamo-o aurora al PC (shiny-screen). Mega-Rayquaza 41/50.
- 17-dic 13:00 REFRESCO: PC 386 cartas (326/347 líneas), 261 líneas aurora; Pokédex 767/809, shiny 727, aurora 641. Mega-Rayquaza 45/50 confirmado en el juego (Mega-Latias 12/50). Líneas nuevas en PC: Turtonator y Jangmo-o (aurora), Dhelmise, Nihilego, Kartana (normal).
- CORRECCIÓN: el PC guarda LÍNEAS (forma base). Hydreigon (línea Deino) y Hakamo-o (línea Jangmo-o) NO fueron auroras nuevos en el PC (ya lo eran); solo nuevos en la Pokédex. Desde ahora dgloop lee el PC real tras cada victoria (herramientas/pcaur.sh).
- Dragón no legendario sin aurora en el PC: solo Drampa. Fantasma: Mimikyu y Dhelmise.
- 17-dic: Dragon-Rayquaza-64 VICTORIA (Lance). Drampa aurora al PC (confirmado leyendo el PC: 262 líneas aurora). Completados todos los auroras Dragón no legendarios del PC. Mega-Rayquaza 48/50.
- 17-dic 20:24: Dragon-Rayquaza-71 VICTORIA (Lance). MEGA-RAYQUAZA DESBLOQUEADA (50/50). Rayquaza: 19 victorias en 71 partidas. Ahora Latias en el diario Mono-Dragón (Mega-Latias 12/50).
- 17-dic 22:15: parado por César tras Dragon-Latias-7 (VICTORIA vs Diantha). Latias: 2 victorias en 7 (Latias-4 y Latias-7). Mega-Latias 14/50. Despertador pausado.
- 18-dic 23:10 UTC REFRESCO (tras jugar César): dinero 231.845; PC 326/347 líneas, 262 aurora; Pokédex 767/809, shiny 727, aurora 642 (nuevo Carvanha aurora, ya aurora en PC). Megas 36/48, Fichas Mega 2 (PROHIBIDO usarlas). Mega-Salamence 8/10, Mega-Latias 14/50, Groudon Primigenio 41/50, Kyogre 16/50, Mega-Mewtwo Y 24/50, Mega-Diancie 24/50; 0/1: Swampert, Glalie, Sharpedo.
- 18-dic: diario = Mono-Siniestro. Misión César: jugar el diario hasta tener en aurora en el PC todas las líneas Siniestro. Faltan: Sneasel, Cacnea (Cacturne), Litten (Incineroar, Litten en PC shiny); legendarios Darkrai, Yveltal, Guzzlord (solo con Resonancia).
- 18-dic: César: jugar con Carvanha (Mega-Sharpedo). Ojo: tras cerrar y abrir sesión, la nube sigue mostrando Mega-Sharpedo 0/1, aunque César dice que ya está desbloqueada. Scripts sk*.sh. Siniestro-Carvanha-1: Sneasel aurora en el primer nodo.
- 18-dic: Siniestro-Carvanha-5 VICTORIA (Cynthia), Carvanha MVP (77.367 daño) -> Mega-Sharpedo DESBLOQUEADA en el juego. Sin aurora nuevo en el PC (Pawniard ya lo era).
- 18-dic: Siniestro-Carvanha-11 VICTORIA (Diantha, Sneasel aurora en la pantalla de shiny/aurora) y Siniestro-Carvanha-16 VICTORIA (Blue). Sneasel aurora CONFIRMADO en el PC (263 líneas aurora). Faltan Cacnea y Litten (más legendarios Darkrai, Yveltal, Guzzlord).
- 18-dic: César: no avanzar del primer nodo hasta tener un aurora nuevo (NEWONLY=1 en skrun.sh). Ojo: en Mono-Siniestro el primer nodo solo ha dado bases Siniestro que ya están en aurora en el PC; Cacnea y Litten no salen ahí.
- 18-dic 08:40: caza del primer nodo (NEWONLY) en Siniestro-Carvanha-42: ~1 h sin aurora nuevo. El primer nodo de Mono-Siniestro solo da 16 bases (Pawniard, Absol, Zorua, Sableye, Purrloin, Inkay, Murkrow, Scraggy, Vullaby, Poochyena, Sandile, Houndour, Spiritomb, Stunky, Sneasel, Deino), todas ya en aurora en el PC. Parado y despertador pausado; partida 42 a medias en el primer nodo. Esperando a César. Carvanha: 12 victorias en 41.
- 2026-12-19 (agente): Mono-Acero, primer nodo. En 291 refrescos solo salen 12 especies Acero: Magnemite, Honedge, Skarmory, Shieldon, Ferroseed, Aron, Mawile, Klink, Durant, Bronzor, Klefki y Pawniard. Todas tienen ya su aurora en el PC. Las líneas sin aurora (Piplup y Drilbur, cuya forma base no es Acero) no salen en el primer nodo. Por eso juego partidas normales sin NEWONLY y capturo los auroras que salgan en mapas posteriores (Empoleon, Excadrill).
- 2026-12-19: corrección. El primer nodo de Mono-Acero tiene 13 especies: las 12 anteriores más Togedemaru, que sale poco. Togedemaru no tiene aurora en el PC. César: "no pares hasta conseguir Togedemaru aurora". Caza con NEWONLY y TARGETS=Togedemaru.
- 2026-12-19: Acero-Beldum-31 ★ VICTORIA con Togedemaru aurora (primer nodo, tras unos 500 refrescos). AURORA PC NUEVO Togedemaru; el PC tiene ahora 264 líneas aurora. Ya están en el PC todos los auroras Acero no legendarios que salen en el primer nodo.
- 2026-12-19: Gym-Beldum-1 ★ VICTORIA. Desafío de Gimnasios, Medalla Cascada (Steven, Hoenn): primera victoria en este modo. Receta: Beldum, Energía Potenciadora, Gema Acero, Lente Recia, Repartir Exp, Polvo Metálico, Ekans aurora (primer nodo, PC nuevo). Prioridad de capturas Acero (FFRE) y FILLMAP=1.
- 2026-12-19: Medalla Trueno con Beldum: 4 derrotas seguidas en el mapa 1 (Misty, Viola, Paras salvaje). Beldum es muy flojo al principio sin el rasgo Acero del Mono-Acero. Cambio a Rayquaza, con prioridad de capturas de tipo Dragón.
- Reglas del Desafío de Gimnasios (acumulativas, una por medalla):
  - Roca: estándar.
  - Cascada: los entrenadores tienen rasgos de tipo.
  - Trueno: los salvajes tienen +3 niveles.
  - Arcoíris: los líderes tienen 2 shiny (cuentan doble para los rasgos).
  - Alma: Bola Férrea maldita (el primer Pokémon empieza cada combate con −2 de Velocidad).
  - Pantano: los rivales tienen +10 % de nivel.
  - Volcán: los entrenadores tienen +5 niveles más. Su primera victoria da 2 Fichas Mega; NO usarlas.
  - Tierra: tras el primer Campeón hay un segundo Campeón de otra región.
- 2026-12-19 Pantano: 18 derrotas con Rayquaza, la mayoría en los gimnasios 5-6. Rayquaza Nv40 contra el líder Nv61-64. Prueba: FILLMAP=4 (no rellenar el equipo hasta el mapa 4) para que la experiencia se concentre.
- 2026-12-19: Gym-Rayquaza-30 ★ VICTORIA: Medalla Pantano (Diantha, Kalos), con FILLMAP=4 (Rayquaza Nv81 al acabar el mapa 8). Cacnea aurora entra en el PC (269 líneas aurora).
- 2026-12-19 23:20 UTC REFRESCO (tras jugar César): dinero 293.195; PC 270 líneas aurora (nuevo Sigilyph aurora). Gimnasios en pausa (6/8: faltan Volcán y Tierra). Diario del 20-dic: Mono-Hada. Auroras Hada no legendarios que faltan en el PC: Cleffa, Snubbull, Azurill, Mime Jr., Flabébé, Mimikyu. Juego con Diancie (herramientas/hdrun.sh, FILLMAP=4, reliquias de la lista Roca/Hada).
- 2026-12-20: Mono-Hada con Diancie: victorias Hada-Diancie-8 (Comfey aurora al PC), -10 (Morelull) y -22 (Azurill); PC 273 líneas aurora. Faltan Cleffa, Snubbull, Mime Jr., Flabébé y Mimikyu (todos salen en el primer nodo). Hada-Diancie-24 se perdió por un reinicio del contenedor en la Liga: el resume (CONTID, START_MAP=9) da "no route" en la pantalla de orden de la Liga y al empezar la siguiente partida se descarta la guardada. Pendiente: reanudar a mano en la Liga.
- 2026-12-20 12:20 UTC: MISIÓN MONO-HADA CUMPLIDA. Victorias con Diancie: 8, 10, 22, 25, 27, 28, 32, 35 (de 35). Auroras nuevos en el PC: Comfey, Morelull, Azurill, Cleffa, Flabébé, Mime Jr., Snubbull, Mimikyu. Todas las líneas Hada no legendarias tienen aurora en el PC (solo faltan Xerneas y Diancie, legendarios). PC 278 líneas aurora. Mega-Diancie 32/50. Gimnasios en pausa (6/8).
- 2026-12-21: contenedor nuevo; se perdieron autorun.sh/playmap.sh/psicatch.js. Reconstruido el motor: herramientas/autoplay.js (juega toda la partida: ruta con plan.py, capturas shiny/aurora con reroll, tutor al inicial, reliquias con autorelic.py, orden y Liga), autorun.sh lo llama. Login: herramientas/login5.js (contraseña solo desde el transcript con getpw.py, nunca escrita). Juego en español (Ajustes).
- 2026-12-21: Diario Mono-Normal con Mega Kangaskhan + reliquia inicial Poké Muñeco. Auroras Normal no legendarios que faltan en el PC: Ditto, Teddiursa, Zangoose, Castform, Bidoof, Helioptile, Yungoos, Oranguru, Komala (todos salen en el primer nodo). Prueba del motor: derrota ante Blue (Campeón Kanto) con Kangaskhan Nv103.

- 21-dic: Mono-Normal con Mega Kangaskhan + Poké Muñeco. Nuevos auroras en el PC: Bidoof, Komala, Yungoos, Zangoose (PC 282). El diario rotó a Mono-Fuego ~23:00 UTC; sesión parada y despertador pausado. Faltan Normal: Ditto, Teddiursa, Castform, Helioptile, Oranguru, Stufful.

- 22-dic: Mono-Fuego con Mega Charizard Y (inicial Charmander), regla primigenios. Fuego sin aurora en el PC (no legendarios): Litten + líneas no capturadas. Scripts fmrun/fmloop/fmsession; login5 adaptado a la interfaz en español (campo Usuario).

- 22-dic: Mono-Fuego con Mega Charizard Y: victorias en Fuego-Charizard-1 (Salandit aurora) y -4 (Litten aurora); derrotas en -2 y -3. PC 284. Oricorio aurora no salió en ~17 h de caza (Oricorio sí aparece en el primer nodo). El diario rotó a Mono-Agua ~23:00 UTC; sesión parada y despertador pausado.

- 23-dic: Mono-Agua con Kyogre (regla primigenios; Kyogre Primigenio 16/50 MVP, no desbloqueado). PC 284 auroras. Agua sin aurora (no legendarios): Squirtle, Seel, Shellder, Magikarp, Wailmer, Piplup, Finneon. Scripts wmrun/wmloop/wmsession, megacount2.js genérico (env MEGA).

- 23-dic Mono-Agua (Kyogre) resumen: 15 partidas terminadas, 4 victorias (Agua-Kyogre-4, -7, -9, -13). Auroras nuevos en el PC: Pyukumuku, Finneon, Mareanie, Popplio. PC 288 auroras. Kyogre Primigenio 20/50 MVP. Agua-Kyogre-16 cazó ~5 h en el primer nodo sin aurora nuevo. Parado al rotar el diario a Mono-Eléctrico (~23:00 UTC); despertador pausado.

- 24-dic: Mono-Eléctrico con Mareep / Mega-Ampharos (regla primigenios; reliquia Teralito Eléctrico). PC 289 (Elekid nuevo, de César). Eléctrico sin aurora (no legendarios): Mareep, Electrike, Pachirisu, Blitzle, Emolga, Tynamo, Stunfisk, Helioptile. Scripts emrun/emloop/emsession.

## 24-dic — Resumen Mono-Eléctrico
- Mareep (Electrico-Ampharos 1-10): 1 victoria (→ Pachirisu aurora al PC). Raikou (1-15): 0. Magnemite (Electrico-Magnezone 1-30): 1 victoria (28, vs Alder → Mareep aurora al PC).
- PC: 291 auroras. Faltan Eléctrico (no legendarios): Electrike, Blitzle, Emolga, Tynamo, Stunfisk, Helioptile.
- Arreglos: autorelic traduce "X Speed"→Velocidad X (bucle infinito con bolsa llena); Polvo Estelar en prioridades; resume.js para reanudar desafío.
- Derrotas típicas: mapas 2-3 con 2 Pokémon (regla primigenios), mapa 8 Maxie/Archie (Tierra), mapa 9 Liga.
- 23:09 UTC: el diario rotó a Mono-Planta; parado y despertador pausado, a la espera de César.

## 25-dic — Mono-Planta con Bulbasaur (orden de César 24-dic 23:15 UTC)
- Jugar hasta tener todos los auroras de Planta en el PC. Scripts pmrun/pmloop/pmsession (ID Planta-Venusaur-N), TIPO=Planta, bloque Planta en autorelic.
- Comprobación BULBA-STOP de fullrun.sh solo con BULBASTOP=1 (Bulbasaur aurora ya está en el PC).
- 25-dic ~07:00 (César): "el fallo es que no subes suficiente de nivel y vas a los centros innecesariamente"; permiso para capturar más en este desafío, "pero gana". Cambios: Planta FILLMAP=1 (rellenar desde el mapa 1); plan.py (Planta/Eléctrico): Centro Pokémon según PS medios del equipo (<45% muy prioritario, <70% neutro, si no se evita; bonus pre-jefe solo con <60%), hierba 4, tutor 4.

- 25-dic 19:05 UTC: **VICTORIA Planta-Venusaur-27** (Campeón Steven, Liga de Hoenn, Nv106). Fomantis aurora al PC (total 292). Mejoras previas: reliquias defensivas en prioridad, autorelic lee de la pantalla las reliquias a sustituir.
- 25-dic 20:45 UTC: César ordena "Para todo". Parado en la caza del primer nodo de Planta-Venusaur-28. Balance Mono-Planta: 1 victoria (run 27, Fomantis aurora al PC, 292). Despertador pausado.

- 28-dic 00:10 UTC REFRESCO (tras jugar César; juego v3.12): dinero 312.930; PC 405 cartas, 293 líneas aurora (nuevo Makuhita aurora), 340 shiny. Mega-Gengar desbloqueado. Diario: Mono-Veneno.
- 28-dic: orden de César: Mono-Veneno con Mega-Gengar (Gastly/Haunter/Gengar) hasta tener todos los auroras; primer nodo: refrescar sin parar hasta aurora nuevo. Auroras Veneno (forma base) que faltan en el PC: Nidoran♀, Nidoran♂, Bellsprout, Budew/Roselia, Gulpin, Seviper. Herramientas: vmrun/vmloop/vmsession.sh (FILLMAP=1, ruta de nivel de Planta, reliquias Veneno).
- 28-dic 04:20 UTC FALLO CORREGIDO: known_aurora.json (lista que usa la caza NEWONLY) tenía 674 nombres (incluía auroras solo de la Pokédex), así que la caza saltaba auroras que NO están en el PC (Gulpin, Nidoran♀, Budew salieron en aurora y se refrescaron). Ahora known_aurora.json = known_pc_aurora.json (solo PC). Al fusionar tras un aurora nuevo: known_aurora = PC, no la unión con la lista vieja.
- 28-dic 05:40 UTC: **VICTORIA Veneno-Gengar-2** (Campeón Alder, Liga de Teselia, Nv119). Auroras nuevos al PC: Bellsprout (primer nodo) y Budew (capturado como Roselia). PC 295 auroras. Faltan Veneno: Nidoran♀, Nidoran♂, Gulpin, Seviper.
- 28-dic 05:15 UTC: **VICTORIA Veneno-Gengar-4** (Campeón Steven, Liga de Hoenn, Nv130). Gulpin aurora al PC (296). Faltan Veneno: Nidoran♀, Nidoran♂, Seviper.
- 28-dic 09:00 UTC: **VICTORIA Veneno-Gengar-9** (Campeón Steven, Liga de Hoenn, Nv130). Nidoran♂ aurora al PC (297). Faltan Veneno: Nidoran♀, Seviper.
- 28-dic 16:15 UTC: **VICTORIA Veneno-Gengar-15** (Campeona Diantha, Liga de Kalos, Nv125). Nidoran♀ aurora al PC (298). Falta Veneno (forma base): Seviper. relic.js: si no encuentra la reliquia a sustituir, cambia la de menor prioridad visible (nunca shiny ni mejores que la nueva).
- 28-dic 20:32 UTC: **VICTORIA Veneno-Gengar-19** (Campeón Steven, Nv107). Seviper aurora al PC (299). ✅ Todas las formas base Veneno tienen ya su aurora en el PC. Mono-Veneno completado: 5 victorias en 19 partidas; auroras nuevos al PC hoy: Bellsprout, Budew, Gulpin, Nidoran♂, Nidoran♀, Seviper. Parado y despertador pausado.

- 29-dic 00:30 UTC REFRESCO (tras jugar César; v3.12): dinero 321.350; PC 299 auroras (sin cambios). Diario: Mono-Tierra.
- 29-dic: orden de César: Mono-Tierra con Groudon, Regla primigenios. Auroras Tierra (forma base) que faltan en el PC: Drilbur, Stunfisk (y legendarios Groudon, Landorus, Zygarde). Herramientas tmrun/tmloop/tmsession.sh (NEWONLY, FILLMAP=1, ruta de nivel, reliquias Tierra + exp).
- 29-dic 00:48 UTC: **VICTORIA Tierra-Groudon-2** (Campeona Cynthia, Liga de Sinnoh, Nv113). Drilbur aurora al PC (300). Faltan Tierra (no legendarios): Stunfisk.
- 29-dic 03:42 UTC: **VICTORIA Tierra-Groudon-7** (Campeón Kukui, Liga de Alola, Nv119). Mudbray aurora al PC (301). Falta Tierra (no legendarios): Stunfisk. Mono-Tierra: 2 victorias en 7.
- 29-dic 05:24 UTC: **VICTORIA Tierra-Groudon-8** (Campeona Cynthia, Nv118). Stunfisk aurora al PC (302). ✅ Todas las especies del primer nodo Mono-Tierra tienen ya aurora en el PC (solo faltan legendarios Groudon/Landorus/Zygarde, que no salen en el primer nodo). Mono-Tierra: 3 victorias en 8; auroras nuevos: Drilbur, Mudbray, Stunfisk. Parado y despertador pausado.
- 29-dic 05:30 UTC: Groudon Primigenio 44/50 victorias MVP (faltan 6). Otros: Kyogre Primigenio 20/50, Mega-Diancie 34/50, Mega-Mewtwo Y 30/50, Mega-Latias 14/50.

- 29-dic 23:16 UTC REFRESCO (tras jugar César): dinero 331.554; PC 302 auroras; **Groudon Primigenio ✓ Desbloqueado**. Diario nuevo: Mono-Volador.
- Orden de César: diario con Rayquaza (Mega Rayquaza, primigenios) hasta tener todos los auroras. Faltan Volador (forma base, BD hasta gen6): Farfetch'd, Delibird, Emolga (+ legendarios). Herramientas fvrun/fvloop/fvsession.sh.
- 30-dic: **VICTORIA Volador-Rayquaza-1** (Campeón Alder, Liga de Teselia, Nv114). Delibird aurora al PC. Faltan Volador del primer nodo: Emolga, Oricorio, Minior.
- 30-dic: **VICTORIA Volador-Rayquaza-2** (Campeón Lance, Liga de Johto, Nv107). Emolga aurora al PC. Faltan Volador del primer nodo: Oricorio, Minior.
- 30-dic: **VICTORIA Volador-Rayquaza-3** (Campeón Alder, Nv118). Oricorio aurora al PC. Falta Volador del primer nodo: Minior. Mono-Volador 3/3.
- 30-dic 05:20 UTC: **VICTORIA Volador-Rayquaza-4** (Campeón Lance, Nv92). Minior aurora al PC (306). ✅ Todas las especies del primer nodo Mono-Volador tienen aurora en el PC (faltan solo legendarios y Farfetch'd, que no sale en el primer nodo). Mono-Volador: 4 victorias en 4; auroras nuevos: Delibird, Emolga, Oricorio, Minior. Parado y despertador pausado.

- 31-dic 00:16 UTC REFRESCO: dinero 336.125; PC 306 auroras. Diario: Mono-Psíquico. Mega-Mewtwo Y 30/50, Mega-Latias 14/50.
- Orden de César (31-dic): diario con Mewtwo hasta Mega-Mewtwo; luego Latias. Primer nodo: 20 intentos buscando aurora nuevo para el PC; si no sale, coger el siguiente shiny o aurora (AUR10=20, NOLOOP=1, sin NEWONLY). Herramientas pqrun/pqloop/pqsession.sh.
- 31-dic 01:14 UTC: **VICTORIA Psiquico-Mewtwo-5** (Campeón Kukui, Liga de Alola, Nv105; Inkay shiny del primer nodo). Mega-Mewtwo Y 31/50. (pqloop: MEGASTATUS ahora con megacount2.js)
- 31-dic 01:26 UTC: **VICTORIA Psiquico-Mewtwo-6** (Campeona Cynthia, Nv110). Munna aurora al PC (307, era nuevo). Mega-Mewtwo Y ~32/50.
- 31-dic: **VICTORIA Psiquico-Mewtwo-8** (Campeona Cynthia, Nv110; Gothita shiny).
- 31-dic: **VICTORIA Psiquico-Mewtwo-9** (Campeona Diantha, Nv112; Inkay aurora).
- 31-dic 04:05 UTC: Mono-Psíquico 4 victorias en 19 (todas las derrotas en Liga contra el Campeón 5/5; 2 derrotas tempranas con equipo lleno en mapa 2). Cambio: FILLMAP=4 (rellenar equipo desde el mapa 4) desde Psiquico-Mewtwo-20. Mega-Mewtwo Y 34/50.
- 31-dic: **VICTORIA Psiquico-Mewtwo-24** (Campeona Diantha, Nv109; Meditite shiny). Mono-Psíquico 5 en 24.
- 31-dic: Espurr aurora al PC (308) en Psiquico-Mewtwo-24 (capturado en el mapa 2). Mega-Mewtwo Y 35/50.
- 31-dic: **VICTORIA Psiquico-Mewtwo-31** (Campeona Diantha, Nv106; Munna shiny). Mono-Psíquico 6 en 31.
- 31-dic: **VICTORIA Psiquico-Mewtwo-33** (Campeona Cynthia, Nv113; Elgyem aurora). Mono-Psíquico 7 en 33.
- 31-dic: **VICTORIA Psiquico-Mewtwo-37** (Campeona Cynthia, Nv98; Slowpoke shiny). Mono-Psíquico 8 en 37.
- 31-dic: Oranguru aurora al PC (309) en Psiquico-Mewtwo-37 (capturado en el mapa 1). Mega-Mewtwo Y 38/50.
- 31-dic: **VICTORIA Psiquico-Mewtwo-44** (Campeona Diantha, Nv113; Oranguru shiny). Mono-Psíquico 9 en 44.
- 31-dic: **VICTORIA Psiquico-Mewtwo-57** (Campeona Cynthia, Nv113; Smoochum shiny). Mono-Psíquico 10 en 57.
- 31-dic: **VICTORIA Psiquico-Mewtwo-66** (Campeón Alder, Nv112; Baltoy shiny). Mono-Psíquico 11 en 66.
- 31-dic: **VICTORIA Psiquico-Mewtwo-71** (Campeón Alder, Nv105; Inkay shiny). Mono-Psíquico 12 en 71.
- 31-dic: **VICTORIA Psiquico-Mewtwo-74** (Campeona Diantha, Nv114; Chingling shiny). Mono-Psíquico 13 en 74.
- 31-dic: **VICTORIA Psiquico-Mewtwo-77** (Campeona Cynthia, Nv112; Oranguru shiny). Mono-Psíquico 14 en 77.
- 31-dic: **VICTORIA Psiquico-Mewtwo-81** (Campeona Diantha, Nv124; Mime Jr. shiny). Mono-Psíquico 15 en 81.
- 31-dic: **VICTORIA Psiquico-Mewtwo-88** (Campeón Kukui, Nv117; Oranguru aurora). Mono-Psíquico 16 en 88.
- 31-dic: **VICTORIA Psiquico-Mewtwo-101** (Campeón Blue, Nv111; Smoochum aurora). Mono-Psíquico 17 en 101.
- 31-dic: Smoochum aurora al PC (310).
- 31-dic: **VICTORIA Psiquico-Mewtwo-102** (Campeona Diantha, Nv108; Oranguru shiny). Mono-Psíquico 18 en 102.
- 31-dic: **VICTORIA Psiquico-Mewtwo-110** (Campeona Diantha, Nv107; Unown shiny). Mono-Psíquico 19 en 110.
- 31-dic: **VICTORIA Psiquico-Mewtwo-112** (Campeón Blue, Nv113; Sigilyph shiny). Mono-Psíquico 20 en 112.
- 31-dic 23:00: **Mega-Mewtwo Y DESBLOQUEADO** (50/50). Resumen del día Mono-Psíquico: 20 victorias en 112 partidas; auroras nuevos al PC: Munna, Espurr, Oranguru, Smoochum (PC 310). Pausado en la rotación del diario, pendiente de César para seguir con Latias.
