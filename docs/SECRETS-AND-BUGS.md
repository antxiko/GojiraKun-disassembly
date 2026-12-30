# Secrets and bugs

Everything here was read in the listing. What says **Checked** was also run on our emulator.

## Two scenes you cannot reach

Scene 34, DROP, has its arrow pointing left, to 33. That leaves nothing pointing to **27**, HEIGHTS, and only 27 leads to **26**, BOX. They are complete, with their name and item, and **you cannot see them by playing**.

[![BOX](imagenes/escena_26_peq.png)](imagenes/escena_26.png) [![HEIGHTS](imagenes/escena_27_peq.png)](imagenes/escena_27.png)

It is a four-bit slip, and **Compile fixed it**. In the other surviving dump of the cartridge that arrow points up, from 34 to 27, and then all 49 can be reached.

**Checked** on both: the same Gojira on the same arrow goes to 33 in one and to 27 in the other.

## Two editions

This is a disassembly of the dump taken as good (sha1 d6b6cb3d...). The other one (8bd874aa...) seems to differ in over 20,000 bytes, but that is mostly because **the program has shifted by 31 bytes**. Two things change:

- The arrow in scene 34.
- How the vine is redrawn when a boulder that covered half of it moves (`repone_fondo`, 0x5EA1). Ours also redraws the square above or below, and may wipe whatever was there. The other one only redraws its own. **Checked**, placing the boulder in memory: in ours, half a boulder that was on top disappears from the screen.

As both are fixes, we assume the other one is later. The two disks going around with the game carry that one.

## A scene 50

[![scene 50](imagenes/escena_50_peq.png)](imagenes/escena_50.png)

After the 49 there is **one more**, with no name, two item boulders and repeated arrows. No door leads to it.

## What the names say

Scene names come up when the arrows open, and some of the drawings hide something. The readings are ours:

| | |
|---|---|
| 6, HELP! | the stones and boulders spell **WAO** |
| 15, IHSIN IICSA | the name, backwards, is **ASCII NISHI**, and the drawing says **MSX**. ASCII is the Japanese company that drove the MSX together with Microsoft, and Nishi the surname of one of its founders |
| 36, PROGRAMMER | the corridors form **石丸**, *Ishimaru*, the programmer's surname |
| 37, PAC | a question mark. Pac Fujishima signs the production |
| 43, NARUTO | a spiral: Naruto is famous for its whirlpools |
| 44, X-WING | an X |
| 45, @TOHO | the game's at sign is a ©, and the drawing says **TOHO** |

[![6](imagenes/escena_06_peq.png)](imagenes/escena_06.png) [![15](imagenes/escena_15_peq.png)](imagenes/escena_15.png) [![36](imagenes/escena_36_peq.png)](imagenes/escena_36.png) [![45](imagenes/escena_45_peq.png)](imagenes/escena_45.png)

JANUS, LUNLUN, JEMINI, MOO and PAC resemble the names in the credits.

## The score wraps around

Past 9,999,990 the game means to hold the score at its limit, but it gets the place wrong: it puts the limit **in the record** (`record_al_tope`, 0x5179). Your points start again from zero.

**Checked:** with 9,999,980 points and one broken boulder, you are left with 30 points and a record of 9,999,990.

## Punching is expensive

If an enemy touches you just as you punch, you lose **two points of energy instead of one** (`energia_quita`, 0x4ABA). **Checked.** It is on purpose: the code looks for it.

## The editor spoils scene 50

On the way to the title or the cassette, the fifty scenes of the editor go through RAM and almost touch the stack, the area where the processor notes where it is. As soon as an interrupt comes in, **the stack runs over the end of the last one**: the bottom row of scene 50 fills with rubbish.

**Checked** saving, loading and going back to the title. We simulated the tape: it is not a real cassette. The other 49 come through whole.

Besides, SCENE VERIFY only compares 49 (`compara_escenas`, 0x885F). This last one was read, not run.

## The last point does not count

On leaving a scene energy is swapped for points, but the last one is never paid (`celebra_energia`, 0x6371): 40 give 1,170 and not 1,200. **Checked.**

## What nobody uses

- **Choosing the scene from the keyboard.** There is a routine that, with SELECT held down, moves the scene number up and down with the cursor keys (`elige_escena_con_teclas`, 0x68BE). It looks like a testing aid. Nothing calls it.
- The text **ROUND OVER**, with its routine (`pinta_round_over`, 0x6901).
- A random number generator (`al_azar`, 0x4830). The game uses the Z80's internal counter instead.
- [Two sound effects](THE-SOUND.html) and [LOADING GODZILLAND NOW](WAOS-COMMENT.html).
- 5,687 bytes of filler between the music and the scenes, and 96 at the end.

We found no hidden password or key combination.
