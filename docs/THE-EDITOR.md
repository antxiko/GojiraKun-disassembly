# The editor

![the menu](imagenes/editor_menu.png)

The cartridge carries **a complete screen editor**: the same format and the same pieces the game's own screens use. It holds fifty.

![editing](imagenes/editor_escena.png)

*Scene 1 of the game, loaded into the editor. Here you can see the hidden arrows and item.*

![placing pieces](imagenes/editor.gif)

## The keys

| | |
|---|---|
| cursor keys | move the frame |
| space, Z or button A | places the piece shown at the top |
| TAB | erases |
| X or button B, with left or right | changes the piece |
| X or button B, with up or down | with the item piece selected, changes the item |
| ESC | finishes and keeps it |

## The menu

- **SCENE SELECT** does nothing when you press it: the number changes with left and right while you are on it.
- **SCENE SAVE, LOAD and VERIFY** save, load and compare all fifty at once, on cassette: 4,000 bytes.
- **SCENE COPY** copies one scene over another.

![copying](imagenes/editor_copia.png)

- **TEST PLAY** plays the chosen scene, without spending lives or scoring points.

## What it allows

In a game only **nine boulders, one boulder with an item, two houses and one arrow of each kind** count. If you place more, the extra ones vanish when you play (`monta_escena`, 0x5202).

Your scenes are not in RAM: they live in **video memory**, in the gaps of the letters the game does not use. They only go through RAM to make room for the title and on their way to the cassette.
