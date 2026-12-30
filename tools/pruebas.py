#!/usr/bin/env python3
"""Lo que afirma la web y no es un dibujo, comprobado en el cartucho ejecutado. Cada cosa sale del listado; aqui se pone el estado en la
memoria y se mira que pasa.

    python tools/pruebas.py      las corre todas y dice que ha pasado
"""
import os
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import formatos as F  # noqa: E402
from maquina import EN_VRAM, ENERGIA, ESCENA, MOVILES, PUNTOS, QUE_OBJETO, SUCESOS, VIDAS, VUELTA, Maquina  # noqa: E402

M = Maquina()
M.enciende()
E0 = M.guarda()
ENTRA = 0x4B97                                                         # la escena ya esta pintada


def nuevo(escena=0, opcion=0):
    M.recupera(E0)
    M.empieza(escena, opcion)
    return M


def recien_pintada(escena):
    """La escena en cuanto se enciende la pantalla: las rocas sin suelo aun no han empezado a caer."""
    M.recupera(E0)
    M.al_menu()
    M.elige(0)
    assert M.hasta(VUELTA) is not None
    M.mem[ESCENA] = escena
    assert M.hasta(0x4B9A) is not None
    return M


def sin_enemigos(m, *deja):
    for i in range(2, 9):
        if i not in deja:
            m.mem[m.movil(i) + 5] = m.mem[m.movil(i) + 4] = 0


def en(m, c, f, mira="izquierda"):
    """Gojira en esa casilla, de pie."""
    m.pon(0, 8 + 16 * c, 24 + 16 * f)
    a = MOVILES
    m.mem[a + 4] = 0x80
    m.mem[a + 8] = 0xFE if mira == "izquierda" else 2
    t = 0x5012 if mira == "izquierda" else 0x5016
    m.mem[a + 2] = F.b(t)
    m.pw(a + 14, t)


def limpia(m, dibujo):
    """Otra escena, a mano: diez filas de quince casillas. Las rocas (1) y la D, en sus fichas."""
    for i in range(10):
        for k in range(13):
            m.mem[m.roca(i) + k] = 0
    n = 0
    for f, fila in enumerate(dibujo):
        for c, v in enumerate(fila):
            v = {".": 0, "R": 1, "#": 2, "h": 3, "|": 4, "^": 5, "D": 13}[v]
            d = 0x3861 + 64 * f + 2 * c
            for k, o in enumerate((0, 32, 1, 33)):
                m.vram[d + o] = 0x60 + 4 * (1 if v == 13 else v) + k
            if v in (1, 13):
                a = m.roca(n)
                n += 1
                m.mem[a], m.mem[a + 1], m.mem[a + 2], m.mem[a + 3], m.mem[a + 5] = 24 + 16 * f, 8 + 16 * c, 0xD8, 14, 7 if v == 1 else 14
                m.pw(a + 9, d)


SALA = ["." * 15] * 6
PISO = "#" * 15


def sala(filas, objeto=1, x=8, mira="izquierda", f=8):
    """Una habitacion vacia con lo que digan las dos filas de encima del suelo (o tres), sin enemigos."""
    m = nuevo(0)
    m.vueltas(2)
    sin_enemigos(m)
    limpia(m, ["." * 15] * (9 - len(filas)) + filas + [PISO])
    m.mem[QUE_OBJETO] = objeto
    for k in range(4):                                                 # el dibujo de ese objeto, como en 0x8ACF
        for tercio in (0, 0x800, 0x1000):
            for y in range(8):
                m.vram[tercio + 0x4A0 + 8 * k + y] = F.loseta(0x94 + k, objeto)[0][y]
                m.vram[0x2000 + tercio + 0x4A0 + 8 * k + y] = F.loseta(0x94 + k, objeto)[1][y]
    for i in range(8):
        m.mem[0xE350 + i] = 0xFF                                       # sin puertas
    en(m, x, f, mira)
    return m


def boton(m, vueltas=4, cual="espacio"):
    m.pulsa(cual)
    m.vueltas(vueltas)
    m.pulsa()


def rocas(m):
    """[(columna, fila)] de lo que hay en la pantalla con forma de roca."""
    return [(c, f) for f in range(10) for c in range(15) if m.casilla(c, f) == 0x64]


# ------------------------------------------------------------ las rocas
def empuja():
    """Un golpe a una roca con sitio detras: donde acaba, y donde acaba despues de otro golpe con una pared detras."""
    m = sala(["..#..R........."], x=6)
    boton(m)
    m.vueltas(12)
    uno = rocas(m)
    en(m, 5, 8)
    boton(m)
    m.vueltas(12)
    dos = rocas(m)
    en(m, 4, 8)
    boton(m)
    p = m.puntos()
    m.vueltas(16)
    return uno, dos, rocas(m), m.puntos() - p


def roca_y_hierba():
    """Una roca empujada a un hueco con hierba, y otra a un hueco con escalera."""
    o = []
    for que in "h|":
        m = sala(["....R" + "." * 10, "####" + "#" * 11, "." * 15, "." * 15], x=5, f=5)
        d = 0x3861 + 64 * 6 + 6
        for k, q in enumerate((0, 32, 1, 33)):
            m.vram[d + q] = 0x60 + 4 * (3 if que == "h" else 4) + k
        boton(m)
        m.vueltas(40)
        o.append((m.casilla(3, 6), rocas(m)))
    return o


def aplasta(a_quien):
    """Una roca que cae encima del enemigo de la ficha `a_quien` (0, Gojira). Puntos, vidas perdidas y si queda alguien."""
    m = sala(["....R" + "." * 10, "###.###########", "." * 15, "." * 15], x=5, f=5)
    v = m.mem[VIDAS]
    boton(m)
    p = m.puntos()
    if a_quien:
        a = m.movil(a_quien)
        m.mem[a + 5] = F.b(0x54F7 + a_quien)
        ficha = {2: 0x59FF, 4: 0x5AE7, 6: 0x5B2F, 7: 0x5BBD, 8: 0x60CB}[a_quien]
        m.mem[a], m.mem[a + 1], m.mem[a + 2], m.mem[a + 3], m.mem[a + 4], m.mem[a + 13] = 24 + 16 * 8, 8 + 16 * 3, F.b(ficha + 1), F.b(ficha + 2), 0x80, F.b(ficha)
        m.pw(a + 14, F.W(ficha + 5))
    en(m, 12 if a_quien else 3, 8)
    m.vueltas(3 if a_quien else 0)
    for _ in range(40):
        if a_quien:
            m.mem[a + 1], m.mem[a] = 8 + 16 * 3, 24 + 16 * 8             # que no se vaya
        else:
            en(m, 3, 8)
        m.vueltas(1)
        if m.mem[(m.movil(a_quien)) + 5] == 0x0B:
            m.vueltas(2)
            return m.puntos() - p, v - m.mem[VIDAS]
    return None


# ------------------------------------------------------------ los objetos
def coge(objeto, vueltas=12, prepara=None):
    """Rompe la roca con objeto contra la pared y lo golpea."""
    m = sala(["....#D.........", ], objeto, x=6)
    boton(m)
    m.vueltas(14)
    visto = m.casilla(5, 8)
    antes = m.puntos(), m.mem[ENERGIA]
    if objeto == 2:
        m.mem[ENERGIA] = 5
        antes = antes[0], 5
    if prepara:
        prepara(m)
    if objeto != 6:
        boton(m)
        m.vueltas(vueltas)
    return m, visto, antes


def enemigo(m, i, c, f):
    """El enemigo de la ficha i, ya en la calle."""
    a = m.movil(i)
    ficha = {2: 0x59FF, 4: 0x5AE7, 6: 0x5B2F, 7: 0x5BBD, 8: 0x60CB}[i]
    for k in range(32):
        m.mem[a + k] = 0
    m.mem[a + 32 + 5] = 2 if i in (2, 4) else m.mem[a + 32 + 5]
    m.mem[a], m.mem[a + 1], m.mem[a + 2], m.mem[a + 3], m.mem[a + 4] = 24 + 16 * f, 8 + 16 * c, F.b(ficha + 1), F.b(ficha + 2), 0x80
    m.mem[a + 5] = m.mem[a + 13] = F.b(ficha)
    m.mem[a + 9], m.mem[a + 10], m.mem[a + 11], m.mem[a + 12] = 1, F.b(ficha + 4), 1, F.b(ficha + 3)
    m.pw(a + 14, F.W(ficha + 5))
    return a


def objetos():
    o = {}
    m, v, (p, e) = coge(1, 2)
    a = enemigo(m, 7, 12, 8)
    x = m.mem[a + 1]
    quieto = m.mem[0xE361]
    m.vueltas(100)
    o["reloj"] = v, m.puntos() - p, quieto, m.mem[a + 1] == x
    m.vueltas(quieto - 100 + 20)
    o["reloj"] += (m.mem[a + 1] != x,)
    m, v, (p, e) = coge(2)
    o["corazon"] = v, m.puntos() - p, m.mem[ENERGIA] - e
    m, v, (p, e) = coge(3, 0, lambda m: [enemigo(m, i, c, 8) for i, c in ((2, 10), (4, 11), (6, 12), (7, 13), (8, 14))])
    m.vueltas(3)
    o["bomba"] = v, m.puntos() - p, [i for i in (2, 4, 6, 7, 8) if m.mem[m.movil(i) + 4] & 0x80 and m.mem[m.movil(i) + 5] != 0x0B]
    m = nuevo(0)
    m.vueltas(2)
    sin_enemigos(m)
    antes = [m.casilla(c, f) for c, f in F.puertas(0).values()]
    m.mem[QUE_OBJETO] = 4
    k = next(i for i in range(10) if m.mem[m.roca(i) + 5] == 14)       # la roca con objeto de la escena 1, ya abierta
    a = m.roca(k)
    m.mem[a + 5] = 15
    d = m.w(a + 9)
    for i, q in enumerate((0, 32, 1, 33)):
        m.vram[d + q] = 0x94 + i
    en(m, (m.mem[a + 1] - 8) // 16 + 1, (m.mem[a] - 24) // 16)
    boton(m)
    m.vueltas(3)
    o["llave"] = antes, [m.casilla(c, f) for c, f in F.puertas(0).values()], sum(m.mem[m.roca(i) + 5] in (7, 14) for i in range(10))
    m, v, (p, e) = coge(5)
    o["fuego"] = v, m.mem[0xE026], m.mem[0xE362]
    n = 0
    en(m, 7, 8, "derecha")
    while m.mem[0xE026] == 0x10 and n < 12:
        boton(m, 2)
        m.vueltas(40)
        n += 1
    o["fuego"] += (n,)
    return o


def golpea_al(i, fuego=False):
    """Un golpe (o el fuego) al enemigo de la ficha i: (tipos por los que pasa, puntos)."""
    m = sala(["." * 15], x=8)
    if fuego:
        m.mem[0xE026], m.mem[0xE025], m.mem[0xE362] = 0x10, 0, 6
    enemigo(m, i, 7 if not fuego else 5, 8)
    p, t = m.puntos(), []
    m.pulsa("espacio")
    for k in range(20):
        m.vueltas(1)
        v = m.mem[m.movil(i) + 5]
        if not t or t[-1] != v:
            t.append(v)
        if k == 3:
            m.pulsa()
    return t, m.puntos() - p


# ------------------------------------------------------------ energia, vidas y puntos
def tocado(golpeando):
    """La energia que quita un enemigo en una vuelta, con el punio fuera o sin el."""
    m = sala(["." * 15], x=8)
    enemigo(m, 7, 8, 8)
    m.mem[0xE011] = 0x81 if golpeando else 0
    e = m.mem[ENERGIA]
    o = []
    for _ in range(3):
        m.mem[m.movil(7) + 5], m.mem[m.movil(7) + 1], m.mem[m.movil(7)] = 9, 8 + 16 * 8, 24 + 16 * 8
        if golpeando:
            m.mem[0xE011] = 0x81
        m.vueltas(1)
        o.append(e - m.mem[ENERGIA])
        e = m.mem[ENERGIA]
    return max(o)


def pasa(escena, puerta, energia=40):
    """Gojira encima de esa puerta, ya abierta: (escena a la que va, vidas de mas, puntos)."""
    m = nuevo(escena)
    m.vueltas(2)
    sin_enemigos(m)
    m.mem[ENERGIA] = energia
    v, p = m.mem[VIDAS], m.puntos()
    m.mem[SUCESOS] |= 1
    m.vueltas(1)
    en(m, *F.puertas(escena)[puerta])
    assert m.hasta(ENTRA, tope=2000) is not None, (escena, puerta)
    return m.mem[ESCENA], m.mem[VIDAS] - v, m.puntos() - p


def record_desbordado():
    """999.997 puntos y un golpe a un enemigo de mas: (puntos, record)."""
    m = sala(["...R..........."], x=4)
    for i in range(3):
        m.mem[PUNTOS + i] = 0x99
    m.mem[PUNTOS] = 0x98
    limpia(m, ["." * 15] * 8 + ["..#R..........."] + [PISO])
    en(m, 4, 8)
    boton(m)
    m.vueltas(16)
    return m.puntos(), int("%02x%02x%02x" % tuple(m.mem[0xE305 + 2 - i] for i in range(3)))


def el_grande():
    """Cuando sale, por donde, y si un golpe le hace algo."""
    m = sala(["." * 15], x=2)
    espera = m.w(0xE366)
    m.pw(0xE366, 1)
    m.vueltas(2)
    a = m.movil(9)
    entra = m.mem[a + 1], m.mem[a]
    m.vueltas(5)
    en(m, 8, 8)
    m.pon(9, 8 + 16 * 7, 24 + 16 * 8)
    boton(m, 6)
    return espera, entra, m.mem[a + 5], m.mem[m.movil(10) + 5]


def esc():
    m = nuevo(0)
    m.vueltas(3)
    v = m.mem[VIDAS]
    m.pulsa("esc")
    m.cuadros(12)
    m.pulsa()
    m.vueltas(3)
    return v - m.mem[VIDAS]


def pinchos():
    m = sala(["." * 15], x=5)
    limpia(m, ["." * 15] * 8 + ["." * 15] + ["#####^#########"])
    en(m, 5, 8)
    v = m.mem[VIDAS]
    m.vueltas(12)
    return v - m.mem[VIDAS]


def el_final():
    """La roca de MINIRA rota en la escena 25: (los textos que salen, y si vuelve a la portada)."""
    m = nuevo(24)
    m.vueltas(2)
    k = next(i for i in range(10) if m.mem[m.roca(i) + 5] == 14)
    a = m.roca(k)
    c, f = (m.mem[a + 1] - 8) // 16, (m.mem[a] - 24) // 16
    es = F.escena(24)
    lado = 1 if es[f][c - 1] in (2, 6) else -1
    for q, o in enumerate((0, 32, 1, 33)):                             # una pared detras, para que se rompa
        m.vram[m.w(a + 9) - 2 * lado + o] = 0x68 + q
    en(m, c + lado, f, "izquierda" if lado > 0 else "derecha")
    boton(m)
    assert m.hasta(0x6409, tope=400) is not None
    t = []
    while True:
        r = m.hasta(0x6471, 0x670F, tope=8000)
        if r != 0x6471:
            return t, r == 0x670F
        t.append(" / ".join(x for x in (bytes(m.vram[0x3800 + 32 * i:0x3820 + 32 * i]).decode("ascii", "replace").strip() for i in range(24)) if x))


def nadie_lee_el_comentario():
    """Lo que ha leido el programa, despues de todo lo anterior, del comentario, del dibujo, de LOADING GODZILLAND y de los rellenos (el
    primer byte del primero no cuenta: lo lee la ultima orden del tictac, que no lo usa)."""
    return [hex(a) for a in list(range(0x4068, 0x44A0)) + list(range(0x8239, 0x824F)) + list(range(0x99CA, 0xB000)) + list(range(0xBFA0, 0xC000)) if M.leido[a]]


# ------------------------------------------------------------ el editor
def al_editor(op):
    """EDIT, y dentro la opcion op (0 SCREEN EDIT ... 6 TEST PLAY, 7 EXIT)."""
    M.recupera(E0)
    M.al_menu()
    M.elige(1)
    assert M.hasta(0x83E5) is not None
    return abre(op)


def abre(op):
    m = M
    m.cuadros(4)
    while m.mem[0xE32D] != op:
        m.pulsa("abajo")
        m.cuadros(3)
        m.pulsa()
        m.cuadros(3)
    m.pulsa("espacio")
    assert m.hasta(0x8452) is not None
    m.cuadros(3)
    m.pulsa()
    return m


def casete(m, cinta, *fin):
    """La BIOS del casete, hecha aqui: lo grabado va a `cinta`; con algo dentro, se lee de ella."""
    n, leyendo = 0, bool(cinta)
    while True:
        r = m.hasta(0x00E1, 0x00E4, 0x00E7, 0x00EA, 0x00ED, 0x00F0, 0x00F3, *fin, tope=6000)
        assert r is not None
        if r in fin:
            return r
        if r == 0x00ED:
            cinta.append(m.z.a)
        if r == 0x00E4 and leyendo:
            m.z.a = cinta[n]
            n += 1
        m.z.f &= 0xFE
        m.z.pc, m.z.sp = m.w(m.z.sp), m.z.sp + 2


def edita():
    """Con las teclas: una roca en la primera casilla de la escena 1, salir y mirar los 80 bytes. Devuelve el primero."""
    m = al_editor(0)
    assert m.hasta(0x8A03) is not None
    m.cuadros(3)
    m.pulsa("X", "izquierda")                                          # con X apretada, los cursores cambian la casilla que se pone
    m.cuadros(4)
    m.pulsa()
    m.cuadros(4)
    m.pulsa("espacio")
    m.cuadros(4)
    m.pulsa()
    m.cuadros(3)
    m.pulsa("esc")
    assert m.hasta(0x8380, tope=400) is not None
    m.pulsa()
    return bytes(m.vram[0x500:0x508])


HUECOS = (0x500, 0xD00, 0x1500, 0x2500, 0x2D00, 0x3500)


def escenas_del_editor(m, nuevas=None):
    """Las cincuenta de la VRAM, seguidas; o las pone."""
    o = b""
    for i in range(50):
        d = HUECOS[i // 9] + 80 * (i % 9)
        for k in range(80 if nuevas else 0):
            m.vram[d + k] = nuevas[80 * i + k]
        o += bytes(m.vram[d:d + 80])
    return o


def distintos(a, b):
    """[(escena, byte)] que no son iguales."""
    return [(i // 80 + 1, i % 80) for i in range(4000) if a[i] != b[i]]


def graba_y_carga():
    """Las 50 del cartucho en el editor, grabadas, vueltas a cargar, y despues de pasar por la portada: que bytes cambian cada vez."""
    todo = b"".join(F.crudo(i) for i in range(50))
    m = al_editor(2)
    escenas_del_editor(m, todo)
    cinta = []
    casete(m, cinta, 0x8380)
    m = al_editor(3)
    casete(m, list(todo), 0x8380)
    cargado = escenas_del_editor(m)
    abre(7)
    assert m.hasta(0x670F, tope=2000) is not None
    m.pulsa("espacio")
    assert m.hasta(0x671B) is not None
    m.pulsa()
    assert m.hasta(0x67AC, tope=500) is not None
    return len(cinta), distintos(cinta, todo), distintos(cargado, todo), distintos(escenas_del_editor(m), todo)


if __name__ == "__main__":
    print("empuja:", empuja())
    print("hierba y escalera:", roca_y_hierba())
    print("aplasta:", {i: aplasta(i) for i in (2, 4, 6, 7, 8, 0)})
    print("objetos:", objetos())
    print("golpe:", {i: golpea_al(i) for i in (2, 4, 6, 7, 8)})
    print("fuego:", {i: golpea_al(i, True) for i in (2, 4, 6, 7, 8)})
    print("tocado:", tocado(False), "golpeando:", tocado(True))
    print("puertas mal:", [(n + 1, p) for n in range(50) for p in F.puertas(n) if F.destino(n, p) < 50 and pasa(n, p)[0] != F.destino(n, p)])
    print("pasar con 40, 10 y 0 de energia:", pasa(0, F.DERECHA), pasa(0, F.DERECHA, 10), pasa(0, F.DERECHA, 1))
    print("record:", record_desbordado())
    print("grande:", el_grande())
    print("esc:", esc(), "pinchos:", pinchos())
    print("editor:", edita().hex(), graba_y_carga())
    print("final:", el_final())
    print("leidos:", nadie_lee_el_comentario()[:10])
