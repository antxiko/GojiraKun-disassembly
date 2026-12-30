# El juego

*Gojira-kun* es un juego de acción y de pensar. Gojira es el nombre japonés de Godzilla, y *-kun* es el tratamiento que se da a un niño o a un amigo. El monstruo, en pequeño, busca a **MINIRA** por un mapa de 49 pantallas. MINIRA está encerrada en una roca de la pantalla del centro.

![una partida](../imagenes/partida.gif)

*La escena 1, jugada con las teclas. Para que se vea bien le hemos quitado todos los enemigos menos uno.*

En cada pantalla hay hasta nueve **rocas**, y a veces una más con un objeto dentro. Cuando no queda ninguna, aparecen las **flechas** y se puede salir.

![salir](../imagenes/puertas.gif)

*La última roca de la escena 1, las flechas y la salida. Las demás rocas y los enemigos se han quitado en la memoria.*

## Empezar

![el menú](../imagenes/menu.gif)

Con la barra se pasa de la portada al menú. **GAME** es la partida, **EDIT** es [el editor de pantallas](EL-EDITOR.html) y **USER'S GAME**, una partida con las que hagas tú.

## Los mandos

| | Teclado | Mando de juego |
|---|---|---|
| andar y subir | los cursores | la palanca |
| golpear | la barra, Z o X | cualquiera de los dos botones |
| pausa | STOP | |
| rendirse: cuesta una vida | ESC | |
| dejar la partida | SELECT y STOP a la vez | |

ESC está para cuando has dejado una roca donde ya no se puede romper. La escena vuelve a empezar entera.

![la pausa](../imagenes/pausa.gif)

## Moverse

![andar y subir](../imagenes/camina.gif)

Gojira anda, sube por las enredaderas y cae sin hacerse daño. No salta. En la enredadera no puede golpear.

## Las rocas

| | |
|---|---|
| Un golpe **la mueve una casilla**. Si detrás hay algo, **se rompe** | ![romper](../imagenes/rompe_roca.gif) |
| Si se queda sin suelo, cae. A su paso **arranca la hierba** | ![caer](../imagenes/roca_y_hierba.gif) |
| Aplasta a los enemigos | ![aplasta](../imagenes/aplasta_enemigo.gif) |
| Y también a ti | ![te aplasta](../imagenes/aplasta_gojira.gif) |

Las enredaderas sí la sostienen.

## Las casillas

![las casillas](../imagenes/casillas.png)

*Roca, piedra, hierba, enredadera, pinchos y la casa de los enemigos.*

Los pinchos matan a cualquiera, tuyo o suyo.

![los pinchos](../imagenes/pinchos.gif)

## La energía

Son 40 puntos, la barra de abajo. Cada roce con un enemigo quita uno, y uno cada vuelta mientras siga encima: a veinte vueltas por segundo, dos segundos bastan para perder una vida. La barra pasa de azul a amarilla por debajo de 20 y a roja por debajo de 10.

Se empieza con tres vidas; en la pantalla se ven dos, porque la que estás jugando no se cuenta. **Cada escena que pasas da una vida más.** La energía que te sobre se convierte en puntos.

![GAME OVER](../imagenes/game_over.gif)

## Los objetos

![los objetos](../imagenes/objetos.png)

Una de las rocas puede llevar un objeto. Al romperla queda a la vista, y hay que darle **otro golpe** para cogerlo. Son 1.000 puntos, y además:

| | Qué hace | |
|---|---|---|
| Reloj | Los enemigos se quedan quietos casi 13 segundos | ![reloj](../imagenes/objeto_reloj.gif) |
| Corazón | Diez puntos de energía | ![corazón](../imagenes/objeto_corazon.gif) |
| Bomba | Acaba con todos los enemigos que haya | ![bomba](../imagenes/objeto_bomba.gif) |
| Llave | Salen las flechas aunque queden rocas | ![llave](../imagenes/objeto_llave.gif) |
| Fuego | Seis disparos en vez de puñetazos | ![fuego](../imagenes/objeto_fuego.gif) |
| MINIRA | El final | ![MINIRA](../imagenes/minira.gif) |

*En estos GIF la roca, la pared y los enemigos están puestos en la memoria.*

## Los puntos

| | |
|---|---|
| un enemigo de un golpe | 10 |
| un enemigo con el fuego, con la bomba o en los pinchos | 20 |
| un enemigo con una roca | 30 |
| una roca rota | 50 |
| un objeto | 1.000 |
| cada punto de energía al salir | 30 |
