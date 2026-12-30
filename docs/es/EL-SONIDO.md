# El sonido

Los MP3 salen de ejecutar la rutina de sonido del juego y sintetizar lo que escribe en el chip: no están grabados de un MSX.

## Las músicas

La música la firma **M. Miyamoto**, y el programa que la hace sonar, **Jemini Hirono**.

| | |
|---|---|
| La partida | <audio controls src="../audio/musica_partida.mp3"></audio> |
| Escena pasada | <audio controls src="../audio/musica_escena_pasada.mp3"></audio> |
| El grande | <audio controls src="../audio/musica_grande.mp3"></audio> |
| GAME OVER | <audio controls src="../audio/musica_game_over.mp3"></audio> |
| El final (un minuto; el juego la repite) | <audio controls src="../audio/musica_final.mp3"></audio> |

## Los efectos

| | |
|---|---|
| Un golpe | <audio controls src="../audio/fx_golpe.mp3"></audio> |
| Los pasos | <audio controls src="../audio/fx_pasos.mp3"></audio> |
| Una roca que se mueve | <audio controls src="../audio/fx_roca.mp3"></audio> |
| Una roca que se rompe | <audio controls src="../audio/fx_roca_rota.mp3"></audio> |
| Sale un objeto | <audio controls src="../audio/fx_objeto.mp3"></audio> |
| Aparecen las flechas | <audio controls src="../audio/fx_puertas.mp3"></audio> |
| Te tocan, o sale lanzado un enemigo | <audio controls src="../audio/fx_tocado.mp3"></audio> |
| Un estallido | <audio controls src="../audio/fx_estallido.mp3"></audio> |
| El reloj (tres segundos; dura lo que el objeto) | <audio controls src="../audio/fx_tictac.mp3"></audio> |

## Los que no suenan nunca

Hay dos efectos que ninguna parte del programa pide:

| | |
|---|---|
| El número 7 | <audio controls src="../audio/fx_sin_uso_07.mp3"></audio> |
| El número 16 | <audio controls src="../audio/fx_sin_uso_10.mp3"></audio> |

El tictac del reloj lleva además **un segundo trozo más rápido**, como de «se acaba el tiempo». No llega a oírse: la partitura espera a que se apaguen dos marcas, una detrás de otra, y el juego apaga las dos a la vez (`se_acabo_el_reloj`, 0x506C).
