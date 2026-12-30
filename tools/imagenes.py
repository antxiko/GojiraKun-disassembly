#!/usr/bin/env python3
"""Los dibujos de la web que salen directamente de la ROM: las cincuenta escenas, el mapa, las casillas, los objetos, los moviles y las letras.
Uso: imagenes.py CARPETA"""
import os
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import formatos as F  # noqa: E402
import vdp  # noqa: E402
from PIL import Image  # noqa: E402

P = vdp.PALETA
FONDO = (40, 40, 52)


def pega(px, x, y, d, color=None):
    for j, f in enumerate(d):
        for i, c in enumerate(f):
            if color is None:
                px[x + i, y + j] = P[c]
            elif c:
                px[x + i, y + j] = color


def escena(n, a_la_vista=False):
    """240 x 160: las quince columnas por diez filas del juego."""
    im = Image.new("RGB", (240, 160))
    px = im.load()
    for f, fila in enumerate(F.montada(n, a_la_vista)):
        for c, v in enumerate(fila):
            pega(px, 16 * c, 16 * f, F.casilla(v, F.objeto(n) or 1))
    if not a_la_vista:                                                 # Gojira es un sprite: verde claro, y sale mirando a la izquierda
        for c, f in F.busca(n, F.GOJIRA)[:1]:
            pega(px, 16 * c, 16 * f, F.sprite(0), P[3])
    return im


def doble(n):
    """Arriba, como se ve al entrar; abajo, lo que esconde: las puertas y el objeto en su sitio."""
    o = Image.new("RGB", (480, 648), FONDO)
    o.paste(escena(n).resize((480, 320), Image.NEAREST), (0, 0))
    o.paste(escena(n, True).resize((480, 320), Image.NEAREST), (0, 328))
    return o


def rotulo(t, color=None):
    """Con las letras del juego."""
    o = Image.new("RGB", (8 * len(t), 8))
    for i, c in enumerate(t):
        d = F.dibujo(ord(c))
        pega(o.load(), 8 * i, 0, [[int(k != 1) for k in f] for f in d] if color else d, color)
    return o


def mapa():
    """Las 49 escenas en siete por siete, con las flechas a la vista. En rojo, el nombre de las dos a las que no lleva ninguna puerta."""
    llegan = {F.destino(n, p) for n in range(49) for p in F.puertas(n)}
    alcanzo, pend = {0}, [0]
    while pend:
        for p in F.puertas(n := pend.pop()):
            d = F.destino(n, p)
            if d not in alcanzo:
                alcanzo.add(d)
                pend.append(d)
    assert len(llegan) == 48
    o = Image.new("RGB", (7 * 248 + 8, 7 * 180 + 8), FONDO)
    for n in range(49):
        x, y = 8 + n % 7 * 248, 8 + n // 7 * 180
        o.paste(rotulo("%d %s" % (n + 1, F.nombre(n)), None if n in alcanzo else P[8]), (x, y))
        o.paste(escena(n, True), (x, y + 10))
    return o


def casillas(cuales, esc=4, que=1):
    o = Image.new("RGB", (len(cuales) * 20 + 4, 20), FONDO)
    for k, v in enumerate(cuales):
        pega(o.load(), 4 + 20 * k, 2, F.casilla(v, que))
    return o.resize((o.width * esc, o.height * esc), Image.NEAREST)


def objetos(esc=4):
    o = Image.new("RGB", (6 * 20 + 4, 20), FONDO)
    for q in range(6):
        pega(o.load(), 4 + 20 * q, 2, F.casilla(F.ROCA_ESPECIAL, q + 1))
    return o.resize((o.width * esc, o.height * esc), Image.NEAREST)


def moviles(cuales, color, esc=4):
    o = Image.new("RGB", (len(cuales) * 20 + 4, 20), FONDO)
    px = o.load()
    for k, n in enumerate(cuales):
        for j in range(16):
            for i in range(16):
                px[4 + 20 * k + i, 2 + j] = (0, 0, 0)
        pega(px, 4 + 20 * k, 2, F.sprite(n), P[color])
    return o.resize((o.width * esc, o.height * esc), Image.NEAREST)


def grande(esc=4):
    """El grande son dos sprites: el de la ficha 9 a la derecha y su otra mitad, 16 puntos a la izquierda."""
    o = Image.new("RGB", (6 * 36 + 4, 20), FONDO)
    px = o.load()
    for k in range(6):
        d = F.b(0x6208 + 2 * k)
        for j in range(16):
            for i in range(32):
                px[4 + 36 * k + i, 2 + j] = (0, 0, 0)
        pega(px, 4 + 36 * k + 16, 2, F.sprite(d), P[F.b(0x6209 + 2 * k) & 15])
        pega(px, 4 + 36 * k, 2, F.sprite(d - 4 if d < 0x66 else d + 4), P[F.b(0x6209 + 2 * k) & 15])
    return o.resize((o.width * esc, o.height * esc), Image.NEAREST)


def letras(esc=3):
    o = Image.new("RGB", (32 * 9 + 1, 2 * 9 + 1), FONDO)
    for k in range(64):
        pega(o.load(), 1 + k % 32 * 9, 1 + k // 32 * 9, F.dibujo(0x20 + k))
    return o.resize((o.width * esc, o.height * esc), Image.NEAREST)


def wao(esc=4):
    """0x4320: las tres letras hechas con asteriscos, cada asterisco un cuadrado."""
    o = Image.new("RGB", (20, 28), (0, 0, 0))
    for i, c in enumerate(F.B(0x4320, 384)):
        if c == 0x2A:
            o.putpixel((2 + i % 16, 2 + i // 16), P[3])
    return o.resize((o.width * 2 * esc, o.height * 2 * esc), Image.NEAREST)


MOVILES = {"gojira": ((0x00, 0x04, 0x08, 0x0C, 0x18, 0x1C, 0x10, 0x14), 3), "enemigo_amarillo": ((0xA8, 0xAC, 0xB0, 0xB4, 0xB8, 0xBC), 11),
           "enemigo_gris": ((0x30, 0x40, 0x34, 0x38, 0x44, 0x3C, 0x48, 0x4C), 14), "enemigo_azul": ((0xC0, 0xC4, 0xC8, 0xCC), 4),
           "enemigo_corredor": ((0x88, 0x8C, 0x90, 0x94, 0xD0, 0xD4), 11), "enemigo_volador": ((0x98, 0x9C, 0xA0, 0xA4), 8), "roca_y_estallido": ((0xD8, 0xDC, 0xE0, 0xE4, 0xE8, 0xEC), 14)}


def main(d):
    os.makedirs(d, exist_ok=True)

    def g(n, im):
        im.convert("P", palette=Image.ADAPTIVE, colors=32).save(os.path.join(d, n + ".png"), optimize=True)
    for n in range(50):
        g("escena_%02d" % (n + 1), doble(n))
        g("escena_%02d_peq" % (n + 1), escena(n))
    m = mapa()
    g("mapa", m)
    m = m.resize((m.width // 2, m.height // 2), Image.BOX)
    g("mapa_peq", m)
    g("casillas", casillas([1, 2, 3, 4, 5, 7]))
    g("flechas", casillas(F.PUERTAS))
    g("objetos", objetos())
    for n, (c, color) in MOVILES.items():
        g(n, moviles(c, color))
    g("grande_dibujos", grande())
    g("letras", letras())
    g("wao", wao())


if __name__ == "__main__":
    main(sys.argv[1])
