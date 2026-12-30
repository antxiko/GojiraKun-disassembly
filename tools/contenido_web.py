#!/usr/bin/env python3
"""EL CONTENIDO de la web de este juego: lo unico que es de este juego. Las cifras las comprueba tests/test_web.py."""

NOMBRE = 'Gojira-kun'
EDITOR = 'Toho'
ANIO = 1985
REPOSITORIO = 'https://github.com/antxiko/GojiraKun-disassembly'
SHA1 = 'd6b6cb3d85b991f8adf2e07a0e8e74b586741d12'
TAM = 32768
CODIGO = 12080
DATOS = 20688
RUTINAS = 745
INSTRUCCIONES = 5713
COMENTARIOS = 2329


def densidad(idioma):
    """El porcentaje comentado, con la coma o el punto de cada idioma."""
    d = "%.1f" % (100.0 * COMENTARIOS / INSTRUCCIONES)
    return d.replace(".", ",") if idioma == "es" else d


PIE_LEGAL = {'es': '<em>Gojira-kun</em> es un juego de Compile y Toho de 1985 para MSX. Todos los derechos sobre el juego siguen siendo de '
       'sus titulares. Este trabajo es de preservaci&oacute;n, estudio y documentaci&oacute;n, y la imagen del original no se '
       'distribuye.',
 'en': '<em>Gojira-kun</em> is a Compile and Toho (1985) game for the MSX. All rights in the game remain with their holders. '
       'This is preservation, study and documentation work, and the image of the original is not distributed.'}

PORTADA = {'es': {'titulo': 'Gojira-kun - desensamblado comentado',
        'claim': 'Un Godzilla peque&ntilde;o busca a MINIRA rompiendo rocas a pu&ntilde;etazos. Aqu&iacute; est&aacute;n <b>las '
                 '50 escenas enteras</b>, con las flechas y los objetos escondidos a la vista. Y lo que nadie ve jugando: <b>la '
                 'carta que el programador dej&oacute; en el cartucho</b>, donde cuenta que el juego se llamaba GODZILLAND hasta '
                 'que Toho lo cambi&oacute; de golpe, y <b>dos escenas a las que no lleva ninguna puerta</b>.',
        'ficha': ['<b>Compile</b>, para <b>Toho</b>', '<b>1985</b>', '<b>32 KB</b>', '<b>MSX</b>', 'Volcado <b>d6b6cb3d...</b>'],
        'aviso': '<b>Aqu&iacute; no hay capturas de otro emulador.</b> Cada imagen sale de <b>leer la ROM</b> o de '
                 '<b>ejecutarla</b> en un emulador nuestro.'},
 'en': {'titulo': 'Gojira-kun - commented disassembly',
        'claim': 'A little Godzilla looks for MINIRA, breaking boulders with his fists. Here are <b>the 50 whole scenes</b>, '
                 'with the hidden arrows and items in plain sight. And what you never see while playing: <b>the letter the '
                 'programmer left in the cartridge</b>, telling how the game was called GODZILLAND until Toho suddenly changed '
                 'it, and <b>two scenes no door leads to</b>.',
        'ficha': ['<b>Compile</b>, for <b>Toho</b>', '<b>1985</b>', '<b>32 KB</b>', '<b>MSX</b>', 'Dump <b>d6b6cb3d...</b>'],
        'aviso': '<b>There are no screenshots from another emulator here.</b> Every picture comes from <b>reading the ROM</b> or '
                 '<b>running it</b> on an emulator of ours.'}}

PAGINAS = [[('THE-GAME.html',
   'EL-JUEGO.html',
   'The game',
   'El juego',
   'how it is played, the controls, the boulders and the items',
   'c&oacute;mo se juega, los mandos, las rocas y los objetos'),
  ('THE-MAP.html',
   'EL-MAPA.html',
   'The map',
   'El mapa',
   'every scene, whole, with what it hides, and the shortest way',
   'todas las escenas, enteras, con lo que esconden, y el camino m&aacute;s corto'),
  ('THE-ENEMIES.html',
   'LOS-ENEMIGOS.html',
   'The enemies',
   'Los enemigos',
   'the six of them, how they chase you and what hurts them',
   'los seis, c&oacute;mo te persiguen y qu&eacute; les hace da&ntilde;o'),
  ('THE-PICTURES.html',
   'LOS-DIBUJOS.html',
   'The pictures',
   'Los dibujos',
   'the title, the figures and the letters',
   'la portada, las figuras y las letras'),
  ('THE-SOUND.html',
   'EL-SONIDO.html',
   'The sound',
   'El sonido',
   'its music and effects, in MP3',
   'sus m&uacute;sicas y efectos, en MP3'),
  ('THE-TEXTS.html',
   'LOS-TEXTOS.html',
   'The texts',
   'Los textos',
   'everything it says, translated, and the credits',
   'todo lo que dice, traducido, y los cr&eacute;ditos')],
 [('WAOS-COMMENT.html',
   'EL-COMENTARIO-DE-WAO.html',
   "Wao's comment",
   'El comentario de Wao',
   'the letter hidden in the cartridge',
   'la carta escondida en el cartucho'),
  ('THE-EDITOR.html',
   'EL-EDITOR.html',
   'The editor',
   'El editor',
   'how to make your own scenes',
   'c&oacute;mo hacer tus propias escenas'),
  ('SECRETS-AND-BUGS.html',
   'SECRETOS-Y-FALLOS.html',
   'Secrets and bugs',
   'Secretos y fallos',
   'the unreachable scenes, the two editions and the leftovers',
   'las escenas inalcanzables, las dos ediciones y lo que sobra')],
 [('UNDER-THE-HOOD.html',
   'POR-DENTRO.html',
   'Under the hood',
   'Por dentro',
   'rebuilding the ROM, a scene in 80 bytes and the memory',
   'rehacer la ROM, una escena en 80 bytes y la memoria')]]

VIEJAS = {}

LOGOTIPO = 'logotipo.png'
