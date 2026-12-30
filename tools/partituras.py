#!/usr/bin/env python3
"""Las diecisiete partituras, recorridas orden a orden para saber que bytes ocupa cada una. Sin dependencias.
    python tools/partituras.py     las cuenta y dice que ordenes usan"""
import os
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import formatos as F  # noqa: E402

TABLA, SONIDOS = 0x94DC, 17
PARAMETROS = {0x80: 2, 0x81: 3, 0x82: 0, 0x83: 1, 0x84: 0, 0x85: 0, 0x86: 1, 0x87: 1, 0x88: 1, 0x89: 1, 0x8A: 1, 0x8B: 1, 0x8C: 0,
              0x8D: 2, 0x8E: 1, 0x8F: 1, 0x90: 2, 0x91: 3, 0x92: 3, 0x93: 1, 0x94: 2, 0x95: 1, 0x96: 2, 0x97: 5, 0x98: 3, 0x99: 0}


def cabecera(n):
    """[(voz, los diez bytes de la ficha, o un cero si solo la calla)] del sonido n (0x9332), y donde acaba."""
    a = F.W(TABLA + 2 * n)
    k, a = F.b(a), a + 1
    o = []
    for _ in range(k):
        v = F.b(a)
        d = F.B(a + 1, 10 if F.b(a + 1) else 1)
        o.append((v, d))
        a += 1 + len(d)
    return o, a


def recorre(a, visto, ordenes):
    """Apunta en `visto` todos los bytes a los que se llega desde a."""
    pend, hechos = [(a, False)], set()
    while pend:
        a, desliza = pend.pop()
        while (a, desliza) not in hechos and a < 0xC000:
            hechos.add((a, desliza))
            v = F.b(a)
            visto.add(a)
            a += 1
            if v < 0x80:
                if desliza:
                    visto.add(a)
                    a += 1
                if F.b(a) < 0xDF:
                    continue
                v = F.b(a)
                visto.add(a)
                a += 1
            if v >= 0xDF:
                if v == 0xDF:
                    visto.add(a)
                    a += 1
                continue
            ordenes.setdefault(v, []).append(a - 1)
            p = PARAMETROS[v]
            visto.update(range(a, a + p))
            if v == 0x80:
                a = F.W(a)
                continue
            if v in (0x82, 0x99):                                      # 99: la voz ya la ha cambiado la orden 8B de antes
                break
            if v in (0x81, 0x96, 0x97):
                pend.append((F.W(a + p - 2), desliza))
            desliza = v == 0x84 or desliza and v != 0x85
            a += p


def todas():
    """{sonido: (primer byte, detras del ultimo)}, los bytes usados y {orden: sitios}"""
    ambito, visto, ordenes = {}, set(), {}
    for n in range(1, SONIDOS + 1):
        c, fin = cabecera(n)
        m = set(range(F.W(TABLA + 2 * n), fin))
        for _, d in c:
            if len(d) == 10:
                recorre(d[8] | d[9] << 8, m, ordenes)
        ambito[n] = min(m), max(m) + 1
        visto |= m
    return ambito, visto, ordenes


if __name__ == "__main__":
    am, vi, od = todas()
    for n_, (x, y) in am.items():
        print("%2X  %04X-%04X" % (n_, x, y), [(v, d.hex()) for v, d in cabecera(n_)[0]])
    print({hex(k): len(v) for k, v in sorted(od.items())})
    print("sin usar:", [hex(a) for a in range(min(vi), max(vi)) if a not in vi][:80], hex(max(vi) + 1))
