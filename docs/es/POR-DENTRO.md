# Por dentro

## Rehacer la ROM

La imagen no se distribuye. Con la tuya en la raíz como `gojirakun.rom` (32.768 bytes, sha1 `d6b6cb3d85b991f8adf2e07a0e8e74b586741d12`):

    make comprueba    # el sha256 del volcado
    make              # trazado, listado, reensamblado byte a byte y comprobaciones
    make test         # las pruebas (las del juego necesitan gcc y una BIOS de MSX)
    make web          # las páginas, con Jekyll

Cien bytes del cartucho son datos de contacto y **no están en el listado**: `make verify` los toma de tu ROM.

## Las cifras

| | |
|---|---|
| bytes del cartucho | 32.768 |
| de ellos, código | 12.080 |
| y datos, con nombre | 20.688 |
| bytes sin identificar | 0 |
| instrucciones | 5.713 |
| instrucciones comentadas | 2.329 (40,8 %) |
| rutinas y etiquetas | 745 |

De esos comentarios, 1.237 están escritos a mano. Los demás salen de una tabla con el nombre de cada variable, de cada campo de las fichas y de cada rutina de la BIOS.

## Una escena en 80 bytes

Diez filas de ocho bytes, **dos casillas por byte**. Son dieciséis por fila y se pintan quince. La que sobra en la primera fila dice qué objeto lleva la escena. La escena *n* está en 0xB000 + 80 x (*n* - 1) (`datos_de_escena`, 0x5487).

| Valor | Casilla |
|---|---|
| 0 | nada |
| 1 | roca |
| 2 y 6 | piedra |
| 3 | hierba |
| 4 | enredadera |
| 5 | pinchos |
| 7 | casa de los enemigos |
| 8, 9, A, B | flechas: arriba, abajo, izquierda y derecha |
| C | Gojira |
| D | roca con objeto |

Cada casilla son cuatro letras seguidas del juego de caracteres, así que pintarla es multiplicar por cuatro (`pinta_casilla`, 0x5468).

## Una vuelta

`vuelta` (0x450D) se repite 20 veces por segundo, cada tres interrupciones:

1. `mueve_moviles` (0x5026): doce fichas de 32 bytes, cada una con un tipo. Una tabla de veinte direcciones dice qué rutina le toca (`mueve_ficha`, 0x502C).
2. `choques` (0x5503): Gojira y su golpe contra los demás.
3. `mueve_rocas` (0x501E): diez fichas de 13 bytes.
4. `choques_rocas` (0x56D8).
5. Lo que haya pasado: sin rocas (`ensena_puertas`, 0x623F), en una flecha (`cruza_puerta`, 0x62B0), sin vidas (`game_over`, 0x63CA) o MINIRA (`final`, 0x63F7).

Chocar es **cambiar de tipo**: una tabla dice en qué se convierte cada uno (`choque`, 0x5542). Por eso el azul no se puede lanzar: su casilla de la tabla pone otra cosa.

## Rocas que son fondo

Una roca quieta son letras del fondo y no gasta sprites. Cuando se mueve se borra y pasa a ser un sprite (`roca_arranca`, 0x5E32), y al pararse vuelve a ser fondo (`roca_se_para`, 0x5F93), apuntando si tapaba una enredadera.

## Veintidós sprites

El MSX solo pinta cuatro sprites en cada línea. `cada_cuadro` (0x45D5) los manda un cuadro en un orden y el siguiente al revés, y así, si hay más de cuatro, parpadean en vez de faltar siempre los mismos.

## El sonido

`musica` (0x8E92) lleva cinco voces para los tres canales: dos de música y tres de efectos, y la que va detrás tapa a la de delante. Las partituras tienen 26 órdenes y usan 15. Es la misma familia de programa que en otros juegos de Compile de esos años: comparado con nuestros listados, coinciden trozos enteros de código con [Lunar Ball](https://antxiko.github.io/LunarBall-disassembly/es/).

## El azar

Es el registro R del Z80, que cambia con cada instrucción. Decide por qué casa sale un enemigo (`elige_casa`, 0x5DEA) y si golpea (`dispara`, 0x5D19).

## La memoria

| Zona | Qué hay |
|---|---|
| 0xE001 | los doce móviles: Gojira, su golpe y los demás |
| 0xE180 | las diez rocas |
| 0xE20E | las cinco voces del sonido |
| 0xE300 | el mando |
| 0xE301 | lo que ha pasado en esta vuelta |
| 0xE302, 0xE305 | los puntos y el récord |
| 0xE30A, 0xE30F | la escena y las vidas |
| 0xE336 | la energía |
| 0xE34E | el objeto de la escena |
| 0xE366 | lo que falta para que salga el grande |

La pila empieza en 0xEFFF. El juego cuelga su rutina en H.KEYI (0xFD9A) y no deja volver a la BIOS: saca él mismo los registros.
