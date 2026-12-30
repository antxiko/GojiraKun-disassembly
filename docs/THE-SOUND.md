# The sound

The MP3s come from running the game's sound routine and synthesising what it writes to the chip: they were not recorded from an MSX.

## The music

The music is signed by **M. Miyamoto**, and the program that plays it by **Jemini Hirono**.

| | |
|---|---|
| The game | <audio controls src="audio/musica_partida.mp3"></audio> |
| Scene cleared | <audio controls src="audio/musica_escena_pasada.mp3"></audio> |
| The big one | <audio controls src="audio/musica_grande.mp3"></audio> |
| GAME OVER | <audio controls src="audio/musica_game_over.mp3"></audio> |
| The ending (one minute; the game repeats it) | <audio controls src="audio/musica_final.mp3"></audio> |

## The effects

| | |
|---|---|
| A punch | <audio controls src="audio/fx_golpe.mp3"></audio> |
| Footsteps | <audio controls src="audio/fx_pasos.mp3"></audio> |
| A boulder moving | <audio controls src="audio/fx_roca.mp3"></audio> |
| A boulder breaking | <audio controls src="audio/fx_roca_rota.mp3"></audio> |
| An item comes out | <audio controls src="audio/fx_objeto.mp3"></audio> |
| The arrows appear | <audio controls src="audio/fx_puertas.mp3"></audio> |
| You are touched, or an enemy is sent flying | <audio controls src="audio/fx_tocado.mp3"></audio> |
| A burst | <audio controls src="audio/fx_estallido.mp3"></audio> |
| The hourglass (three seconds; it lasts as long as the item) | <audio controls src="audio/fx_tictac.mp3"></audio> |

## The ones that never play

There are two effects no part of the program asks for:

| | |
|---|---|
| Number 7 | <audio controls src="audio/fx_sin_uso_07.mp3"></audio> |
| Number 16 | <audio controls src="audio/fx_sin_uso_10.mp3"></audio> |

The ticking of the hourglass also has **a second, faster part**, like a "time is running out". It never gets to play: the score waits for two flags to go off, one after the other, and the game turns both off at once (`se_acabo_el_reloj`, 0x506C).
