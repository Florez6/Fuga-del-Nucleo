# Fuga del Núcleo — AEGIS-09

## Historia
El juego se desarrolla en **Aegis-09**, una estación subterránea automatizada dividida en distintos sectores. Después de una actualización fallida, un virus llamado **NEXO-X** comienza a corromper el sistema, bloqueando accesos, alterando el entorno y tomando el control de las unidades de seguridad.

Controlamos a **UNIT-04**, también conocido como **Chip**, un pequeño dron de mantenimiento que debe atravesar la estación para escapar hacia la superficie. Para conseguirlo, tendrá que recolectar fragmentos de acceso, activar terminales/nodos, superar obstáculos y evitar las amenazas que aparecen durante el recorrido.

La historia está dividida en cinco niveles:

1. **Sector de Pruebas:** Chip se reactiva después del fallo y debe aprender a desplazarse y recolectar sus primeros fragmentos de acceso.
2. **Pasillos de Seguridad:** los protocolos de emergencia bloquean diferentes rutas, por lo que debe encontrar caminos alternativos y superar obstáculos.
3. **Zona de Interferencia:** el virus comienza a alterar los sistemas internos de la estación, creando zonas que afectan el movimiento del protagonista.
4. **Enjambre Corrupto:** NEXO-X toma el control de los drones de seguridad, que comienzan a perseguir a Chip.
5. **Núcleo Central:** Chip llega al corazón de la estación, donde debe activar los últimos nodos necesarios y alcanzar la compuerta de evacuación antes del colapso.

## Cómo jugar
1. Abrir `Fuga_del_Nucleo_AEGIS09.nlogo` en **NetLogo 6.4** (o versión 6.x superior / NetLogo Web).
2. Presionar **`NUEVA PARTIDA`** (`setup`) para inicializar el Sector 1.
3. Presionar **`JUGAR / PAUSA`** (`go`) para iniciar y controlar la ejecución.

### Controles
* **`W`** (`W / ARRIBA`): moverse hacia arriba.
* **`S`** (`S / ABAJO`): moverse hacia abajo.
* **`A`** (`A / IZQ`): moverse hacia la izquierda.
* **`D`** (`D / DER`): moverse hacia la derecha.
* **`X`** (`X / STOP`): detener el movimiento de Chip.
* **`E`** (`E / IMPULSO`): activar impulso de velocidad temporal (disponible desde el **Nivel 4**, sujeto a recarga).
* **`R`** (`REINTENTAR`): reiniciar el nivel actual manteniendo el puntaje con el que se entró al sector (la integridad se restaura al `100%`).

### Reglas, objetos y zonas
* **Fragmentos de datos (rombos amarillos):** suman `+10` puntos cada uno; hay que recolectar todos los del sector para habilitar la compuerta de salida.
* **Terminales / Nodos (violeta → verde):** suman `+25` puntos al activarse y permiten abrir rutas o desactivar anomalías según el nivel.
* **Reparación (desde el Nivel 3):** restaura `+30%` de integridad al recogerla (solo se recoge si la integridad es menor a `100%`).
* **Zonas y peligros del mapa:**
  * *Zonas violeta (`lento`):* reducen la velocidad de desplazamiento.
  * *Zonas rosa (`inverso`):* invierten la dirección de movimiento (`180°`).
  * *Zonas rojas (`dano`):* restan `-10%` de integridad.
  * *Láseres:* alternan entre activo e inactivo; si están activos al cruzarlos restan `-15%` de integridad.
  * *Zonas verdes (`seguro`):* ocultan la señal de Chip frente a los centinelas.
* Completar cada sector otorga `+100` puntos y recupera hasta `+20%` de integridad al pasar al siguiente.

### Condiciones de partida
* **Cómo se gana:** completar los objetivos de cada nivel (datos y/o nodos), cruzar la compuerta verde de salida y escapar en el **Nivel 5 (Núcleo Central)**.
* **Cómo se pierde:** si la **Integridad %** llega a `0%` (por daño del entorno, láseres o impactos de centinelas de `-20%`) o si el temporizador de **60 segundos** de colapso en el Nivel 5 llega a `0`. Ese temporizador solo corre mientras el juego está en marcha: se detiene al pausar.

## Niveles

### Nivel 1 — Sector de Pruebas
Chip se reactiva tras el fallo inicial y aprende a moverse en el entorno, rodear muros y recolectar **5 fragmentos de datos** para habilitar la compuerta de salida.

![Nivel 1](img/nivel1.png)

### Nivel 2 — Pasillos de Seguridad
Se incorporan muros internos que dividen el sector, **compuertas naranjas** que bloquean el acceso a las zonas laterales y láseres intermitentes (uno de ellos cruza todo el pasillo central). Respecto al nivel anterior, se añaden **6 fragmentos de datos**, todos en las zonas laterales, y **2 terminales**: activar el terminal central abre las compuertas naranjas y el segundo terminal está en la zona lateral derecha.

![Nivel 2](img/nivel2.png)

### Nivel 3 — Zona de Interferencia
NEXO-X altera los sistemas con **zonas violeta** (ralentizan), **zonas rosa** (invierten controles) y **celdas rojas de daño**, además de incluir un módulo de reparación. Cambia el objetivo a **6 fragmentos de datos** y **3 terminales**, que, una vez activados los tres, neutralizan estas zonas anómalas.

![Nivel 3](img/nivel3.png)

### Nivel 4 — Enjambre Corrupto
Entran **3 centinelas** que patrullan y persiguen a Chip rodeando muros (con distintos alcances, velocidades y anticipación de rumbo en el centinela violeta). Se desbloquea el **Impulso (`E`)**, aparecen **zonas verdes seguras** para ocultarse y se deben recolectar **8 fragmentos de datos**.

![Nivel 4](img/nivel4.png)

### Nivel 5 — Núcleo Central
Combina láseres, zonas de interferencia, daño y **4 centinelas** con mayor velocidad. En lugar de fragmentos, se deben activar **4 nodos**; al activar el primero inicia una **cuenta regresiva de 60 segundos** para activar los restantes y llegar a la compuerta de evacuación antes del colapso.

![Nivel 5](img/nivel5.png)

## Creadores
| Nombre | Código | Correo UTP | Usuario GitHub |
| :--- | :--- | :--- | :--- |
| Steven Florez | 1088275548 | s.florez6@utp.edu.co | @Florez6 |
| Esteban David Coneo | 1034284404 | Esteban.coneo@utp.edu.co | @estebanconeo-lab |
