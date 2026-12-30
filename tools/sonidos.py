#!/usr/bin/env python3
"""Los diecisiete sonidos, sacados ejecutando la rutina que los pide (0x9309) y la de cada cuadro (0x8E92) sesenta veces por segundo. Lo que
escriben en el PSG va a tools/psg_sintesis.py.

Uso: sonidos.py <carpeta_mp3>
"""
import os
import sys

AQUI = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, AQUI)
import formatos as F  # noqa: E402
from bios import Msx  # noqa: E402

# (nombre, numero, cuadros hasta cortarlo, o None si acaba solo)
PIEZAS = [("musica_final", 0x01, 3600), ("musica_partida", 0x02, 3000), ("musica_escena_pasada", 0x04, None), ("musica_grande", 0x05, 1200), ("musica_game_over", 0x06, None),
          ("fx_sin_uso_07", 0x07, None), ("fx_tocado", 0x08, None), ("fx_roca", 0x09, None), ("fx_golpe", 0x0A, None), ("fx_pasos", 0x0B, None), ("fx_puertas", 0x0C, None),
          ("fx_estallido", 0x0D, None), ("fx_roca_rota", 0x0E, None), ("fx_objeto", 0x0F, None), ("fx_sin_uso_10", 0x10, None), ("fx_tictac", 0x11, 180)]
CALLA = [(8, 0), (9, 0), (10, 0)]


class Motor(Msx):
    def __init__(self):
        super().__init__(F.ROM, 0x4000)
        self.escr = []
        self.llama(0x92ED)

    def _bios(self):
        if self.pc == 0x0093:
            self.escr.append((self.a & 15, self.e))
        super()._bios()

    def pide(self, n):
        self.a = n
        self.llama(0x9309)

    def cuadro(self):
        self.escr = []
        self.llama(0x8E92)
        return self.escr


def captura(n, corte=None):
    m = Motor()
    if n == 0x11:
        m.mem[0xE2BF] = 6                                              # las dos marcas del reloj de arena
    m.pide(n)
    out = []
    while any(m.mem[0xE20E + 35 * v] for v in range(5)) and len(out) != corte:
        out.append(m.cuadro())
        assert len(out) < 6000, n
    return out


def acaba_en(n, limite=600):
    """El sonido que suena `limite` cuadros despues, en la voz 0 o la 1: para ver quien pide a quien."""
    m = Motor()
    m.pide(n)
    for _ in range(limite):
        m.cuadro()
    return m.mem[0xE20E + 0x1D] if m.mem[0xE20E] else m.mem[0xE20E + 35 + 0x1D]


def mp3s(carpeta):
    import psg_sintesis as ps
    os.makedirs(carpeta, exist_ok=True)
    for nombre, n, corte in PIEZAS:
        c = captura(n, corte)
        assert not ps.sonido_mudo(c), nombre
        print("%-22s %02X %5d cuadros, %.2f s" % (nombre, n, len(c), len(c) / 60), flush=True)
        ps.a_mp3(ps.sintetiza(c + [CALLA] + [[]] * 20, 60, {7: 0xB8}), os.path.join(carpeta, nombre + ".mp3"))


if __name__ == "__main__":
    mp3s(sys.argv[1])
