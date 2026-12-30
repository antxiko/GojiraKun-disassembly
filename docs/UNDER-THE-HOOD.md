# Under the hood

## Rebuilding the ROM

The image is not distributed. With yours in the root as `gojirakun.rom` (32,768 bytes, sha1 `d6b6cb3d85b991f8adf2e07a0e8e74b586741d12`):

    make comprueba    # the dump's sha256
    make              # trace, listing, byte for byte reassembly and checks
    make test         # the tests (the game ones need gcc and an MSX BIOS)
    make web          # the pages, with Jekyll

One hundred bytes of the cartridge are contact details and **are not in the listing**: `make verify` takes them from your ROM.

## The numbers

| | |
|---|---|
| bytes in the cartridge | 32,768 |
| of which, code | 12,080 |
| and data, named | 20,688 |
| unidentified bytes | 0 |
| instructions | 5,713 |
| commented instructions | 2,329 (40.8%) |
| routines and labels | 745 |

Of those comments, 1,237 were written by hand. The rest come from a table naming each variable, each field of the records and each BIOS routine.

## A scene in 80 bytes

Ten rows of eight bytes, **two squares per byte**. That makes sixteen per row, and fifteen are drawn. The spare one in the first row says which item the scene holds. Scene *n* is at 0xB000 + 80 x (*n* - 1) (`datos_de_escena`, 0x5487).

| Value | Square |
|---|---|
| 0 | nothing |
| 1 | boulder |
| 2 and 6 | stone |
| 3 | grass |
| 4 | vine |
| 5 | spikes |
| 7 | the enemies' house |
| 8, 9, A, B | arrows: up, down, left and right |
| C | Gojira |
| D | boulder with an item |

Each square is four consecutive characters, so drawing it means multiplying by four (`pinta_casilla`, 0x5468).

## One turn

`vuelta` (0x450D) repeats 20 times a second, every three interrupts:

1. `mueve_moviles` (0x5026): twelve records of 32 bytes, each with a type. A table of twenty addresses says which routine it gets (`mueve_ficha`, 0x502C).
2. `choques` (0x5503): Gojira and his punch against the rest.
3. `mueve_rocas` (0x501E): ten records of 13 bytes.
4. `choques_rocas` (0x56D8).
5. Whatever has happened: no boulders left (`ensena_puertas`, 0x623F), on an arrow (`cruza_puerta`, 0x62B0), out of lives (`game_over`, 0x63CA) or MINIRA (`final`, 0x63F7).

A collision is **a change of type**: a table says what each one turns into (`choque`, 0x5542). That is why the blue one cannot be sent flying: its entry in the table says something else.

## Boulders that are background

A boulder at rest is background characters and takes no sprites. When it moves it is erased and becomes a sprite (`roca_arranca`, 0x5E32), and when it stops it turns back into background (`roca_se_para`, 0x5F93), noting whether it covered a vine.

## Twenty-two sprites

The MSX only draws four sprites on each line. `cada_cuadro` (0x45D5) sends them in one order on one frame and backwards on the next, so when there are more than four they flicker instead of the same ones always going missing.

## The sound

`musica` (0x8E92) runs five voices for the three channels: two for music and three for effects, and the later ones cover the earlier ones. The scores have 26 commands and use 15. It is the same family of program as in other Compile games of those years: compared with our own listings, whole stretches of code match [Lunar Ball](https://antxiko.github.io/LunarBall-disassembly/).

## Randomness

It is the Z80's R register, which changes with every instruction. It decides which house an enemy comes out of (`elige_casa`, 0x5DEA) and whether it punches (`dispara`, 0x5D19).

## The memory

| Area | What it holds |
|---|---|
| 0xE001 | the twelve movers: Gojira, his punch and the rest |
| 0xE180 | the ten boulders |
| 0xE20E | the five sound voices |
| 0xE300 | the controls |
| 0xE301 | what has happened this turn |
| 0xE302, 0xE305 | the points and the record |
| 0xE30A, 0xE30F | the scene and the lives |
| 0xE336 | the energy |
| 0xE34E | the scene's item |
| 0xE366 | how long until the big one comes out |

The stack starts at 0xEFFF. The game hangs its routine on H.KEYI (0xFD9A) and does not let it return to the BIOS: it restores the registers itself.
