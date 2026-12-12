# Shadows Guide

## Overview

The shadow system generates dynamic shadows from selected tiles. Shadows are computed at runtime when the game runs -- no shadow images are stored in the map data. You can create multiple independent shadows per map, each with its own settings.

## Creating a Shadow

1. Use the Select tool to highlight the tiles on the canvas that should cast shadows.
2. Open the shadow layer controls and choose "Generate Shadow."
3. A shadow is created from the silhouettes of the selected tiles.

## Shadow Configuration

Click a shadow's sub-row in the Layer Panel to select it, then open the configuration popup. Available settings:

- **Name**: Custom label for the shadow. Shown in the Layer Panel. Leave blank to keep the default `Shadow N`. When generating from a disconnected selection, the name is suffixed `(1)`, `(2)`, ... per piece.
- **Direction** (0--360°): Compass angle the shadow points away from the source. Drag the handle in the round pad freely: its angle sets the direction and its distance from the centre the height (hold Shift to snap to 45°). The slider below gives an exact angle. `180°` (south, downward) is the default.
- **Height** (0--2): Length of the shadow as a multiplier of the source tile height. `0` lays the shadow flat, `1` matches source height, `2` doubles it.
- **Tint**: Colour the silhouette is filled with. Default black. Use a colder colour for dusk shadows, warmer for sunset, etc.
- **3D shadow**: When checked, a second copy of the shadow is generated anchored at the sprite's top edge (instead of the base) and merged into the same bitmap. Use **2nd Offset X / Y** to position it manually — there's no automatic placement because the editor can't tell from a sprite where its "top" cast should land. Set the second offset so the two shadows form the cast you want.
- **Opacity** (0–100 %): How dark the shadow appears. The default is 35 %.
- **Offset X / Y**: Fine-tune position in 0.25-tile increments after the geometry from direction + height is applied.

Diagonal directions automatically shear (skew) the silhouette so the cast leans, not just translated. Pure east/west (90°/270°) collapse the drop to a thin line — that's expected; use 3D shadow + the second offset to add a top cast that combines into a fuller side-shadow shape.

## Disconnected Selections

If your selection has multiple separated groups of tiles (gaps between them), the editor automatically splits them into separate shadow layers — one per connected group. Each shadow gets its own bounds and entry in the Layer Panel.

## Stamps

An **stamp** is a reusable piece (a tree, a house, a fence) made of tiles on several layers, with its own shadow. Use stamps when a piece spans layers or you place it many times.

1. In the Tile Palette, open the **Stamps** tab and click **New stamp** (the **+** next to the search box). The palette switches back to **Tiles** and a bar appears: select the whole stamp (a tree, a house… any size) in the palette, or select it in the map with the layers it uses selected in the Layers panel, then click **Use palette selection** or **Use map selection**. An autotile picked in the palette (a bush, a hedge…) also works: it becomes a one-tile stamp that, like the brush, joins the same autotile next to it when painted.
2. The editor opens with the stamp at its real size. Give it a name; **Re-select tiles** hides the editor and selects the stamp's tiles in the palette, scrolled into view, so you can adjust and take them again. The bar above the stamp has undo/redo, the **Brush** (B) and **Eraser** (E, or right-click a tile), and the zoom (click the percentage to fit; Ctrl+scroll also zooms). Erased tiles stay faintly visible while the Brush is active; paint over them to bring them back.
3. **Layers** (right, top) lists each layer with its number, colour and tile count. Select one (or press 1–8), then click or drag over tiles to put them on it. Each tile shows its layer number in that layer's colour, like terrain tags in the Tileset Editor; the selected layer stays bright and the others fade. The eye hides a layer while you work, **+** adds one and the bin deletes a layer, moving its tiles to the layer below.
4. **Shadow** (right, bottom): turn the switch on and adjust the shadow like any other; the preview under the tiles updates as you change it. **Exclude tiles** switches the markers to ✕ (left out) and • (casts the shadow), and clicks toggle tiles between the two; **Include all** puts them all back. See [Keyboard Shortcuts](keyboard-shortcuts.md#stamp-editor).
5. Save. In the **Stamps** tab click the stamp to select it — it becomes your palette selection and is highlighted in the list. Then use any map tool as you would with a multi-tile selection: the **Brush** paints it (a click places one copy, dragging extends the pattern from where you started), **Fill** fills an area with it, and **Rectangle**, **Ellipse** and **Line** draw shapes with it. Every piece lands on its own layer (Layer 1 on the layer active when you start, each higher one above it), and each action is one undo step. Each copy casts its own shadow; a one-tile stamp (such as an autotile) painted over an area casts one shadow per connected area: the area's outline stretched one stamp height in the shadow's direction, starting one tile below the outline like the stamp's own shadow, so it follows the area's outline, has the same length for any area size and shows the same in the editor and in the game. Painting over or next to an area of the same stamp recasts the whole area as one shadow. Painting a stamp over another replaces the old one's shadow. The **Eraser** and the other tools work normally. Picking tiles in the palette or Ctrl+Shift+D deselects the stamp. If the stamp needs layers that don't exist above the active one, you are asked first — the same dialog as pasting extra layers, with **Remember my choice**; paint again after answering. To be asked again, turn on **Ask Before Adding Layers for Stamps** in the warnings menu.

The **Tile Properties** panel applies to a selected stamp as it does to any tile. **Rotate** (Q/W) and **Flip** turn or mirror the whole stamp, and its shadow follows. **Hue**, **Saturation**, **Lighting** and **Opacity** apply to every tile once you move them off their default; at the default, each tile keeps the values saved in the stamp. Autotiles move with the stamp but keep their orientation, and the saved stamp itself never changes.

With **Auto-select stamps** enabled (the default), picking matching tiles in the palette selects the saved stamp. When several stamps match, use **Stamp options** to choose a variant. The editor remembers your choice.

Stamps are saved as global presets — layers and shadow together — so they are available in all your projects. Each stamp in the list has **Edit** and **Delete** buttons; deleting a stamp doesn't touch copies already placed on maps. Renaming a stamp in the editor replaces it. To make a variant, capture the same tiles as a new stamp and give it a different name.

To update copies already painted on a map, for example to give every tree on it the shadow you just added to its stamp, click **Replace on map** in the stamp's row. It finds every exact copy of the stamp on the open map (same tiles, rotation and flips; whatever lies under the stamp's empty cells doesn't matter), on the active layer or, if there are none there, on the first layer that has them. After you confirm, each copy is repainted and gets the stamp's current shadow, replacing the one it had. It is one undo step. Turned or flipped copies are left as they are.

## Shadows Follow Their Tiles

If you erase or paint over the tiles that cast a shadow, the shadow is rebuilt from the tiles that remain and disappears when none are left. When painting next to an autotile changes its shape, its shadow follows the new shape. Undo restores both. When you generate a shadow from a map selection, every layer selected in the Layers panel contributes to the silhouette.

## Migrating Old Shadows

Shadows saved before the direction/height update render blank on load. Open each one in the shadow editor, pick the new direction + height, and click Apply to migrate it. The old `stretch` value has no automatic conversion.

## Animated Shadows

When a shadow is generated from animated autotiles, the resulting shadow becomes an animated sprite sheet. Its frames cycle in sync with the source autotile, so animated water or lava tiles produce smoothly animated shadows.

## Presets

Click **Presets** in the shadow configuration popup header to open the preset manager. Save the current direction / height / tint / opacity / offsets combination as a named preset and apply it later to any new shadow with one click. The dialog also supports rename, overwrite, and delete, and lets you select several presets (Ctrl/Shift+click, or click a folder's name) to move, export or delete them together. Use **Export** to write the presets to a folder — the ones you selected, or all of them when nothing is selected — each as its own `ms_<name>_<index>_preset.json` file, and **Import** to bring one or more preset files back in at once (for backups or sharing between machines). Presets are stored per-install (shared across all your projects) and remembered across sessions.

## Managing Shadows

- You can have multiple shadows per map, each fully independent.
- Toggle any shadow's visibility from the Layer Panel.
- Adjust overall opacity per shadow.
- Click a shadow's sub-row to display a cyan selection outline on the canvas, making it easy to identify which shadow is which.
- Shadows never compound opacity where they overlap: only the darkest one shows there, in the editor and in the game.
- Shadows fall over every tile they cross, water, walls and fences included. Only the tiles that cast a shadow (with the native layers above them), overhead tiles (priority 1 or higher) and extended layers stay in front of it, in the editor, the Game Simulator and the game.

## Selection Outline

Clicking a shadow's sub-row in the Layer Panel displays a cyan outline around that shadow on the canvas, and highlights the row itself in the panel. This outline is visible only for the currently selected shadow and does not appear in-game. Press `Ctrl+D` to deselect.

## Dim Mode Interaction

When Dim mode is on (`D`) and the shadow layer is not the active layer, shadows render at reduced opacity so the underlying tiles stay visible. Selecting a shadow recovers full opacity for **just that one** — every other shadow stays dimmed. This makes it easy to identify and tweak a single shadow without losing the dimmed view of the rest. Toggle Dim off if you want every shadow at full opacity simultaneously.
