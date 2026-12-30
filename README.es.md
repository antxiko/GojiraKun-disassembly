# Gojira-kun - desensamblado comentado

*(Also [in English](README.md).)*

El desensamblado comentado de **Gojira-kun** (Compile / Toho, 1985) para MSX, un cartucho de 32 KB.

- **100 %** del binario explicado: 12.080 bytes de código y 20.688 de datos con nombre; ni un byte sin asignar.
- **40,8 %** de las instrucciones comentadas, 745 rutinas y etiquetas.
- El listado reensambla en el volcado **byte a byte** (`make verify`).
- Las 50 escenas enteras, con las flechas y los objetos escondidos a la vista, y el mapa: [EL MAPA](docs/es/EL-MAPA.md).
- La carta que el programador dejó dentro del cartucho, traducida: [EL COMENTARIO DE WAO](docs/es/EL-COMENTARIO-DE-WAO.md).
- Dos escenas a las que no se puede llegar, y la edición que lo arregla: [SECRETOS Y FALLOS](docs/es/SECRETOS-Y-FALLOS.md).
- Cada imagen y cada sonido sale de leer la ROM o de ejecutarla en un MSX emulado por nosotros.

La web: <https://antxiko.github.io/GojiraKun-disassembly/es/>
(en inglés: <https://antxiko.github.io/GojiraKun-disassembly/>).

## Rehacerlo

La imagen del original no se distribuye. Pon la tuya en la raíz como `gojirakun.rom` (sha1 `d6b6cb3d...`) y ejecuta `make`. Los detalles están en [POR DENTRO](docs/es/POR-DENTRO.md).

## Legal

El juego es de sus titulares. La licencia de `LICENSE` cubre solo las herramientas, los comentarios, el análisis y la documentación. Lee [AVISO-LEGAL.md](AVISO-LEGAL.md).
