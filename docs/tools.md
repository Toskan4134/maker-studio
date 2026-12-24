# Tools Guide

## Available Tools

| Tool | Key | Description |
|------|-----|-------------|
| Brush | B | Paint tiles. A translucent preview of the tile(s) you're about to place follows the cursor. Supports multi-tile stamps and adjustable brush size. Shift+paint places tiles without changing the neighbouring autotiles. Ctrl+drag locks painting to a single axis. |
| Eraser | E | Erase tiles back to empty. Has its own adjustable eraser size. Ctrl+drag locks erasing to a single axis. |
| Fill | F | Flood-fill a contiguous area with the selected tile — or with the selected multi-tile pattern, repeated across the filled area. On an autotile, only the clicked edge or corner shape is filled; Ctrl+click fills the whole autotile. |
| Wand | Shift+S | Select matching tiles on the active layer. Ctrl/Meta adds matches to the current selection — Ctrl+click an already selected autotile to add all its shapes, edges and corners included; Shift removes them; no modifier replaces it. Continuous selects only the connected region; turn it off to select every match on that layer. |
| Magic Eraser | Shift+E | Erase tiles matching the tile under the cursor on every selected tile layer. On an autotile, only the clicked edge or corner shape is erased; Ctrl+click erases the whole autotile. Continuous limits each layer to the connected region; turn it off to erase all matches on each layer. |
| Rectangle | R | Click and drag to fill a rectangular area. Tile pattern preview shown while dragging. Turn off **Filled** in the toolbar to draw only a 1-tile outline. Hold Shift while dragging for a square. |
| Ellipse | O | Click and drag to paint an ellipse inside the dragged box. Works like Rectangle, including the **Filled** option. Hold Shift while dragging for a circle. |
| Line | L | Click and drag to paint a straight 1-tile-thick line, diagonals included. Brush size does not apply. |
| Eyedropper | I | Pick a tile and its properties from the canvas. |
| Select | S | Click and drag to select an area. Drag the selection to move tiles. Ctrl+drag to add tiles, Shift+drag to remove tiles from selection. |
| Pan | Space (hold) | Pan the viewport. |

Wand and Magic Eraser use the same **Continuous** option as Fill. Matching compares tile ID and autotile name. The Wand builds its selection on the active layer, and that selection limits painting across all selected tile layers. Brush, Eraser, Fill, Rectangle, Ellipse, Line, and Magic Eraser apply to selected tile layers as one action, so one Undo restores all of them. Rectangle, Ellipse, and Line share one toolbar button; a multi-tile pattern repeats from the shape's top-left corner. The toolbar shows only the options used by the active tool.

> **Switching layers clears the selection** whenever you cross into or out of the Events layer: a tile selection is dropped when you go to Events, and selected events are dropped when you go back to a normal layer.

> **On the Events layer**, only **Brush**, **Eraser**, **Select**, and **Pan** apply — Fill, Rectangle, Ellipse, Line, and Eyedropper are disabled, and brush size has no effect. Select box-selects events for group move/delete. See [Events Editor](events-editor.md#tools-on-the-events-layer).

> **Autotile previews:** when an autotile is selected, the Brush hover preview and the Rectangle, Ellipse, and Line drag previews show it fully edge-bordered — corners, edges and interior render just as they will be placed, and the preview connects to matching autotile already on the map. A locked autotile detail part previews as the exact part you picked. The placed result matches the preview.

## Brush Properties

When a tool is active you can adjust per-tile properties before painting. These are set in the Tile Properties panel:

- **Opacity**: 0–100 % (how transparent the tile appears).
- **Rotation**: 0--360 degrees.
- **Hue**: 0--360 (color shift).
- **Saturation**: 0–100%. At 0%, the tile is grayscale. At 100%, its colors reach their maximum saturation at the same lightness. The starting value reflects the selected tile. Existing tiles and presets keep their previous appearance.
- **Lighting**: -255 to 255 (brightness).
- **Flip H / Flip V**: Flip the tile horizontally or vertically.

When no tile is selected in the palette or on the map, the property controls are disabled and numeric values show an em dash (—).

A slider whose value differs from its default shows its label in the accent colour; click the label to reset just that property. The circular-arrow button in the panel header resets them all, and **Apply to Selection** (next to the preview) applies the current values to the selected tiles.

Rotation and flipping do not apply to autotiles: an autotile picks its pattern from the tiles around it, so a rotated or mirrored one would no longer match the edge it was chosen for. While an autotile is selected the four transform controls are greyed out ("Autotiles cannot be rotated or flipped — their pattern depends on the surrounding tiles"), and the Edit menu items and Q / W keys do nothing.

### Game properties

Below the sliders, **Priority**, **Terrain** and **Passage** override what the Tileset Editor says about the tiles you paint, for those tiles only. Each one starts at **Auto**, which keeps following the tileset, so a later Tileset Editor change still reaches the tile.

- **Priority** and **Terrain**: pick a value from the same lists as the Tileset Editor, including terrain tags and priorities added by mods or named by you.
- **Passage**: the four arrows and **Bush** / **Counter** each cycle **Auto → On → Off** on their own. A direction set to On blocks movement that way (red); Off opens it (green). Marking only Bush leaves the directions following the tileset. Arrows refer to the tile as you see it, after rotation and flipping.

Click a label to put that property back to Auto. Overrides work with **Apply to Selection**, presets, the lock and the Eyedropper, show up in the collision overlay and the simulator straight away, and need the MakerStudio plugin in-game. The **Tile Info** panel shows the values you will paint: its **Properties** row reads **Default** or **Custom**, and overridden values, arrows and flags are drawn in the accent colour.

### Lock

The lock button in the Tile Properties panel header (an open or closed padlock icon) controls what happens when you pick a different tile.

- **Unlocked** (default): selecting another tile resets all brush properties to defaults — you start each tile fresh.
- **Locked**: the current brush properties stay applied to whatever you pick next, so you can paint many different tiles with the same effect.

The lock state is remembered across sessions. The Eyedropper always applies the picked tile's properties regardless of the lock state — picking with the eyedropper is treated as "give me this exact tile."

### Presets

Click **Presets** in the Tile Properties panel header to open the preset manager. From here you can:

- **Save current** as a new named preset — useful for combinations you reuse (e.g. "Faded Night", "Sepia").
- **Use** a saved preset on the current brush — the dialog closes after using it (double-clicking a preset does the same).
- **Rename** an existing preset.
- **Overwrite** a preset with the current brush values.
- **Delete** a preset.
- **Export** your presets — choose a folder and each preset is saved as its own `ms_<name>_<index>_preset.json` file. **If you have presets selected, only those are exported**; with nothing selected the active library goes out. The button tells you which it is (`Export 3…` when three are selected).
- **Import** one or more preset files at once — select several files in the picker and they all merge in. Nothing you already have is deleted. Presets with a new name are added straight away, and one that arrives identical to what you already have is left alone without asking. If any imported preset shares a name with one of yours but holds *different* contents, a list opens with all of them at once: grouped by folder, everything ticked, with a checkbox per preset and per folder. Untick the few you want to keep as they are, click a preset's name to compare **Yours** against **Imported** side by side (script snippets keep the script editor's syntax colors), tick **Show diff** to collapse that into a single pane where the lines that change are marked in place (red for what goes, green for what comes in), still with the editor's syntax colors, then **Replace N** — or **Keep all mine** to leave everything untouched. Files holding a different kind of preset (e.g. shadow presets) are skipped.

A preview canvas shows what the highlighted preset would look like applied to the currently selected tile. With a project open, the manager has Project and Global tabs; project presets live with that game, while global presets remain shared across projects. Search spans both libraries, and each tab shows its matching count. New presets, folders, and imports go to the active tab. Copy to... keeps a preset in its current library while copying it to the other. Import files keep the existing JSON format, exports work as before, and both libraries are remembered across sessions. Folded-folder preferences stay on this computer.

**Selecting several.** Click a preset to select it, **Ctrl+click** to add or remove one, **Shift+click** to take everything between. Clicking a **folder's name** selects the folder and everything inside it (the arrow beside the name folds it instead). With more than one thing selected, the right side swaps to a list of what you picked plus **Move to**, **Export** and **Delete** — so you can file, share or clear a handful of presets in one go instead of one at a time.

**Folders.** The **+** button offers *New Preset* and *New Folder*. A folder can be empty — it stays until you delete it. Presets go in and out of folders by **dragging** (the whole selection travels if you drag one of the selected ones) or with **Move to**: drop one on a folder (or on any preset inside it) to file it there, and drop it in the loose area below the folders to take it back out. Dropping one preset on another also reorders. Right-click a folder to rename it or delete it; deleting asks whether the presets inside should go with it or simply move out. Deleting a **selected** folder from the bulk panel always takes its presets with it. Folded folders **stay folded** — the arrow beside a folder's name is remembered, so the ones you closed come back closed next time you open the dialog (renaming a folder reopens it).

## Brush & Eraser Size

Use the `[` and `]` keys to decrease or increase the brush size while the brush tool is active, or the eraser size while the eraser tool is active. Alt + scroll also adjusts the active tool's size.

## Painting Without Touching Neighbours (Shift)

Hold Shift while painting with the Brush, or while clicking with the Eraser, Fill or Magic Eraser, and the autotiles around what you paint keep their current shape: only the cells you paint pick their borders. Use it to place a corner or edge piece next to an existing autotile without it reconnecting.

## Axis-Locked Painting (Ctrl+Drag)

With the Brush or Eraser tool active, hold Ctrl and drag. The first tile you move off the click position picks the axis (horizontal or vertical, whichever you moved farther on), and all subsequent painting snaps to that single axis. Releasing Ctrl mid-stroke unlocks and resumes free painting.

## Custom Shape Brush

A Custom Shape Brush lets you build a reusable brush from a shape, a weighted pool of tiles, and a set of paint properties. It works with the Brush, Eraser, Fill, Rectangle, Ellipse, and Line tools.

### Opening the editor

Open the Brush Editor from either of:

- The **Brush tool's hover popover** in the toolbar (hover the Brush tool button).
- **Tools → Brush Editor** in the menu bar.

The Brush hover popover also has a **quick switcher**: a dropdown listing saved brush presets from both the Project and Global libraries, plus Default (square) and Custom (unsaved). Pick one to activate it immediately without opening the editor.

Once you've used a custom brush, a compact indicator on the toolbar shows its **name** (its preset name, or "Custom") and works as an **on/off switch** between that brush and the default square brush. Click the toggle (or press **A**) to flip between them — the indicator stays visible, dimmed, while switched off so you can flip back. Click the **✕** to clear the brush entirely and forget it (the indicator disappears, leaving you on the default square brush).

### Building a brush

[![Brush Editor with the Custom shape selected and a cross drawn on the grid.](../docs-site/public/guide-media/brush-en.webp)](../docs-site/public/guide-media/brush-en.webp)

The editor has three sections:

- **Shape** — pick **Square**, **Circle**, **Diamond**, **Plus**, or **Custom**. The size slider sets the footprint, bounded by the **Min size** / **Max size** you set below it. There is no hard upper limit on size — set Max as large as you like. **Custom** instead gives you a grid: set its Width and Height, then click cells to toggle them on or off and draw any shape you like. Resizing the grid keeps the cells you've already drawn.
- **Tiles** — build a weighted pool of tiles the brush draws from.
  - **Add fixed tile** adds the tile currently selected in the palette.
  - **Add Current Tile** adds a special entry that always uses whatever tile is selected at the moment you paint (you can have at most one of these).
  - You can also add **multi-tile groups** — a small grid of tiles that always paint together, aligned to the map grid. Groups stay coherent within a stroke (no stray tiles breaking them up mid-group), while single tiles scatter independently per cell.
  - Each entry has a **weight**; the percentage shown next to it is the chance that entry is picked, normalized against the others. Remove an entry with its **✕**.
  - Leave the pool empty to simply paint the currently selected tile.
- **Shared Properties** — the visual properties baked into painted tiles: **Hue**, **Saturation**, **Lighting**, **Opacity**, and a **Transform** group (rotate 90° either way, flip horizontal/vertical — ignored for autotiles). These apply to the whole brush. To give a specific tile in the pool its own values, select it and edit — it then carries an override. Click **Clear (follow shared)** on a tile to drop its override and go back to using the shared set. (Priority, terrain tag, and passage are not set here — painted tiles inherit those from the tileset.)

A **live preview** in the editor shows the brush's shape filled with a representative sample of its tile pool and properties, so you can see the result before painting.

Click **Apply** to save the brush, or **Close** to discard your changes.

### Size, Eraser, and other tools

- **Brush size**: drag the size slider in the Brush hover popover, or use `[` / `]`, or **Alt + scroll**. The size is clamped to the brush's Min/Max range. A "Brush N×N" hint flashes on the canvas as you resize.
- **Eraser**: while a custom brush is active, the Eraser uses the same **shape** but keeps its **own size** (separate from the brush size, also clamped to the brush's Min/Max). Resize it the same way — `[` / `]` or Alt+scroll while the Eraser tool is active. An "Eraser N×N" hint flashes. The tile pool is ignored — erasing always clears to empty. (Custom mask shapes have no scalar size, so resizing is a no-op for them.)
- **Fill**: flood-fill matches the clicked region (same tile / autotile) but writes tiles from the brush's weighted pool into each filled cell.
- **Rectangle / Ellipse / Line**: each cell of the dragged shape takes a tile from the brush's weighted pool. A seeded preview ghosts the pool tiles across the shape while dragging.

### Saving and sharing

Click **Presets** in the editor to save the current brush as a named preset, apply a saved one, or **Export** / **Import** brushes as files to share them or move them between projects. The brush's size range travels with it, so an imported brush keeps its own Min/Max. (This works just like the Tile Properties presets — see [Presets](#presets) above.)

## Multi-Tile Stamps

To paint more than one tile at a time, click and drag in the Tile Palette to select a rectangular group of tiles. Press Q or W to rotate the stamp counter-clockwise or clockwise — a stamp that contains any autotile is left as-is, since autotiles cannot be rotated. Dragging near the top or bottom edge of the palette auto-scrolls so you can select tiles outside the visible area.

The whole stamp follows your cursor, exactly as the preview shows it. **Clicking places it in one go** — a house, a tree or a doorway. **Holding the button and dragging keeps painting the pattern as you move**: the pattern goes on repeating from where you first clicked, so moving one tile to the right adds one more column of it rather than jumping a whole stamp-width at a time. A floor, a fence or a striped path fills in continuously. Holding Shift keeps neighbouring autotiles as they are, as it does with the Brush; to lay a stamp along a straight line, use the Line tool.

**Fill** uses the pattern too: flood-fill an area with a multi-tile selection and the pattern repeats across it, anchored on the tile you clicked. Gaps in the stamp are left untouched.

A stamp does not have to be rectangular: **Ctrl+click** a tile to add it to the current
stamp and **Shift+click** one to take it out, exactly like building a selection on the
map. Tiles you leave out become gaps — painting skips them instead of writing anything
there, so you can stamp an L, a ring, or scattered detail in one stroke. The palette
outlines each chosen tile individually once a stamp has gaps.

The magnifier button in the **Tile Palette** header scrolls the palette to your
selected tile and centres it — handy in tall tilesets after picking a tile with the
eyedropper.

## Switching Tilesets in the Palette

The search box at the top of the Tile Palette filters every tileset by name, graphic file, or id. Type to filter, use the arrow keys and Enter (or click) to pick one, and the palette switches to show that tileset's tiles. Picking a tileset closes the dropdown and removes focus from the search box, so the next keypress goes to your map rather than the search field.

## Autotiles in the Palette

Below the tileset grid, the **Autotiles** section lists every named autotile from your `Graphics/Autotiles/` folder. Click the header to expand or collapse it.

- **Search**: type in the search box above the autotiles grid to filter the list by name (case-insensitive, matches any part of the name). Click the **×** button to clear the search and show every autotile again.
- **Names on hover**: hover over any autotile in the grid and a small tooltip shows its name.
- **Select to paint**: click an autotile to select it for the Brush, Fill, Rectangle, Ellipse, and Line tools.
- **Autotile Pattern** shows all 48 patterns of a graphic. Open it from **View → Panels → Autotile Pattern**, or right-click a graphic in the palette and choose **Open Autotile Pattern**. In grouped mode, you can also double-click a graphic and pick a pattern to paint as a fixed piece. The button to the right of the tabs switches between the 48 patterns and the original image; in the original image, clicking a tile picks the pattern it shows, and Ctrl+wheel or +/- zooms (**Fit** resets the view). The open tabs, their order, and the active tab are remembered per project. Use the tabs to switch between open graphics and drag them to reorder and drag the panel tab to dock it or move it to a separate window.
- **Resize the list**: drag the bottom edge of the autotiles grid to make the section taller or shorter. The height you pick is remembered, like your panel layout.
- **Follows your selection**: the section opens on its own whenever an autotile becomes selected — including picking one off the map with the Eyedropper or ALT+click — and collapses again as soon as you select a plain tile.
- **Picked autotiles travel between maps**: the Eyedropper identifies named autotiles by graphic and retains their source tileset. Painting uses that source's native slot when it has one, otherwise it stays a named autotile, so a matching slot or name in another tileset cannot change its graphics or properties.
- **Tiles keep their source:** named autotile selections and tiles picked from another tileset retain that tileset's identity. Equal tile ids or autotile names from different tilesets are not treated as the same tile by fill, wand or erase-matching tools; copy, paste and selection moves keep the source and tile properties.

If your filter matches nothing, the section shows **"No autotiles match."**; if the project has no autotiles at all, it shows **"No autotiles found."**

## Live Tileset Graphic Updates

If you edit a tileset's graphic file in `Graphics/Tilesets/` while the project is open — repaint it in an external editor, replace it, or drop in a new version — the Tile Palette picks up the change and redraws with the new image automatically, no reload needed. (This matches how autotile graphics in `Graphics/Autotiles/` refresh.)

## Selection Tool

- **Click and drag**: Select a rectangular area.
- **Ctrl + click/drag**: Add tiles to the current selection (union).
- **Shift + click/drag**: Remove tiles from the current selection (difference).
- **Click on a selected tile + drag**: Move the selection to a new position.
- **Ctrl+A**: Select all tiles on the current layer.

Selections can be non-rectangular when using Ctrl/Shift. The highlight overlay makes selected cells visible with a gold fill and cell borders.

### Turning a Selection Into Your Brush

Anything already on the map can become your brush. Select it with the Select tool, then **right-click →
Use Selection as Brush** (also **Edit → Use Selection as Brush**, or **Ctrl+B**). The selected tiles
become the current stamp and the Brush tool takes over, so you can immediately paint copies of that
patch anywhere — no hunting for each tile in the palette.

- Non-rectangular selections keep their shape: the cells you left out become gaps the brush skips.
- Tiles from another tileset keep painting from that tileset.
- Named autotiles cannot be carried into a stamp, so those cells come through as gaps. Ordinary
  tileset autotiles are fine — they re-border themselves when you paint them.
- The map selection is released as soon as the brush is made, so you can paint straight away instead
  of being stencilled into the area you copied from.
- The Tile Palette shows no highlight for a brush taken from the map — the tiles are scattered around
  the tileset, and marking them there would point at cells you never chose.

To go back to nothing selected in the palette, use **Ctrl+Shift+D** (**Edit → Clear Tile Selection**).
That drops the stamp and any selected autotile; it does not touch a selection on the map, which is
still **Ctrl+D**.

### Painting Inside a Selection

A selection now **stays** when you switch to another tool and start painting, and it acts as a stencil:
Brush, Eraser, Fill, Rectangle, Ellipse and Line only write inside the selected cells, so you can paint freely over the
edges without touching anything outside. Fill stops at the selection border too — it fills the part of
the matching region that falls inside it. Press **Esc** (or Edit → Deselect) when you want to paint
outside again.

### Dragging Off the Map

Rectangle, Ellipse, and Line can start or end in the empty area beside the map. The full drag defines the shape, and only tiles inside the map are painted. This also works with Shift for circles and squares. Select drags snap to the nearest border tile, and clicking outside the map starts a new selection. For all four tools, you can finish an active drag by releasing the mouse button outside the canvas. Press Escape before releasing the mouse to cancel the drag and keep your previous selection.

## Undo / Redo with Selections

Selections share the map's Undo / Redo history. Making a selection with Select or Wand, adding to it (Ctrl) or removing from it (Shift), Select All, Deselect and Esc are each one step: Ctrl+Z brings back the previous selection, Ctrl+Y reapplies it. Clicking Deselect when nothing is selected adds no step.

When you move a selection, the marquee follows the move on Undo / Redo — undoing puts both the tiles and the selection back where they were before the move, and redoing reapplies both.

## Copy and Paste

- Ctrl+C copies the selected cells from the tile layers selected when you copy, including tile properties. A copy of **one** layer pastes onto the active layer. A copy of **several** layers pastes all of them, each onto its own layer, whatever layer is active: each copied layer goes to the layer with the same index and, if that index doesn't exist in the destination map, to an added layer with the same name. A copied layer with no match in the destination map is created as a new layer with the same name, and a message tells you so before you place it. Layer and tiles undo together in one Ctrl+Z.
- Tileset origin is part of copied tile data, including native tiles copied from their map, so pasting on another map does not reinterpret a matching numeric id using the destination tileset.
- Ctrl+X cuts the selected cells from the selected tile layers. Delete clears those cells from the selected tile layers. Moving a selection moves its contents on those layers too, including hidden layers.
- Ctrl+V enters paste preview mode. Move your cursor to position the paste, then click to commit. Empty cells of the copy leave the destination untouched. Turn on **Edit → Advanced Clipboard → Empty Cells Erase on Paste** to make them erase instead (the setting is remembered, and the preview marks those cells in red). Unselected cells in an irregular selection always stay untouched.
- Ctrl+Shift+C / Ctrl+Shift+X (Copy / Cut Visible Layers) copy or cut the selection across every **visible** tile layer, while respecting the selection shape.
- Cut, Copy, Paste and the **Advanced Clipboard** submenu are in the **Edit** menu and in the map's right-click menu.
- Ctrl+Shift+V (Paste into Selected Layers) lets you pick the destinations. Copied layers fill the stack **bottom-up**: the lowest copied layer goes to the lowest selected layer, and so on. With fewer selected layers than copied ones, the rest continue into the layers right above: copy layers 2 and 3, select layer 1, and they land on 1 and 2. When the next layer above is one you added, Maker Studio asks whether to use it or create new layers (**Remember my choice** saves the answer; change it later under **Edit → Advanced Clipboard → Extra Copied Layers**, or turn the question on or off under **Help → Application Warnings**). With no layer left above, new layers are created and named after their position in the stack: the 5th tile layer is **Layer 5**, and so on.
- Duplicate copies all selected tile layers and opens the advanced paste preview. Each move, cut, delete, or paste across layers is one undo step.
- Press Escape to cancel the paste preview.
- **Between two open projects:** enable **Edit → Advanced Clipboard → Cross-Project Clipboard** in both windows, then a tile (or all-layer) copy can be pasted into another project's window. Off by default.

## Quick Reference

- Alt + click acts as an eyedropper without switching away from your current tool.
- Right-click opens a context menu.
- Ctrl + B turns the current map selection into your brush.
- Q and W rotate the brush or stamp counter-clockwise and clockwise.
- Ctrl + drag with the Brush or Eraser locks painting to a single axis.

## Audio Browser

**Tools → Audio Browser…**, or the **Audio** button on the toolbar, opens your project's audio
folders for listening — no event needed. Switch between BGM, BGS, ME and SE, search by name, and
play / pause / stop with volume and pitch. Pitch resamples like the game does: raising it plays the
clip higher *and* faster.

The repeat button under the transport cycles through **Repeat one** (the default — the track loops),
**Repeat all** (when a track ends the next one in the list plays, wrapping back to the first) and
**No repeat**. Turn on the **Keep playing after closing** switch at the bottom of the browser — or **Tools → Keep Audio Playing After Close** —
to keep listening while you work. Reopening the browser brings you back to the track that is playing,
with its volume and pitch; press Stop there, or switch the option off, to end it.

Subfolders such as `Audio/SE/Cries/` show up as folders you can expand, in the Audio Browser and in
every audio picker (Play SE, Play BGM, Map Audio…), so you can pick a nested file without browsing for it.

When the same name exists in more than one format (`fog2.ogg` and `fog2.mp3`), each file gets its own
row with its extension, so you choose exactly which one plays.
