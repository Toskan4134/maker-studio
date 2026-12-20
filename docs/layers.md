# Layers Guide

## Reference layers

Edits to the original image refresh the canvas and preview automatically. If the original is deleted, the editor uses the latest project copy. If both copies are missing, choose a replacement in **Edit reference**.

In **Edit reference**, rotate the image in 90° steps, enter an exact angle, or flip it horizontally or vertically. The canvas previews your changes.

On the canvas, drag the circular handle to rotate the image. Hold **Ctrl** (**⌘** on macOS) to snap to 15° increments. Use the context menu to flip the image or rotate it 90°.

Use **+** in **Reference Layers** to bring a PNG, JPEG, or WebP sketch into the current map. Edit its position in map pixels, scale and opacity in percent, and draw position. Use the reference row's context menu to reorder it relative to references at the same draw position.

Select a reference to move it or drag an edge or corner to resize it. Hold **Shift** while resizing to preserve its proportions, or **Ctrl** (**⌘** on macOS) while moving to snap to the map edges and centerlines. Use the arrow keys to move it by one map pixel, or hold **Shift** to move by ten. Use **+** or **−** to change opacity and **Delete** to remove the reference. To resume painting, deselect the reference or select a tile layer in **Layers**.

References save with the project for each map and appear only in the editor. If a copy goes missing, open the reference's settings and select **Replace image** to keep its existing settings.

## Native layers

The editor provides three native layers that are fully compatible with RPG Maker XP. These layers use the map's assigned tileset and standard tile IDs. Standard tiles on these layers work in RPG Maker XP. Cross-tileset tiles, extra autotiles, and per-tile effects use Maker Studio data and require a game integration.

## Extended tile layers

The Layers panel stops adding tile layers when the map's layer list reaches 99 entries. Native layers, Events, and group rows count toward that limit.

- **Cross-tileset tiles**: Paint tiles from any tileset, not just the map's default one.
- **Extra autotiles**: Use named autotiles beyond RMXP's eight-slot limit.
- **Per-tile effects**: Set individual opacity, rotation, hue, saturation, lighting, and flip for each tile.
- **Per-tile passage, priority, and terrain**: Override game properties on a per-tile basis.

Extended layer data is embedded inside the map's `.rxdata` file. It is invisible to RMXP itself, but the editor's runtime plugin reads and renders it in-game.

## Layer Panel

The Layer Panel lists every layer -- native, extended, and shadow layers alike, plus the fog / panorama / custom layer groups described below.

Select **Layer 2** to hide the trees, flowers, and rocks. Select it again to bring them back.

<div class="ms-layer-demo">
<details class="not-content">
<summary>Layer 2</summary>

[![The same map with Layer 2 hidden. The river, path, and grass are still visible.](../docs-site/public/guide-media/layer-hidden.webp)](../docs-site/public/guide-media/layer-hidden.webp)

</details>
<div class="ms-layer-demo-visible">

[![Map with trees, flowers, and rocks over the ground layer.](../docs-site/public/guide-media/layer-visible.webp)](../docs-site/public/guide-media/layer-visible.webp)

</div>
</div>

- **MS badge**: Extended layer rows, the fog/panorama (and any mod-added) group rows, and the shadow group row carry a small **MS** badge — these features require the MakerStudio plugin in-game (see [MS-Exclusive Feature Indicators](interface-guide.md#ms-exclusive-feature-indicators)). Native layer rows have no badge because they work in stock RMXP. Hide the badges via **View → Show MS-Exclusive Indicators**.
- **Eye icon**: A click hides the layer **in Maker Studio only** — it still shows in the game, so you can hide a fog, panorama or shadow while you work without disabling it on the live map. **Ctrl+click** hides it **in the game too** (the eye turns red); click a red eye to show the layer everywhere again. The layer right-click menu also has **Hide in Game / Show in Game**. Native layers 1–3 are always drawn in game, so their eye is editor-only. Editor-only hiding is not saved: reopening the map shows those layers again. **Alt+click** an eye to *solo* that layer — everything else is hidden so you can see it on its own. Alt+click the same eye again to bring the others back exactly as they were, including any layer you had hidden on purpose. (The Events row has its own visibility toggle and is left alone by solo.) On the Events row, **Ctrl+click** the eye to hide only the events **with a graphic**; Ctrl+click again to hide only the events **without a graphic** instead, and keep Ctrl+clicking to switch between the two. The eye turns amber while one kind is hidden; a plain click hides all events, and the next click shows them all again.
- **Opacity slider**: Adjust the overall transparency of the layer. Dragging the slider adjusts opacity only — it no longer reorders the layer.
- **Select several rows**: Ctrl/Meta-click toggles a row; Shift-click selects the visible range. This selection does not change the active layer. It can include tile layers, Events, shadows, and individual graphic layers; group headings cannot be selected. When selected rows support the same action, visibility and opacity can be changed together, and extended or shadow layers can be reordered as a group.
- **Edit several tile layers**: Brush, Eraser, Fill, Rectangle, Ellipse, Line, and Magic Eraser apply to all selected tile layers as one action, with one Undo. A selection that includes Events, shadows, or graphic layers disables tile-editing tools. Clear, delete, and reorder are available only when the selected rows support the operation.
- **Drag a layer row**: Drag an extended layer by its name to reorder it; if several compatible extended rows are selected, they move together in their existing order. Shadow rows can also be reordered as a group. Native and graphic rows keep their existing ordering limits. (Dragging from the eye icon, opacity slider, or delete button does nothing, so you can use those controls freely.)
- **Right-click**: Rename a layer, **Copy Layer**, **Cut Layer**, **Paste Layer**, **Duplicate Layer**, **Clear Layer**, or (extended layers only) **Delete Layer**. All of these work on *any* layer, native included — a copy, cut, paste, or duplicate always becomes (or lands in) a new extended layer when there's nowhere else for it to go, since a native layer is a fixed slot. Click a layer row to give the panel focus, then **Ctrl+C** / **Ctrl+X** / **Ctrl+J** do the same from the keyboard when no area is marked on the map (with an area marked they act on the area), and **Ctrl+V** pastes the layer when a layer copy is your latest copy. A copy keeps every tile's own tileset, extra autotile, and per-tile settings (opacity, rotation, hue, passage, priority, terrain) — it's a real copy of what's painted, not just the tile shapes. Copies are named after the source layer: `"Ground"` → `"Ground copy"` → `"Ground copy 2"`, and so on. **Paste Layer** always asks first — pick **Replace** to overwrite the tiles on the layer you right-clicked **Paste as New Layer** to add the clipboard as a fresh layer instead, or **Cancel**. Either answer is a single step to undo with Ctrl+Z. **Clear Layer** erases every tile on the layer but leaves the layer itself in place — the one destructive action available on a native layer — and asks for confirmation first (undo with Ctrl+Z like any other paint). **Delete Layer** removes the layer entirely and is only offered for layers you added; native layers can't be deleted. Adding a copy is subject to the same layer-count limit as adding a layer normally — you'll see a "Layer limit reached" message if the map is already at the maximum.
- **Click a shadow sub-row**: Select that shadow — its sub-row highlights, a cyan outline draws on the canvas, and (in Dim mode) only that shadow recovers full opacity while others stay dimmed. Press `Ctrl+D` to deselect.

## Fog, Panorama, and Custom Layer Groups

Besides tile layers, the Layer Panel hosts **image layer groups** — full-screen graphics drawn above or below your tiles. Two groups are always there:

In native mode, use the fog and panorama rows to edit the tileset's single fog or panorama. The panorama has a graphic and hue. The fog also has opacity, blend mode, zoom and X/Y scroll speed. Use **Tools → Maker Studio Features** to access the grouped controls below.

- **Fog Layers** — drawn *above* all tiles, like RPG Maker XP's fog, but you can stack as many as you want. Images come from `Graphics/Fogs/`. New fog layers start at 20% opacity.
- **Panorama Layers** — drawn *beneath* all tiles, replacing the tileset's single panorama. Images come from `Graphics/Panoramas/`. New panorama layers start at full opacity. See [Map Management](map-management.md#panorama-layers-and-battleback) for how existing tileset panoramas are picked up automatically.

Both groups work the same way:

- **+** on the group row adds a layer; each layer gets its own sub-row with edit and delete buttons.
- The **group eye icon** shows/hides every layer in the group at once; opacity is set per layer in the edit popup.
- The **edit popup** picks the image with the standard image picker (live preview, favourites, Browse) and offers per-layer **hue**, **opacity**, **blend mode** (normal/add/subtract), **zoom**, **scroll X/Y** speeds, **Follow camera** (lock the image to the screen), and — for world-anchored layers — a **Parallax** slider (0–1): `1` moves with the map, `0.5` is the classic RMXP panorama half-speed, `0` stays fixed on screen.
- **Presets** in the popup header saves the image and every setting above (opacity included) under a name, and applies a saved one with one click. Each group keeps its own list — fog presets, panorama presets and one list per custom group.
- Everything is rendered live on the editor canvas (scrolling included) and in-game by the MakerStudio plugin, clipped per map so connected maps don't bleed into each other.
- **Animated GIF and WebP** images play on a loop, in the editor and in game. In game this needs an mkxp-z engine (Essentials v20+ and La Base de Sky); classic RGSS (BES, Essentials v17) does not play them. Animated images ignore **hue**, because the engine cannot recolour them. Every frame stays in memory, so keep them small: an animation over about 256 MB once decoded (e.g. 70 frames at 1280×720) shows only its first frame in the editor.

**Custom layer groups**: mods can register extra groups of the same kind, each with its own `Graphics/` subfolder and its own draw priority (below or above the tiles). They appear as additional group rows in the Layer Panel and are saved inside the map file, so they keep rendering in-game even when the mod isn't installed.

Above-tile groups (fog and custom groups with priority ≥ 0) are listed near the top of the panel; below-tile groups (panorama and negative-priority custom groups) sit at the bottom, mirroring their draw order.

## Collision Overlay

Press C to toggle the collision overlay. This displays passage flags directly on the canvas as directional arrows and blocked/open indicators. Collision is read from the top of the stack down: a blocked direction on a tile stays blocked, a passable priority-0 tile (such as a floor painted over a wall) opens the cell and hides everything below it, and a passable priority-1+ (overhead) tile lets the check continue to the tiles below. Passage and terrain are resolved from each tile's source tileset when it has one; bush, counter and terrain markers follow their own stack rules.

## Priority and Layer Order

A tile with positive priority draws above any priority-0 tile in the same cell, even from a lower layer. This applies to native and extended layers in the editor, map images, simulator, and game. The editor and map images use layer order to break priority ties. In the simulator and game, each tile’s priority also determines how it overlaps characters.
