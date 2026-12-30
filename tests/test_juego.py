"""El cartucho ejecutado en nuestro emulador (hace falta gcc y una BIOS de MSX): las escenas dibujadas desde la ROM y lo que afirma la web."""
import os
import sys
import unittest

RAIZ = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
sys.path.insert(0, os.path.join(RAIZ, "tools"))
import formatos as F  # noqa: E402
import pruebas as Q  # noqa: E402


class LasEscenas(unittest.TestCase):
    def test_las_50_salen_igual_que_en_la_rom(self):
        for n in range(50):
            m = Q.recien_pintada(n)
            v = m.indices(False)
            mal = 0
            for f, fila in enumerate(F.montada(n)):
                for c, k in enumerate(fila):
                    for y, linea in enumerate(F.casilla(k, F.objeto(n))):
                        o = (24 + 16 * f + y) * 256 + 8 + 16 * c
                        mal += sum((a or 1) != b for a, b in zip(v[o:o + 16], linea))
            self.assertEqual(mal, 0, n + 1)
            self.assertEqual((m.mem[0xE338] - 8) // 16, F.busca(n, F.GOJIRA)[0][0], n + 1)

    def test_el_editor_ensena_lo_mismo_que_hay_en_la_rom(self):
        todo = b"".join(F.crudo(i) for i in range(50))
        for n in (0, 24, 25, 49):
            m = Q.al_editor(0)
            Q.escenas_del_editor(m, todo)
            m.mem[0xE30A] = n
            assert m.hasta(0x8A03) is not None
            m.cuadros(4)
            for c in range(15):
                for f in range(10):
                    v = F.escena(n)[f][c]
                    self.assertEqual(m.casilla(c, f), 0x60 + 4 * (v if v < 14 else 0), (n, c, f))

    def test_cada_puerta_lleva_a_donde_dice_el_mapa(self):
        for n in range(49):
            for p in F.puertas(n):
                self.assertEqual(Q.pasa(n, p)[0], F.destino(n, p), (n + 1, p))


class LasReglas(unittest.TestCase):
    def test_un_golpe_mueve_la_roca_una_casilla_y_contra_la_pared_se_rompe(self):
        self.assertEqual(Q.empuja(), ([(4, 8)], [(3, 8)], [], 5))

    def test_la_roca_se_lleva_la_hierba_y_se_para_en_la_escalera(self):
        self.assertEqual(Q.roca_y_hierba(), [(0x60, [(3, 8)]), (0x70, [(3, 5)])])

    def test_una_roca_aplasta_a_cualquiera(self):
        self.assertEqual([Q.aplasta(i) for i in (2, 4, 6, 7, 8)], [(3, 0)] * 5)
        self.assertEqual(Q.aplasta(0), (0, 1))

    def test_los_golpes_lanzan_a_todos_menos_al_azul(self):
        self.assertEqual([Q.golpea_al(i) for i in (2, 4, 6, 7, 8)], [([5, 4], 1), ([5, 6], 1), ([12, 8], 0), ([5, 9], 1), ([5, 13], 1)])

    def test_el_fuego_acaba_con_todos(self):
        for i in (2, 4, 6, 7, 8):
            t, p = Q.golpea_al(i, True)
            self.assertIn(0x0B, t)
            self.assertEqual(p, 2)

    def test_los_objetos(self):
        o = Q.objetos()
        self.assertEqual(o["reloj"][1:], (100, o["reloj"][2], True, True))
        self.assertEqual(o["corazon"], (0x94, 100, 10))
        self.assertEqual(o["bomba"], (0x94, 110, []))
        self.assertEqual(o["llave"], ([0x60, 0x60], [0x84, 0x8C], 3))
        self.assertEqual(o["fuego"][1:3], (0x10, 6))

    def test_tocado_a_medio_golpe_cuesta_el_doble(self):
        self.assertEqual((Q.tocado(False), Q.tocado(True)), (1, 2))

    def test_pasar_de_escena_da_una_vida_y_30_puntos_por_energia_menos_el_ultimo(self):
        self.assertEqual([Q.pasa(0, F.DERECHA, e) for e in (40, 10, 1)], [(1, 1, 117), (1, 1, 27), (1, 1, 0)])

    def test_el_grande(self):
        espera, (x, y), a, b = Q.el_grande()
        self.assertIn(espera, range(3575, 3585))
        self.assertGreater(x, 220)
        self.assertEqual((a, b), (0x12, 0x13))

    def test_esc_y_los_pinchos_quitan_una_vida(self):
        self.assertEqual((Q.esc(), Q.pinchos()), (1, 1))


class LosFallos(unittest.TestCase):
    def test_al_pasar_del_tope_los_puntos_vuelven_a_empezar(self):
        self.assertEqual(Q.record_desbordado(), (3, 999999))

    def test_la_escena_50_del_editor_pierde_el_final(self):
        n, grabado, cargado, portada = Q.graba_y_carga()
        self.assertEqual(n, 4000)
        self.assertTrue(portada)
        for d in (grabado, cargado, portada):
            self.assertTrue(all(e == 50 and b >= 72 for e, b in d), d)


class ElEditorYElFinal(unittest.TestCase):
    def test_se_edita_con_las_teclas(self):
        self.assertEqual(Q.edita()[0], 0x10)

    def test_el_final(self):
        textos, portada = Q.el_final()
        self.assertTrue(portada)
        self.assertEqual(textos[0], "CONGRATULATIONS! / YOU FOUND MINIRA.")
        self.assertEqual(len(textos), 12)

    def test_nadie_lee_el_comentario(self):
        self.assertEqual(Q.nadie_lee_el_comentario(), [])


class ElSonido(unittest.TestCase):
    def test_los_sonidos_suenan(self):
        import psg_sintesis as ps
        import sonidos as S
        for nombre, n, corte in S.PIEZAS:
            self.assertFalse(ps.sonido_mudo(S.captura(n, corte and min(corte, 300))), nombre)

    def test_la_musica_de_empezar_pide_la_de_siempre(self):
        import sonidos as S
        self.assertEqual(S.acaba_en(2), 3)


if __name__ == "__main__":
    unittest.main()
