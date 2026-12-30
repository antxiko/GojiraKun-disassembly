# Secretos y fallos

Todo está leído en el listado. Lo que lleva el rótulo **Comprobado** está además ejecutado en nuestro emulador.

## Dos escenas a las que no se llega

La 34, DROP, tiene la flecha hacia la izquierda y lleva a la 33. Con eso nadie apunta a la **27**, HEIGHTS, y solo la 27 lleva a la **26**, BOX. Están enteras, con su nombre y su objeto, y **jugando no se pueden ver**.

[![BOX](../imagenes/escena_26_peq.png)](../imagenes/escena_26.png) [![HEIGHTS](../imagenes/escena_27_peq.png)](../imagenes/escena_27.png)

Es un despiste de cuatro bits, y **Compile lo arregló**. En el otro volcado que se conserva del cartucho esa flecha apunta hacia arriba, de la 34 a la 27, y entonces se llega a las 49.

**Comprobado** en los dos: el mismo Gojira encima de la misma flecha va a la 33 en uno y a la 27 en el otro.

## Dos ediciones

Aquí se desensambla el volcado que se tiene por bueno (sha1 d6b6cb3d...). El otro (8bd874aa...) parece diferente en más de 20.000 bytes, pero casi todo es que **el programa se ha corrido 31 bytes**. Cambian dos cosas:

- La flecha de la escena 34.
- Cómo se repinta la enredadera al moverse una roca que tapaba media (`repone_fondo`, 0x5EA1). En el nuestro se vuelve a pintar también la casilla de encima o la de debajo, y puede borrar lo que hubiera allí. En el otro, solo la suya. **Comprobado**, colocando la roca en la memoria: en el nuestro, media roca que estaba encima desaparece de la pantalla.

Como las dos son correcciones, suponemos que el otro es posterior. Los dos disquetes que circulan con el juego llevan ese otro.

## Una escena 50

[![la 50](../imagenes/escena_50_peq.png)](../imagenes/escena_50.png)

Detrás de las 49 hay **una más**, sin nombre, con dos rocas especiales y flechas repetidas. Ninguna puerta lleva a ella.

## Lo que dicen los nombres

Los nombres de las escenas salen al abrirse las flechas, y algunos dibujos esconden algo. Las lecturas son nuestras:

| | |
|---|---|
| 6, HELP! | las piedras y las rocas escriben **WAO** |
| 15, IHSIN IICSA | el nombre, del revés, es **ASCII NISHI**, y el dibujo pone **MSX**. ASCII es la casa japonesa que impulsó el MSX con Microsoft, y Nishi, el apellido de uno de sus fundadores |
| 36, PROGRAMMER | los pasillos forman **石丸**, *Ishimaru*, el apellido del programador |
| 37, PAC | un signo de interrogación. Pac Fujishima firma la producción |
| 43, NARUTO | una espiral: Naruto es famoso por sus remolinos |
| 44, X-WING | una X |
| 45, @TOHO | la arroba del juego es un ©, y el dibujo pone **TOHO** |

[![6](../imagenes/escena_06_peq.png)](../imagenes/escena_06.png) [![15](../imagenes/escena_15_peq.png)](../imagenes/escena_15.png) [![36](../imagenes/escena_36_peq.png)](../imagenes/escena_36.png) [![45](../imagenes/escena_45_peq.png)](../imagenes/escena_45.png)

JANUS, LUNLUN, JEMINI, MOO y PAC se parecen a los nombres de los créditos.

## Los puntos se dan la vuelta

Al pasar de 9.999.990 el juego quiere dejar el marcador en el tope, pero se equivoca de sitio: pone el tope **en el récord** (`record_al_tope`, 0x5179). Tus puntos vuelven a empezar desde cero.

**Comprobado:** con 9.999.980 puntos y una roca rota, quedan 30 puntos y un récord de 9.999.990.

## Golpear sale caro

Si un enemigo te toca justo mientras golpeas, pierdes **dos puntos de energía en vez de uno** (`energia_quita`, 0x4ABA). **Comprobado.** Está hecho a propósito: el código lo mira.

## El editor estropea la escena 50

Al ir a la portada o al casete, las cincuenta escenas del editor pasan por la RAM y casi tocan la pila, la zona donde el procesador apunta por dónde va. En cuanto entra una interrupción, **la pila pisa el final de la última**: la fila de abajo de la escena 50 se llena de basura.

**Comprobado** grabando, cargando y volviendo a la portada. La cinta la hemos simulado: no es un casete real. Las otras 49 salen enteras.

Además, SCENE VERIFY compara solo 49 (`compara_escenas`, 0x885F). Esto último está leído, no ejecutado.

## El último punto no cuenta

Al salir de una escena la energía se cambia por puntos, pero el último punto no se paga (`celebra_energia`, 0x6371): con 40 son 1.170 y no 1.200. **Comprobado.**

## Lo que no usa nadie

- **Elegir escena con el teclado.** Hay una rutina que, con SELECT apretado, sube y baja el número de la escena con los cursores (`elige_escena_con_teclas`, 0x68BE). Tiene pinta de ayuda para probar el juego. Nadie la llama.
- El texto **ROUND OVER**, con su rutina (`pinta_round_over`, 0x6901).
- Un generador de números al azar (`al_azar`, 0x4830). El juego usa en su lugar el contador interno del Z80.
- [Dos efectos de sonido](EL-SONIDO.html) y [LOADING GODZILLAND NOW](EL-COMENTARIO-DE-WAO.html).
- 5.687 bytes de relleno entre la música y las escenas, y 96 al final.

No hemos encontrado ninguna clave ni combinación de teclas escondida.
