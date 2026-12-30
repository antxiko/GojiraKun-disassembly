# Los enemigos

Hay cinco, más uno que solo sale si tardas. **En la ROM no tienen nombre**, así que aquí van por su aspecto. Salen de las casas, de uno en uno: en la primera escena los cinco están dentro a los seis segundos. Cada vez que uno muere vuelve a entrar, así que no se acaban nunca. Si la escena no tiene casa, no hay enemigos.

Todos quieren lo mismo: ponerse a tu altura. Van hacia ti de lado si pueden y, si no, por la enredadera.

## El amarillo

![sus dibujos](../imagenes/enemigo_amarillo.png)

![persigue](../imagenes/persigue_amarillo.gif)

Si está a tu altura y a menos de 32 puntos, una de cada cuatro veces suelta un puñetazo.

## El gris

![sus dibujos](../imagenes/enemigo_gris.png)

![persigue](../imagenes/persigue_gris.gif)

Hace lo mismo que el amarillo.

![el golpe](../imagenes/fogonazo.gif)

*El golpe del enemigo gris.*

## El azul

![sus dibujos](../imagenes/enemigo_azul.png)

![persigue](../imagenes/persigue_azul.gif)

**No se le puede echar a golpes.** Solo retrocede ocho pasos.

![retrocede](../imagenes/empuja_azul.gif)

## El corredor

![sus dibujos](../imagenes/enemigo_corredor.png)

![persigue](../imagenes/persigue_corredor.gif)

Cuando está a tu misma altura **corre al doble que tú**.

## El volador

![sus dibujos](../imagenes/enemigo_volador.png)

![persigue](../imagenes/persigue_volador.gif)

Atraviesa las paredes y va recto hacia ti. Cuando está a menos de 24 puntos de alto ya no corrige, y por eso pasa de largo y vuelve.

## El grande

![sus dibujos](../imagenes/grande_dibujos.png)

![el grande](../imagenes/grande.gif)

*Con su cuenta adelantada en la memoria.*

Sale **a los tres minutos** de estar en una escena, por la derecha y con su propia música. Atraviesa las paredes, no le hacen nada los golpes ni las rocas, y no se va. Ni el reloj lo para ni la bomba lo mata.

## Qué les hace daño

| | Amarillo, gris, corredor y volador | Azul | El grande |
|---|---|---|---|
| un golpe | salen lanzados | retrocede | nada |
| una roca encima | mueren | muere | nada |
| el fuego | mueren | muere | nada |
| la bomba | mueren | muere | nada |

![lanzado](../imagenes/lanza_enemigo.gif)

En los cinco normales está comprobado uno por uno en el cartucho ejecutado. En el grande está comprobado el golpe; lo demás está leído en el código.
