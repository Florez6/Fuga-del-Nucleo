; FUGA DEL NUCLEO - AEGIS-09 | Edicion integral
; Sin extensiones ni archivos externos. NetLogo 6.4 / Web.
globals [ nivel puntos integridad rumbo-chip estado sector objetivo mensaje
  total-fragmentos recogidos total-nodos activados impulso recarga invulnerable
  inicio-colapso tiempo-restante laser-activo? pausado? puntos-entrada ultima-marca colapso-acum ]
breed [ chips chip ]
breed [ fragmentos fragmento ]
breed [ enemigos enemigo ]
breed [ compuertas compuerta ]
breed [ nodos nodo ]
breed [ reparaciones reparacion ]
patches-own [ tipo distancia-ruta ]
enemigos-own [ clase ruta indice ]
nodos-own [ activado? ]

to setup
  clear-all
  set nivel 1
  set puntos 0
  set puntos-entrada 0
  set integridad 100
  reset-timer
  reset-ticks
  cargar-sector
end

to cargar-sector
  clear-turtles
  clear-output
  set estado "EN MISION"
  set pausado? false
  set rumbo-chip -1
  set recogidos 0
  set activados 0
  set impulso 0
  set recarga 0
  set invulnerable 0
  set inicio-colapso -1
  set colapso-acum 0
  set ultima-marca timer
  set tiempo-restante 60
  set laser-activo? false
  set sector item (nivel - 1) ["SECTOR DE PRUEBAS" "PASILLOS DE SEGURIDAD" "ZONA DE INTERFERENCIA" "ENJAMBRE CORRUPTO" "NUCLEO CENTRAL"]
  set total-fragmentos item (nivel - 1) [5 6 6 8 0]
  set total-nodos item (nivel - 1) [0 2 3 0 4]
  construir-sector
  create-chips 1 [ set shape "chip" set color cyan set size 2.4 setxy 0 -13 set heading 0 ]
  create-compuertas 1 [ set shape "portal" set color red set size 2.8 setxy 0 14 ]
  let ubicaciones item (nivel - 1) [ [[-10 -9] [10 -9] [-11 5] [11 5] [0 10]] [[-12 -11] [12 -11] [-12 2] [12 2] [-11 11] [11 11]] [[-12 -10] [12 -10] [-12 5] [12 5] [-5 12] [5 12]] [[-12 -10] [12 -10] [-12 0] [12 0] [-12 11] [12 11] [-3 5] [3 -5]] [] ]
  foreach ubicaciones [ pos -> create-fragmentos 1 [ setxy (item 0 pos) (item 1 pos) set shape "dato" set color yellow set size 1.7 ] ]
  let posiciones-nodos item (nivel - 1) [ [] [[0 9] [11 6]] [[-9 -4] [9 4] [0 9]] [] [[-12 -10] [12 -10] [-12 10] [12 10]] ]
  foreach posiciones-nodos [ pos -> create-nodos 1 [ setxy (item 0 pos) (item 1 pos) set shape "terminal" set color violet set size 2.2 set activado? false ] ]
  if nivel >= 3 [ create-reparaciones 1 [ setxy 0 -9 set shape "reparar" set color green set size 1.8 ] ]
  if nivel >= 4 [
    crear-centinela 0 -12 7 [[-12 7] [-12 -6] [-3 -6] [-3 7]]
    crear-centinela 1 12 7 [[12 7] [12 -6] [3 -6] [3 7]]
    crear-centinela 2 0 10 [[0 10] [0 2]]
    if nivel = 5 [ crear-centinela 1 12 0 [[12 0] [12 12]] ]
  ]
  set objetivo (word "Datos: " total-fragmentos " | Nodos: " total-nodos)
  anunciar (word "AEGIS-09 / 0" nivel " / " sector)
  anunciar item (nivel - 1) ["SISTEMA: UNIT-04 reactivado. Recupera cinco datos y alcanza la salida." "SISTEMA: bloqueo activo. Activa el terminal central para abrir las compuertas naranjas, recoge los datos y activa el segundo terminal. Cuidado con los laseres." "NEXO-X: tu comportamiento no esta autorizado. Desactiva los tres generadores. Violeta: lento; rosa: controles invertidos." "NEXO-X: localizar y neutralizar a UNIT-04. Usa E para escapar de los centinelas. Las zonas verdes ocultan tu senal." "NEXO-X: si no puedo controlarte, no permitire que escapes. Activa los cuatro nodos; el primero inicia la cuenta regresiva."]
  pintar-mapa
  actualizar-rutas
end

to construir-sector
  ask patches [
    set tipo "suelo"
    if abs pxcor = max-pxcor or abs pycor = max-pycor [ set tipo "muro" ]
    if abs pxcor = 15 and abs pycor < 15 [ set tipo "borde" ]
  ]
  if nivel = 1 [
    ask patches with [ (abs pxcor >= 5 and abs pxcor <= 8) and (abs pycor <= 2) ] [ set tipo "muro" ]
    ask patches with [ abs pxcor <= 3 and pycor = -15 ] [ set tipo "seguro" ]
  ]
  if nivel >= 2 [
    ask patches with [ (abs pxcor = 7 and pycor >= -8 and pycor <= 8 and pycor != -3 and pycor != 5) or (abs pycor = 6 and abs pxcor <= 5 and abs pxcor > 1) ] [ set tipo "muro" ]
  ]
  if nivel = 2 [
    ask patches with [ abs pxcor = 7 and abs pycor < max-pycor ] [ set tipo "muro" ]
    ask patches with [ abs pxcor = 7 and (pycor = -3 or pycor = 5) ] [ set tipo "puerta" ]
    ask patches with [ abs pxcor = 6 and pycor = 0 ] [ set tipo "laser" ]
  ]
  if nivel = 2 or nivel = 5 [
    ask patches with [ abs pxcor <= 5 and pycor = 0 ] [ set tipo "laser" ]
    ask patches with [ abs pxcor = 10 and pycor >= -2 and pycor <= 3 ] [ set tipo "laser" ]
  ]
  if nivel = 3 or nivel = 5 [
    ask patches with [ tipo = "suelo" and ((pxcor + 5) ^ 2 + (pycor - 2) ^ 2 <= 10 or (pxcor - 5) ^ 2 + (pycor + 3) ^ 2 <= 10) ] [ set tipo "lento" ]
    ask patches with [ tipo = "suelo" and abs pxcor <= 2 and pycor >= 2 and pycor <= 4 ] [ set tipo "inverso" ]
    ask patches with [ tipo = "suelo" and abs pxcor >= 11 and abs pxcor <= 13 and abs pycor <= 2 ] [ set tipo "dano" ]
  ]
  if nivel >= 4 [
    ask patches with [ tipo = "suelo" and abs pxcor >= 12 and abs pxcor <= 14 and (pycor >= 12 or pycor <= -12) ] [ set tipo "seguro" ]
  ]
  ask patches with [ abs pxcor <= 2 and pycor >= 13 and pycor <= 15 ] [ set tipo "salida" ]
end

to pintar-mapa
  ask patches [
    let base item (nivel - 1) [[14 27 39] [30 28 23] [25 18 39] [28 24 30] [35 19 26]]
    set pcolor base
    if (pxcor + pycor) mod 2 = 0 [ set pcolor map [ v -> v + 5 ] base ]
    if pxcor mod 5 = 0 and pycor mod 5 = 0 [ set pcolor [40 54 66] ]
    if tipo = "borde" [ set pcolor [31 57 71] ]
    if tipo = "muro" [ set pcolor ifelse-value ((pxcor + pycor) mod 2 = 0) [[61 83 101]] [[42 60 78]] ]
    if tipo = "puerta" [ set pcolor [176 103 39] ]
    if tipo = "laser" [ set pcolor ifelse-value laser-activo? [[255 53 65]] [[83 44 31]] ]
    if tipo = "lento" [ set pcolor ifelse-value ((pxcor + pycor) mod 2 = 0) [[106 46 163]] [[72 32 112]] ]
    if tipo = "inverso" [ set pcolor [169 40 126] ]
    if tipo = "dano" [ set pcolor [115 23 39] ]
    if tipo = "seguro" [ set pcolor [22 86 71] ]
    if tipo = "salida" [ set pcolor [24 61 59] ]
  ]
end

to crear-centinela [ clase-nueva x y camino ]
  create-enemigos 1 [ set clase clase-nueva setxy x y set ruta camino set indice 0 set shape "centinela" set size 2.2 set color item clase [orange red violet] ]
end

to go
  if estado != "EN MISION" [ stop ]
  if pausado? [ stop ]
  tick
  let delta min list 0.25 (timer - ultima-marca)
  set ultima-marca timer
  if recarga > 0 [ set recarga recarga - 1 ]
  if impulso > 0 [ set impulso impulso - 1 ]
  if invulnerable > 0 [ set invulnerable invulnerable - 1 ]
  let nuevo-laser (ticks mod 80 < 38)
  if nuevo-laser != laser-activo? [ set laser-activo? nuevo-laser pintar-mapa ]
  ask chips [
    set color ifelse-value (integridad <= 25 or invulnerable > 0 and ticks mod 6 < 3) [red] [cyan]
    if rumbo-chip >= 0 [
      set heading rumbo-chip
      let paso 0.30
      if tipo = "lento" [ set paso 0.13 ]
      if tipo = "inverso" [ rt 180 ]
      if impulso > 0 [ set paso paso * 2 ]
      repeat 3 [ if not bloqueado? (patch-ahead (paso / 3 + 0.32)) [ fd (paso / 3) ] ]
    ]
  ]
  let jugador one-of chips
  let datos fragmentos with [ distance jugador < 1.35 ]
  if any? datos [ set recogidos recogidos + count datos set puntos puntos + 10 * count datos ask datos [ die ] set mensaje (word "Datos recuperados: " recogidos "/" total-fragmentos) ]
  ask nodos with [ not activado? and distance jugador < 1.45 ] [
    set activado? true set color green set activados activados + 1 set puntos puntos + 25
    anunciar (word "Terminal activado: " activados "/" total-nodos)
    if nivel = 5 and inicio-colapso = -1 [ set inicio-colapso timer set colapso-acum 0 anunciar "ALERTA: colapso en 60 segundos." ]
  ]
  if nivel = 2 and activados > 0 [
    if any? patches with [ tipo = "puerta" ] [ ask patches with [ tipo = "puerta" ] [ set tipo "suelo" ] pintar-mapa anunciar "Compuertas naranjas abiertas." ]
  ]
  if nivel = 3 and activados = total-nodos [
    if any? patches with [ member? tipo ["lento" "inverso" "dano"] ] [ ask patches with [ member? tipo ["lento" "inverso" "dano"] ] [ set tipo "suelo" ] pintar-mapa ]
  ]
  if integridad < 100 and any? reparaciones with [ distance jugador < 1.4 ] [
    ask reparaciones with [ distance jugador < 1.4 ] [ die ]
    set integridad min list 100 (integridad + 30) anunciar "Reparacion: +30 de integridad."
  ]
  if any? enemigos [
    if ticks mod 8 = 0 [ actualizar-rutas ]
    ask enemigos [ mover-centinela jugador ]
  ]
  if invulnerable = 0 [
    if [tipo] of ([patch-here] of jugador) = "dano" [ recibir-dano 10 ]
    if invulnerable = 0 and laser-activo? and [tipo] of ([patch-here] of jugador) = "laser" [ recibir-dano 15 ]
    if invulnerable = 0 and any? enemigos with [ distance jugador < 1.25 ] [ recibir-dano 20 ]
  ]
  if integridad <= 0 [ derrota "UNIT-04 fuera de servicio." stop ]
  if inicio-colapso >= 0 [
    set colapso-acum colapso-acum + delta
    set tiempo-restante max list 0 (ceiling (60 - colapso-acum))
    if tiempo-restante = 0 [ derrota "El nucleo ha colapsado." stop ]
  ]
  if recogidos = total-fragmentos and activados = total-nodos [
    if any? compuertas with [ color = red ] [ ask compuertas [ set color green ] anunciar "ACCESO AUTORIZADO. Alcanza la compuerta verde." ]
    if any? compuertas with [ distance jugador < 1.6 ] [
      set puntos puntos + 100
      ifelse nivel = 5 [
        set estado "VICTORIA" set rumbo-chip -1
        anunciar "NEXO-X: la infeccion no termina conmigo."
        output-print "UNIT-04 llega a la superficie. MISION CUMPLIDA."
        set mensaje "MISION CUMPLIDA - UNIT-04 ha sobrevivido."
        ask patches with [ tipo != "muro" ] [ set pcolor [24 78 83] ]
      ] [ set nivel nivel + 1 set puntos-entrada puntos set integridad min list 100 (integridad + 20) cargar-sector ]
    ]
  ]
end

to-report bloqueado? [ destino ]
  if destino = nobody [ report true ]
  report member? [tipo] of destino ["muro" "puerta"]
end

; Campo de distancias: permite rodear muros y evita persecucion ciega.
to actualizar-rutas
  ask patches [ set distancia-ruta 999 ]
  let origen [patch-here] of one-of chips
  ask origen [ set distancia-ruta 0 ]
  let frente (patch-set origen)
  let profundidad 0
  while [ any? frente and profundidad < 100 ] [
    let siguiente no-patches
    ask frente [ set siguiente (patch-set siguiente (neighbors4 with [ not member? tipo ["muro" "puerta"] and distancia-ruta = 999 ])) ]
    set profundidad profundidad + 1
    ask siguiente [ set distancia-ruta profundidad ]
    set frente siguiente
  ]
end

to mover-centinela [ jugador ]
  let alcance item clase [5 9 11]
  let velocidad item clase [0.13 0.20 0.24]
  if nivel = 5 [ set velocidad velocidad + 0.025 ]
  let detectado? (distance jugador < alcance and [tipo] of ([patch-here] of jugador) != "seguro")
  ifelse detectado? [
    let destino min-one-of (neighbors4 with [ not member? tipo ["muro" "puerta"] ]) [ distancia-ruta ]
    ifelse distance jugador < 1.6 [ face jugador ] [ if destino != nobody [ face destino ] ]
    if clase = 2 and distance jugador < 4 and rumbo-chip >= 0 [
      let predicho [patch-ahead 1.5] of jugador
      if not bloqueado? predicho [ facexy [pxcor] of predicho [pycor] of predicho ]
    ]
  ] [
    let pos item indice ruta
    let destino patch (item 0 pos) (item 1 pos)
    if distance destino < 0.8 [ set indice (indice + 1) mod length ruta set pos item indice ruta set destino patch (item 0 pos) (item 1 pos) ]
    face destino
  ]
  ifelse not bloqueado? (patch-ahead (velocidad + 0.3)) [ fd velocidad ] [
    rt 90
    ifelse not bloqueado? (patch-ahead (velocidad + 0.3)) [ fd velocidad ] [ lt 180 if not bloqueado? (patch-ahead (velocidad + 0.3)) [ fd velocidad ] ]
  ]
end

to recibir-dano [ cantidad ]
  set integridad max list 0 (integridad - cantidad)
  set invulnerable 35
  anunciar (word "ALERTA: impacto. Integridad " integridad "%.")
end

to derrota [ causa ]
  set estado "DERROTA" set rumbo-chip -1
  anunciar (word causa " Pulsa REINTENTAR.")
end

to reintentar
  if nivel < 1 [ setup stop ]
  set puntos puntos-entrada set integridad 100 cargar-sector
end

to anunciar [ texto ]
  set mensaje texto
  output-print texto
end

to mover-arriba
  if estado = "EN MISION" [ set rumbo-chip 0 ]
end

to mover-abajo
  if estado = "EN MISION" [ set rumbo-chip 180 ]
end

to mover-izquierda
  if estado = "EN MISION" [ set rumbo-chip 270 ]
end

to mover-derecha
  if estado = "EN MISION" [ set rumbo-chip 90 ]
end

to frenar
  set rumbo-chip -1
end

to turbo
  if estado = "EN MISION" and nivel >= 4 and recarga = 0 [ set impulso 25 set recarga 100 set mensaje "IMPULSO ACTIVADO" ]
end

to-report estado-impulso
  if nivel < 4 [ report "Bloqueado" ]
  if impulso > 0 [ report "ACTIVO" ]
  if recarga > 0 [ report "Recargando" ]
  report "LISTO" 
end

to-report estado-tiempo
  if nivel != 5 [ report "--" ]
  if inicio-colapso < 0 [ report "Sin activar" ]
  report (word tiempo-restante " s")
end
@#$#@#$#@
GRAPHICS-WINDOW
255
20
829
595
-1
-1
17.0
1
10
1
1
1
0
1
1
1
-16
16
-16
16
0
0
1
ticks
30.0

BUTTON
12
20
124
55
NUEVA PARTIDA
setup
NIL
1
T
OBSERVER
NIL
NIL
NIL
NIL
1

BUTTON
130
20
242
55
JUGAR / PAUSA
go
T
1
T
OBSERVER
NIL
NIL
NIL
NIL
1

MONITOR
12
65
124
113
INTEGRIDAD %
integridad
0
1
11

MONITOR
130
65
242
113
PUNTOS
puntos
0
1
11

MONITOR
12
120
124
168
SECTOR
nivel
0
1
11

MONITOR
130
120
242
168
ESTADO
estado
0
1
11

MONITOR
12
175
124
223
DATOS
(word recogidos " / " total-fragmentos)
0
1
11

MONITOR
130
175
242
223
NODOS
(word activados " / " total-nodos)
0
1
11

BUTTON
88
240
166
274
W / ARRIBA
mover-arriba
NIL
1
T
OBSERVER
NIL
W
NIL
NIL
1

BUTTON
12
280
84
314
A / IZQ
mover-izquierda
NIL
1
T
OBSERVER
NIL
A
NIL
NIL
1

BUTTON
88
280
166
314
X / STOP
frenar
NIL
1
T
OBSERVER
NIL
X
NIL
NIL
1

BUTTON
170
280
242
314
D / DER
mover-derecha
NIL
1
T
OBSERVER
NIL
D
NIL
NIL
1

BUTTON
88
320
166
354
S / ABAJO
mover-abajo
NIL
1
T
OBSERVER
NIL
S
NIL
NIL
1

BUTTON
12
365
124
400
E / IMPULSO
turbo
NIL
1
T
OBSERVER
NIL
E
NIL
NIL
1

BUTTON
130
365
242
400
REINTENTAR
reintentar
NIL
1
T
OBSERVER
NIL
R
NIL
NIL
1

MONITOR
12
410
124
458
IMPULSO
estado-impulso
0
1
11

MONITOR
130
410
242
458
COLAPSO
estado-tiempo
0
1
11

MONITOR
12
470
242
518
MISIÓN
sector
0
1
11

OUTPUT
12
530
242
690
11

MONITOR
255
610
829
665
TRANSMISION / OBJETIVO
mensaje
0
1
11
@#$#@#$#@
# FUGA DEL NÚCLEO
## El último protocolo es sobrevivir
AEGIS-09, instalación subterránea, ha sido corrompida por NEXO-X. UNIT-04 (Chip) debe llegar a la superficie.

## Cómo jugar
Pulsa NUEVA PARTIDA, luego JUGAR / PAUSA. Usa W A S D o los botones. X frena, E activa el impulso desde el sector 4 y R reinicia el sector. El movimiento continúa hasta cambiar de dirección o frenar. La compuerta verde se abre al completar los datos y nodos. Acércate a terminales para activarlos. El último sector tiene 60 segundos de juego desde el primer nodo; el reloj se detiene al pausar. Mantén la velocidad de NetLogo cerca de su valor normal.

## Sectores
1. Pruebas: cinco datos, sin enemigos.
2. Seguridad: seis datos, dos terminales y láseres intermitentes. El terminal central abre las compuertas naranjas que dan a los laterales.
3. Interferencia: seis datos, tres generadores; violeta ralentiza, rosa invierte, rojo oscuro daña. Activar todos los generadores elimina la interferencia.
4. Enjambre: ocho datos, tres clases de centinelas y habilidad de impulso. Verde oscuro: refugio que interrumpe la detección.
5. Núcleo: cuatro nodos, enemigos, interferencia y láseres. Escapa antes del colapso.

## Agentes y diseño
Los centinelas patrullan o persiguen según rango. Un campo de distancias calculado con vecinos ortogonales permite rodear obstáculos. Los interceptores anticipan localmente el movimiento. Los fragmentos no reaparecen. El daño tiene un intervalo de inmunidad; las reparaciones recuperan 30 puntos. Cada sector superado concede 100 puntos y hasta 20 de integridad. Reintentar restaura el sector y su puntuación de entrada.

## Dirección audiovisual
Paleta industrial oscura; cian para Chip, ámbar para datos, violeta para corrupción, rojo para peligro. Narrativa mediante transmisiones y cambios de color. Sin extensiones, audio externo ni vídeos, para conservar un único archivo portable.

@#$#@#$#@
default
true
0
Polygon -7500403 true true 150 5 40 250 150 205 260 250

chip
true
0
Rectangle -15260104 true false 30 85 270 235
Rectangle -6506553 true false 25 100 70 220
Rectangle -6506553 true false 230 100 275 220
Circle -6506553 true false 65 35 170
Circle -1904137 true false 85 55 130
Circle -15260104 true false 98 70 104
Circle -7500403 true true 119 91 62
Circle -1 true false 134 103 17
Polygon -7500403 true true 45 220 65 270 85 220
Polygon -7500403 true true 215 220 235 270 255 220

centinela
true
0
Polygon -15260104 true false 150 12 285 235 210 210 150 275 90 210 15 235
Polygon -6506553 true false 150 30 245 205 150 180 55 205
Circle -15260104 true false 95 90 110
Circle -7500403 true true 116 111 68
Circle -1 true false 136 121 15

dato
false
0
Polygon -7500403 true true 150 10 260 150 150 290 40 150
Polygon -15260104 true false 150 45 225 150 150 255 75 150
Polygon -7500403 true true 150 78 195 150 150 222 105 150

portal
false
0
Rectangle -15260104 true false 15 15 285 285
Rectangle -7500403 true true 30 30 270 270
Rectangle -6506553 true false 48 48 252 252
Rectangle -15260104 true false 68 68 232 232
Rectangle -7500403 true true 90 90 138 210
Rectangle -7500403 true true 162 90 210 210

terminal
false
0
Rectangle -6506553 true false 20 20 280 280
Rectangle -15260104 true false 38 38 262 262
Rectangle -7500403 true true 65 65 235 190
Rectangle -15260104 true false 85 85 215 170
Circle -7500403 true true 120 205 60

reparar
false
0
Circle -15260104 true false 10 10 280
Circle -7500403 true true 30 30 240
Rectangle -1 true false 120 65 180 235
Rectangle -1 true false 65 120 235 180
@#$#@#$#@
NetLogo 6.4.0
@#$#@#$#@
@#$#@#$#@
@#$#@#$#@
@#$#@#$#@
@#$#@#$#@
default
0.0
-0.2 0 0.0 1.0
0.0 1 1.0 0.0
0.2 0 0.0 1.0
link direction
true
0
Line -7500403 true 150 150 90 180
Line -7500403 true 150 150 210 180
@#$#@#$#@
0
@#$#@#$#@
