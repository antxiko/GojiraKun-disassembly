# The enemies

There are five, plus one that only comes out if you take too long. **They have no names in the ROM**, so here they go by their looks. They come out of the houses one by one: in the first scene all five are in after six seconds. Each time one dies it comes back in, so they never run out. If the scene has no house, there are no enemies.

They all want the same thing: to get level with you. They go for you sideways if they can and, if not, along the vines.

## The yellow one

![its pictures](imagenes/enemigo_amarillo.png)

![chasing](imagenes/persigue_amarillo.gif)

If it is level with you and less than 32 pixels away, one time in four it throws a punch.

## The grey one

![its pictures](imagenes/enemigo_gris.png)

![chasing](imagenes/persigue_gris.gif)

It does the same as the yellow one.

![the punch](imagenes/fogonazo.gif)

*The grey enemy's punch.*

## The blue one

![its pictures](imagenes/enemigo_azul.png)

![chasing](imagenes/persigue_azul.gif)

**You cannot punch it away.** It only backs off eight steps.

![backing off](imagenes/empuja_azul.gif)

## The runner

![its pictures](imagenes/enemigo_corredor.png)

![chasing](imagenes/persigue_corredor.gif)

When it is exactly level with you it **runs twice as fast as you do**.

## The flyer

![its pictures](imagenes/enemigo_volador.png)

![chasing](imagenes/persigue_volador.gif)

It goes through walls, straight at you. Once it is less than 24 pixels above or below you it stops correcting, which is why it overshoots and comes back.

## The big one

![its pictures](imagenes/grande_dibujos.png)

![the big one](imagenes/grande.gif)

*With its countdown shortened in memory.*

It comes out **three minutes** into a scene, from the right and with its own music. It goes through walls, punches and boulders do nothing to it, and it does not leave. The hourglass does not stop it and the bomb does not kill it.

## What hurts them

| | Yellow, grey, runner and flyer | Blue | The big one |
|---|---|---|---|
| a punch | sent flying | backs off | nothing |
| a boulder on top | die | dies | nothing |
| the fire | die | dies | nothing |
| the bomb | die | dies | nothing |

![sent flying](imagenes/lanza_enemigo.gif)

For the five ordinary ones each of these was checked on the running cartridge. For the big one the punch was checked; the rest was read in the code.
