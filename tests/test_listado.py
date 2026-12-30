"""Lo que dice el listado, comprobado contra la ROM. Sin numpy ni PIL ni emulador."""
import os
import re
import sys
import unittest

RAIZ = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
sys.path.insert(0, os.path.join(RAIZ, "tools"))
import formatos as F  # noqa: E402
import partituras  # noqa: E402

with open(os.path.join(RAIZ, "src", "gojirakun.asm"), encoding="utf-8") as _f:
    ASM = _f.read()


def alcanzo(desde=0):
    hay, pend = {desde}, [desde]
    while pend:
        n = pend.pop()
        for p in F.puertas(n):
            d = F.destino(n, p)
            if d not in hay:
                hay.add(d)
                pend.append(d)
    return hay


class LasEscenas(unittest.TestCase):
    def test_49_con_nombre_y_una_de_mas(self):
        self.assertEqual(0xB000 + 80 * F.ESCENAS, 0xBFA0)
        self.assertEqual([F.nombre(n) for n in (0, 24, 35, 48)], ["JANUS", "MOO", "PROGRAMMER", "EASY WIZY"])
        self.assertNotIn(49, {F.destino(n, p) for n in range(49) for p in F.puertas(n)})

    def test_cada_una_tiene_un_gojira_y_un_objeto(self):
        for n in range(50):
            self.assertEqual(len(F.busca(n, F.GOJIRA)), 1, n + 1)
            self.assertIn(F.objeto(n), range(1, 7), n + 1)

    def test_minira_solo_esta_en_la_25(self):
        self.assertEqual([n + 1 for n in range(50) if F.objeto(n) == 6], [25])
        self.assertEqual(F.puertas(24), {})
        self.assertEqual(len(F.busca(24, F.ROCA_ESPECIAL)), 1)

    def test_a_la_26_y_la_27_no_se_llega(self):
        self.assertEqual(set(range(49)) - alcanzo(), {25, 26})
        self.assertEqual([n + 1 for n in range(49) for p in F.puertas(n) if F.destino(n, p) == 25], [27])
        self.assertEqual([n + 1 for n in range(49) for p in F.puertas(n) if F.destino(n, p) == 26], [])

    def test_a_la_25_se_entra_por_la_24_y_en_25_escenas(self):
        self.assertEqual([n + 1 for n in range(49) for p in F.puertas(n) if F.destino(n, p) == 24], [24])
        d, capa, k = {0}, {0}, 1
        while 24 not in d:
            capa = {F.destino(n, p) for n in capa for p in F.puertas(n)} - d
            d |= capa
            k += 1
        self.assertEqual(k, 25)

    def test_la_34_sale_por_la_izquierda(self):
        self.assertEqual(F.puertas(33), {F.IZQUIERDA: (9, 8)})


class LosDatos(unittest.TestCase):
    def test_las_partituras_llenan_su_sitio(self):
        ambito, usados, ordenes = partituras.todas()
        self.assertEqual((min(usados), max(usados) + 1, len(usados)), (0x95E0, 0x99C9, 0x99C9 - 0x95E0))
        self.assertEqual(set(ordenes), {0x80, 0x81, 0x82, 0x89, 0x8A, 0x8B, 0x8D, 0x8E, 0x90, 0x92, 0x94, 0x95, 0x96, 0x97, 0x99})
        self.assertEqual([F.b(a + 1) for a in ordenes[0x8B]], [3, 3])

    def test_dos_sonidos_no_los_pide_nadie(self):
        pedidos = {int(x, 16) for x in re.findall(r"\tld a,0([0-9a-f]{2})h[^\n]*\n(?:[^\n]*\n)?\tcall suena", ASM)}
        self.assertEqual(set(range(1, 18)) - pedidos - {3}, {7, 0x10})

    def test_quien_firma(self):
        for t in (b"WAO ISHIMARU", b"JAN TERAMOTO", b"MOO NIITANI", b"COMPILE", b"GODZILLAND"):
            self.assertIn(t, F.ROM)
        self.assertEqual(F.B(0x8239, 22), b"LOADING GODZILLAND NOW")

    def test_el_comentario_no_tiene_quien_lo_lea(self):
        for v in re.findall(r"\t(?:ld|jp|call|jr)[^;\n]*0(4[0-4][0-9a-f]{2})h", ASM):
            self.assertGreaterEqual(int(v, 16), 0x44A0)


class LosDatosPersonales(unittest.TestCase):
    def test_no_estan_en_ningun_fichero_publicado(self):
        """Los 100 bytes de la ROM que no se publican: ni su texto ni sus numeros, en ningun fichero de texto del repositorio."""
        crudo = F.B(0x4004, 100)
        texto = crudo.decode("ascii")
        trozos = [x for x in re.split(r"[ ,]", texto) if len(x) >= 5 and not x.startswith(("HIROS", "JAPAN"))]
        self.assertGreater(len(trozos), 3)
        hexa = [",".join("0%02xh" % v for v in crudo[i:i + 6]) for i in range(0, 94)]
        for raiz, dirs, ficheros in os.walk(RAIZ):
            dirs[:] = [d for d in dirs if d not in (".git", "work", ".forja", "__pycache__")]
            for fn in ficheros:
                if fn.endswith((".md", ".html", ".asm", ".notes", ".entries", ".nocode", ".py", ".sh", ".c", ".json", ".yml")) or fn == "Makefile":
                    with open(os.path.join(raiz, fn), encoding="utf-8") as f:
                        t = f.read()
                    for x in trozos + hexa:
                        self.assertFalse(x in t, "%s lleva datos que no se publican" % fn)


class ElCodigoQueNadieLlama(unittest.TestCase):
    SUELTAS = (0x482B, 0x4830, 0x488F, 0x68BE, 0x68FA, 0x6901, 0x6944, 0x8834)

    def test_ninguna_direccion_ni_salto_va_a_ellas(self):
        for a in self.SUELTAS:
            p = bytes([a & 255, a >> 8])
            self.assertEqual([hex(0x4000 + i) for i in range(0x7000) if F.ROM[i:i + 2] == p], [], hex(a))
            nombre = re.search(r"(?m)^(\w+):[^\n]*\n(?:;[^\n]*\n)*\t[^\n]*;%04x\b" % a, ASM).group(1)
            self.assertEqual(re.findall(r"(?m)^\t(?:jp|jr|call|djnz) (?:\w+,)?%s\b" % nombre, ASM), [], nombre)


class LosComentarios(unittest.TestCase):
    def test_al_menos_el_40_por_ciento(self):
        ins = com = 0
        for ln in ASM.splitlines():
            m = re.match(r"^\t(?!def|incbin)[^;]+;([0-9a-f]{4})(.*)$", ln)
            if m:
                ins += 1
                com += ";" in m.group(2)
        self.assertGreater(com / ins, 0.40)

    def test_ninguna_rutina_sin_nombre(self):
        self.assertNotRegex(ASM, r"(?m)^L_[0-9A-F]{4}:")


if __name__ == "__main__":
    unittest.main()
