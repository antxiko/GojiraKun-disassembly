#!/usr/bin/env python3
"""Lo que hay en la ROM de Gojira-kun, leido con las mismas reglas que el juego. Sin dependencias."""
import os

RAIZ = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
with open(os.path.join(RAIZ, "gojirakun.rom"), "rb") as _f:
    ROM = _f.read()


def b(a):
    return ROM[a - 0x4000]


def W(a):
    return b(a) | b(a + 1) << 8


def B(a, n):
    return ROM[a - 0x4000:a - 0x4000 + n]


ESCENAS, FILAS, COLUMNAS = 50, 10, 15                                  # 49 se juegan; la 50 no tiene puerta que lleve a ella
VACIO, PIEDRA, MURO, SUELO, ESCALERA, CIMA, BASE, ENEMIGO = range(8)
ARRIBA, ABAJO, IZQUIERDA, DERECHA, GOJIRA, ROCA_ESPECIAL = 8, 9, 10, 11, 12, 13
PUERTAS = (ARRIBA, ABAJO, IZQUIERDA, DERECHA)
PASO = {ARRIBA: -7, ABAJO: 7, IZQUIERDA: -1, DERECHA: 1}               # 0x4F7F: F9, 07, FF, 01
# por que borde se sale, que escenas estan en el, y cuanto se suma para entrar por el otro lado: 0x62C3
BORDES = {ARRIBA: (0x63AE, 0x2A), ABAJO: (0x63B5, -0x2A), IZQUIERDA: (0x63BC, 6), DERECHA: (0x63C3, -6)}


def crudo(n):
    """0x5492: 80 bytes en 0xB000 + 80 * n."""
    return B(0xB000 + 80 * n, 80)


def nibbles(n):
    """0x5202: diez filas de ocho bytes, dos casillas por byte y primero la mitad alta. La decimosexta de la primera fila es el objeto."""
    d = crudo(n)
    return [[v for x in d[8 * f:8 * f + 8] for v in (x >> 4, x & 15)] for f in range(FILAS)]


def escena(n):
    return [f[:COLUMNAS] for f in nibbles(n)]


def objeto(n):
    """0x52E6: los tres bits bajos de la casilla que sobra en la primera fila."""
    return nibbles(n)[0][15] & 7


def busca(n, que):
    """Las casillas (columna, fila) con ese numero, en el orden en que las lee el juego."""
    return [(c, f) for f, fila in enumerate(escena(n)) for c, v in enumerate(fila) if v == que]


def puertas(n):
    """La ultima de cada clase no: el juego se queda con la primera (0x53C7)."""
    return {p: busca(n, p)[0] for p in PUERTAS if busca(n, p)}


def destino(n, puerta):
    """0x62B0: siete escenas por fila, y los bordes se tocan."""
    lista, salto = BORDES[puerta]
    return n + (salto if n in B(lista, 7) else PASO[puerta])


def nombre(n):
    """0x625E: el nombre de la escena; la ultima letra lleva el bit 7."""
    a = 0x8D5D
    for _ in range(n):
        while not b(a) & 0x80:
            a += 1
        a += 1
    t = ""
    while True:
        t += chr(b(a) & 0x7F)
        a += 1
        if b(a - 1) & 0x80:
            return t


def montada(n, a_la_vista=False):
    """0x5202: las casillas que se pintan al entrar. Hasta nueve rocas, dos casas y una roca con objeto, que se disfraza; las puertas y Gojira no se
    pintan. Con `a_la_vista`, tambien lo escondido."""
    quedan = {PIEDRA: 9, ENEMIGO: 2, ROCA_ESPECIAL: 1, GOJIRA: 1, ARRIBA: 1, ABAJO: 1, IZQUIERDA: 1, DERECHA: 1}
    o = []
    for fila in escena(n):
        o.append([])
        for v in fila:
            if v in quedan:
                quedan[v] -= 1
                if quedan[v] < 0:
                    v = VACIO
            if not a_la_vista:
                v = PIEDRA if v == ROCA_ESPECIAL else VACIO if v > ENEMIGO else v
            o[-1].append(v if v < 14 else VACIO)
    return o


def loseta(c, que=1):
    """Ocho lineas de puntos y ocho de color de la letra c, con el objeto `que` (1 a 6) puesto en las 94-97 (0x8ACF)."""
    if 0x94 <= c < 0x98:
        a = 0x7A43 + 32 * (que - 1) + 8 * (c - 0x94)
        return B(a, 8), B(a + 0xC0, 8)
    return B(0x7103 + 8 * c, 8), B(0x75A3 + 8 * c, 8)


def dibujo(c, que=1):
    p, q = loseta(c, que)
    return [[(k >> 4 if v >> (7 - i) & 1 else k & 15) or 1 for i in range(8)] for v, k in zip(p, q)]


def casilla(v, que=1):
    """0x5468: 16 x 16 puntos; cuatro letras seguidas desde 60 + 4 * v: arriba izquierda, abajo izquierda, arriba derecha y abajo derecha."""
    t = [dibujo(0x60 + 4 * v + k, que) for k in range(4)]
    return [t[0][y] + t[2][y] for y in range(8)] + [t[1][y] + t[3][y] for y in range(8)]


def lista_sprites():
    """0x824F: (numero, numero del que va en espejo o 0)."""
    o, a = [], 0x824F
    while b(a) != 0xFF:
        o.append((b(a), b(a + 1)))
        a += 2
    return o


def sprite(n):
    """El dibujo n de la tabla de sprites como lo deja 0x81A3: 16 x 16, 32 bytes en 0x6C03 + 32 * puesto, y el espejo dado la vuelta."""
    for i, (d, e) in enumerate(lista_sprites()):
        if n in (d, e or None):
            x = B(0x6C03 + 32 * i, 32)
            f = [[x[y + 16 * (k > 7)] >> (7 - k % 8) & 1 for k in range(16)] for y in range(16)]
            return [r[::-1] for r in f] if n != d else f
    raise KeyError(n)
