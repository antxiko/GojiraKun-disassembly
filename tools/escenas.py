#!/usr/bin/env python3
"""Los GIF y las pantallas de la web: el cartucho ejecutado, con el estado puesto en la memoria para llegar antes a cada escena.
Uso: escenas.py CARPETA_GIF CARPETA_IMAGENES [nombre...]"""
import os
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import formatos as F  # noqa: E402
import pruebas as Q  # noqa: E402
from maquina import ENERGIA, QUE_OBJETO, SUCESOS, VIDAS, VUELTA, imagen  # noqa: E402

M = Q.M
MS = 1000 / 59.92                                                      # el cuadro del MSX japones


def pantalla(ruta):
    imagen(M.indices()).resize((512, 384), 0).save(ruta)


class Graba:
    def __init__(self, nombre, recorte=None, esc=2, cada=3):
        self.n, self.r, self.e, self.c, self.t = nombre, recorte, esc, cada, []
        M.cuadros(2)                                                   # que los sprites lleguen a la pantalla

    def foto(self):
        im = imagen(M.indices())
        if self.r:
            im = im.crop(self.r)
        im = im.resize((im.width * self.e, im.height * self.e), 0)
        if self.t and self.t[-1][1].tobytes() == im.tobytes():
            return
        self.t.append((M.cuadro, im))

    def cuadros(self, n, *finales):
        """n cuadros, una foto cada `cada`. Si pasa por una de `finales`, lo devuelve."""
        fin = M.cuadro + n
        while M.cuadro < fin:
            self.foto()
            q = M.hasta(*finales, tope=self.c) if finales else M.cuadros(self.c)
            if q is not None:
                return q
        return None

    def pulsa(self, n, *t):
        M.pulsa(*t)
        q = self.cuadros(n)
        M.pulsa()
        return q

    def guarda(self, carpeta, pausa=60):
        fin = M.cuadro + pausa
        cs = [round(t * MS / 10) for t, _ in self.t] + [round(fin * MS / 10)]
        d = [max(2, b - a) * 10 for a, b in zip(cs, cs[1:])]
        ims = [i for _, i in self.t]
        ims[0].save(os.path.join(carpeta, self.n + ".gif"), save_all=True, append_images=ims[1:], duration=d, loop=0, optimize=False, disposal=1)
        print("%-22s %4d fotos %6.1f s" % (self.n, len(ims), sum(d) / 1000), flush=True)


def titulo(c, d):
    M.recupera(Q.E0)
    M.cuadros(3)
    im = imagen(M.indices())
    im.resize((512, 384), 0).save(os.path.join(d, "portada.png"))
    im.crop((40, 12, 216, 64)).resize((528, 156), 0).save(os.path.join(d, "logotipo.png"))


def menu(c, d):
    M.recupera(Q.E0)
    M.al_menu()
    g = Graba("menu")
    g.cuadros(30)
    for t in ("abajo", "abajo", "arriba", "arriba"):
        g.pulsa(5, t)
        g.cuadros(30)
    g.guarda(c, 5)


def partida(c, d):
    """La escena 1: la primera roca, a golpes hasta el borde, y por la escalera abajo. Con un solo enemigo."""
    m = Q.nuevo(0)
    m.vueltas(2)
    pantalla(os.path.join(d, "escena_1.png"))
    Q.sin_enemigos(m, 6)
    g = Graba("partida")
    g.cuadros(20)
    for _ in range(12):
        if not any(m.mem[m.roca(i) + 5] == 7 and m.mem[m.roca(i)] == 24 for i in range(10)):
            break
        g.pulsa(6, "espacio")
        g.cuadros(15)
        while m.mem[0xE002] > 8 and m.casilla((m.mem[0xE002] - 8) // 16 - (m.mem[0xE002] % 16 == 8), 0) != 0x64 and m.mem[m.roca(0) + 5] != 10:
            if g.pulsa(3, "izquierda") or m.cuadro > 6000:
                break
            if m.mem[0xE002] <= 42:
                break
    while m.mem[0xE002] > 41:
        g.pulsa(3, "izquierda")
    g.pulsa(90, "abajo")
    g.pulsa(50, "derecha")
    g.guarda(c)


def camina(c, d):
    m = Q.sala(["|" + "." * 14, "|" + "." * 14, "|" + "." * 14], x=4)
    g = Graba("camina", (0, 100, 128, 192), 3)
    g.pulsa(97, "izquierda")
    g.pulsa(48, "arriba")
    g.pulsa(48, "abajo")
    g.pulsa(97, "derecha")
    g.guarda(c, 5)
    return m


def golpea(c, d):
    Q.sala(["#..R...........", ], x=4)
    g = Graba("rompe_roca", (0, 120, 160, 192), 3)
    g.cuadros(20)
    for _ in range(2):
        g.pulsa(9, "espacio")
        g.cuadros(25)
        g.pulsa(24, "izquierda")
    g.pulsa(9, "espacio")
    g.cuadros(60)
    g.guarda(c)


def cae(c, d):
    m = Q.sala(["....R" + "." * 10, "####" + "#" * 11, "." * 15, "." * 15], x=5, f=5)
    for f in (6, 7):
        for k, q in enumerate((0, 32, 1, 33)):
            m.vram[0x3861 + 64 * f + 6 + q] = 0x6C + k
    g = Graba("roca_y_hierba", (0, 84, 160, 192), 3)
    g.cuadros(20)
    g.pulsa(9, "espacio")
    g.cuadros(100)
    g.guarda(c)


def aplasta(nombre, i, c):
    m = Q.sala(["....R" + "." * 10, "###.###########", "." * 15, "." * 15], x=5, f=5)
    if i:
        Q.enemigo(m, i, 3, 8)
    g = Graba(nombre, (0, 84, 160, 192), 3)
    a = m.movil(i)
    g.cuadros(4)
    m.pulsa("espacio")
    for k in range(60):
        g.foto()
        if k == 3:
            m.pulsa()
        if k > 4 and not i and m.mem[a + 5] == 1:                      # Gojira se pone debajo
            Q.en(m, 3, 8)
        if i and m.mem[a + 5] == F.b(0x54F7 + i):
            m.mem[a + 1], m.mem[a] = 8 + 16 * 3, 24 + 16 * 8
        if m.mem[a + 5] == 0x0B:
            break
        m.vueltas(1)
    g.cuadros(45)
    g.guarda(c)


def aplasta_enemigo(c, d):
    aplasta("aplasta_enemigo", 4, c)


def aplasta_gojira(c, d):
    aplasta("aplasta_gojira", 0, c)


def pinchos(c, d):
    m = Q.sala(["." * 15], x=5)
    Q.limpia(m, ["." * 15] * 9 + ["####^^#########"])
    Q.en(m, 7, 8)
    g = Graba("pinchos", (0, 120, 160, 192), 3)
    g.cuadros(10)
    g.pulsa(60, "izquierda")
    g.cuadros(20)
    g.guarda(c)


def persigue(nombre, i, c, n=330):
    """Un enemigo solo, persiguiendo por la escena 1."""
    m = Q.nuevo(0)
    m.vueltas(2)
    Q.sin_enemigos(m)
    Q.enemigo(m, i, 13, 0)
    g = Graba(nombre)
    g.cuadros(20)
    g.pulsa(90, "derecha")
    g.cuadros(n - 110)
    g.guarda(c)


def enemigo_1(c, d):
    persigue("persigue_amarillo", 2, c)


def enemigo_2(c, d):
    persigue("persigue_gris", 4, c)


def enemigo_3(c, d):
    persigue("persigue_azul", 6, c)


def enemigo_4(c, d):
    persigue("persigue_corredor", 7, c, 240)


def enemigo_5(c, d):
    persigue("persigue_volador", 8, c)


def fogonazo(c, d):
    m = Q.sala(["." * 15], x=5)
    Q.enemigo(m, 4, 9, 8)
    g = Graba("fogonazo", (32, 120, 192, 192), 3)
    g.cuadros(140)
    g.guarda(c)


def lanza(nombre, i, c):
    m = Q.sala(["." * 15, "." * 15, "." * 15], x=6)
    Q.enemigo(m, i, 3, 8)
    g = Graba(nombre, (0, 84, 192, 192), 3)
    a = m.movil(i)
    m.mem[a + 1] = m.mem[0xE002] - 26
    g.foto()
    g.pulsa(9, "espacio")
    g.cuadros(50)
    g.guarda(c)


def lanzado(c, d):
    lanza("lanza_enemigo", 2, c)


def empujado(c, d):
    lanza("empuja_azul", 6, c)


def grande(c, d):
    m = Q.nuevo(0)
    m.vueltas(2)
    Q.sin_enemigos(m)
    m.pw(0xE366, 1)
    g = Graba("grande")
    g.cuadros(300)
    g.guarda(c)


def coge(objeto, nombre, c, n=80, prepara=None, antes=None):
    m = Q.sala(["....#D........."], objeto, x=6)
    if antes:
        antes(m)
    g = Graba(nombre)
    g.cuadros(20)
    g.pulsa(9, "espacio")
    g.cuadros(60)
    if prepara:
        prepara(m)
    g.pulsa(9, "espacio")
    g.cuadros(n)
    return m, g


def banda(m):
    for i, x in ((2, 10), (4, 11), (6, 12), (7, 13), (8, 14)):
        Q.enemigo(m, i, x, 8)


def reloj(c, d):
    _, g = coge(1, "objeto_reloj", c, 90, lambda m: (Q.enemigo(m, 7, 12, 8), Q.enemigo(m, 6, 10, 8)))
    M.mem[0xE361] = 1                                                  # que se acabe ya
    g.cuadros(40)
    g.guarda(c)


def pierde(m, queda):
    """Que lo toquen con esa energia, para que la barra se vuelva a pintar."""
    m.mem[ENERGIA] = queda + 1
    m.mem[0xE00E], m.mem[0xE006] = 1, 3
    m.vueltas(2)


def corazon(c, d):
    _, g = coge(2, "objeto_corazon", c, antes=lambda m: pierde(m, 12))
    g.guarda(c)


def bomba(c, d):
    _, g = coge(3, "objeto_bomba", c, 70, banda)
    g.guarda(c)


def llave(c, d):
    m = Q.nuevo(48)                                                    # la 49 lleva una llave
    m.vueltas(2)
    Q.sin_enemigos(m)
    k = next(i for i in range(10) if m.mem[m.roca(i) + 5] == 14)
    a = m.roca(k)
    x, y = (m.mem[a + 1] - 8) // 16, (m.mem[a] - 24) // 16
    for q, o in enumerate((0, 32, 1, 33)):                             # una pared detras de la roca, para que se rompa
        m.vram[m.w(a + 9) + 2 + o] = 0x68 + q
    Q.en(m, x - 1, y, "derecha")
    g = Graba("objeto_llave")
    g.cuadros(20)
    g.pulsa(9, "espacio")
    g.cuadros(60)
    g.pulsa(9, "espacio")
    g.cuadros(70)
    g.guarda(c)


def fuego(c, d):
    m, g = coge(5, "objeto_fuego", c, 20)
    for i, x in ((2, 9), (6, 12)):
        Q.enemigo(m, i, x, 8)
    Q.en(m, 5, 8, "derecha")
    for _ in range(2):
        g.pulsa(9, "espacio")
        g.cuadros(40)
    g.guarda(c)


def puertas(c, d):
    """La ultima roca de la escena 1, y salir por la flecha de la derecha."""
    m = Q.nuevo(0)
    m.vueltas(2)
    Q.sin_enemigos(m)
    x, y = 10, 4
    for i in range(10):                                                # solo queda esa, y con una pared al lado para que se rompa
        a = m.roca(i)
        if m.mem[a + 5] and (m.mem[a + 1], m.mem[a]) != (8 + 16 * x, 24 + 16 * y):
            for o in (0, 32, 1, 33):
                m.vram[m.w(a + 9) + o] = 0x60
            m.mem[a + 5] = 0
    assert m.casilla(x, y) == 0x64
    for q, o in enumerate((0, 32, 1, 33)):
        m.vram[0x3861 + 64 * y + 2 * (x + 1) + o] = 0x68 + q
    Q.en(m, x - 1, y, "derecha")
    m.mem[ENERGIA] = 12
    g = Graba("puertas")
    g.cuadros(20)
    g.pulsa(9, "espacio")
    g.cuadros(70)
    Q.en(m, 4, y, "derecha")                                           # por la derecha hay pinchos: se entra por el otro lado
    g.pulsa(50, "derecha")
    assert g.cuadros(900, 0x4B97) is not None
    g.cuadros(30)
    g.guarda(c)


def game_over(c, d):
    m = Q.sala(["." * 15], x=5)
    m.mem[VIDAS] = 1
    Q.limpia(m, ["." * 15] * 9 + ["####^^#########"])
    Q.en(m, 6, 8)
    g = Graba("game_over")
    g.pulsa(40, "izquierda")
    g.cuadros(420, 0x44FE)
    g.guarda(c)


def pausa(c, d):
    m = Q.nuevo(2)
    m.vueltas(3)
    g = Graba("pausa")
    g.cuadros(20)
    m.pulsa("stop")
    g.cuadros(6)
    m.pulsa()
    g.cuadros(120)
    m.pulsa("stop")
    g.cuadros(6)
    m.pulsa()
    g.cuadros(20)
    g.guarda(c)


def final(c, d):
    m = Q.nuevo(24)
    m.vueltas(2)
    k = next(i for i in range(10) if m.mem[m.roca(i) + 5] == 14)
    a = m.roca(k)
    x, y = (m.mem[a + 1] - 8) // 16, (m.mem[a] - 24) // 16
    es = F.escena(24)
    lado = 1 if es[y][x + 1] == 0 else -1
    for q, o in enumerate((0, 32, 1, 33)):
        m.vram[m.w(a + 9) - 2 * lado + o] = 0x68 + q
    Q.en(m, x + lado, y, "izquierda" if lado > 0 else "derecha")
    g = Graba("minira")
    g.cuadros(20)
    g.pulsa(9, "espacio")
    g.cuadros(120)
    g.guarda(c)
    m.hasta(0x6471, tope=2000)
    g = Graba("creditos", (24, 60, 232, 156), 2, 7)
    while g.cuadros(60000, 0x670F) is None:
        pass
    g.guarda(c)


def editor(c, d):
    m = Q.al_editor(0)
    m.hasta(0x8A03)
    g = Graba("editor")
    g.cuadros(20)
    m.pulsa("X")
    g.cuadros(10)
    for _ in range(4):
        m.pulsa("X", "izquierda")
        g.cuadros(4)
        m.pulsa("X")
        g.cuadros(12)
    m.pulsa()
    g.cuadros(10)
    for t in ("abajo", "abajo", "abajo", "derecha", "derecha", "derecha"):
        g.pulsa(4, t)
        g.cuadros(6)
    for _ in range(6):
        g.pulsa(6, "espacio")
        g.pulsa(4, "derecha")
        g.cuadros(6)
    g.guarda(c)


def editor_menu(c, d):
    M.recupera(Q.E0)
    M.al_menu()
    M.elige(1)
    M.hasta(0x83E5)
    M.cuadros(10)
    pantalla(os.path.join(d, "editor_menu.png"))
    m = Q.abre(5)
    m.hasta(0x85ED)
    m.cuadros(10)
    pantalla(os.path.join(d, "editor_copia.png"))
    m = Q.al_editor(0)
    Q.escenas_del_editor(m, b"".join(F.crudo(i) for i in range(50)))
    m.hasta(0x8A03)
    m.cuadros(10)
    pantalla(os.path.join(d, "editor_escena.png"))


ESCENAS = (titulo, menu, partida, camina, golpea, cae, aplasta_enemigo, aplasta_gojira, pinchos, enemigo_1, enemigo_2, enemigo_3, enemigo_4, enemigo_5, fogonazo,
           lanzado, empujado, grande, reloj, corazon, bomba, llave, fuego, puertas, game_over, pausa, final, editor, editor_menu)

if __name__ == "__main__":
    for e in ESCENAS:
        if len(sys.argv) < 4 or e.__name__ in sys.argv[3:]:
            e(sys.argv[1], sys.argv[2])
