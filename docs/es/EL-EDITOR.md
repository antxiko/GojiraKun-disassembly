# El editor

![el menú](../imagenes/editor_menu.png)

El cartucho lleva **un editor de pantallas entero**: el mismo formato y las mismas piezas que usan las suyas. Caben cincuenta.

![editar](../imagenes/editor_escena.png)

*La escena 1 del juego, cargada en el editor. Aquí se ven las flechas y el objeto escondidos.*

![poniendo piezas](../imagenes/editor.gif)

## Las teclas

| | |
|---|---|
| cursores | mueven el recuadro |
| barra, Z o botón A | pone la pieza de arriba |
| TAB | borra |
| X o botón B, con izquierda o derecha | cambia la pieza |
| X o botón B, con arriba o abajo | con la pieza del objeto elegida, cambia de objeto |
| ESC | acaba y guarda |

## El menú

- **SCENE SELECT** no hace nada al pulsarlo: el número se cambia con izquierda y derecha estando encima.
- **SCENE SAVE, LOAD y VERIFY** graban, cargan y comparan las cincuenta de golpe, en casete: 4.000 bytes.
- **SCENE COPY** copia una escena encima de otra.

![copiar](../imagenes/editor_copia.png)

- **TEST PLAY** juega la escena elegida, sin gastar vidas ni sumar puntos.

## Lo que tiene en cuenta

En una partida solo valen **nueve rocas, una roca con objeto, dos casas y una flecha de cada clase**. Si pones más, al jugar desaparecen las que sobran (`monta_escena`, 0x5202).

Tus escenas no están en la RAM: viven en **la memoria de vídeo**, en los huecos de las letras que la partida no usa. Solo pasan por la RAM para dejar sitio a la portada y para ir al casete.
