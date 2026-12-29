# Changelog

User-facing changes to the Maker Studio app and its game-side plugin.

## v1.12.2

A fix and polish release: map versions stay applied while the game runs and no longer cut off the event in progress, the Wand, Fill and Magic Eraser tell the edges and corners of an autotile apart, and events reopen on the page you left. Mods can be opened from a link on a web page, and the MCP server can edit every part of an event.

### Additions
- 🪄 **Wand, Fill and Magic Eraser match autotile shapes** — clicking an autotile selects, fills or erases only the edge or corner shape you click; **Ctrl+click** takes the whole autotile. **Shift+click** with Fill and Magic Eraser keeps the neighbouring autotiles unchanged, and the toolbar's **Controls** button lists the active tool's Ctrl and Shift gestures.
- 👁️ **Hide events with or without a graphic** — **Ctrl+click** the eye of the Events layer to hide only the events with a graphic, and again to hide only those without one.
- 📑 **Events reopen on their last page** — opening an event takes you back to the page you last had open in it, until you close Maker Studio.
- 🧩 **Snippets in Conditional Branch** — the **Script** condition has the **Snippets** button and the code editor.
- 🔗 **Links to the Marketplace** — `maker-studio://marketplace/<mod id>` on a web page opens the Marketplace with that mod in the search box. Installing still asks for your permission.
- 🖼️ **The window icon reaches the whole system** (Supporter) — it also shows in the title bar and on the Windows shortcuts, the Linux app menu and the macOS Dock.
- 🤖 **The MCP server edits every part of an event** — single pages, fields and commands, advanced conditions and move routes. It also works on map versions and changes a map's tileset, music, panorama and battleback.

### Fixes
- 🎮 **In-game fixes** — an event that is running when a map changes version keeps going to its end, instead of stopping halfway or crashing on La Base de Sky 1.3; a map keeps its version after a live reload and when you walk back into it from a connected map; events with a tile graphic past the end of their tileset no longer crash the game; maps with many events run faster; and exporting a map from the debug menu of La Base de Sky 1.3 includes the extended layers, effects and shadows. Update the integration (**Help → Check Game Integration…**) to get these fixes.
- 🎵 **Saving a map version keeps its music and encounters.**
- 📁 **A moved or deleted project no longer comes back as an empty folder** when you open it from a favorite or a shortcut.
- 🔄 **Events that use a tile as their graphic refresh** when the tileset file changes.
- 🧭 **Draw path starts on the right tile** when the route has forward or backward steps before it, and draws those steps.
- 🕹️ **In the Game Simulator, events with Through stay inside the map.**
- 🌍 **Event command options and button names are translated into Spanish.**

## v1.12.1

A fix release: projects with many tilesets open in under a second and use far less memory, files changed by another program reload in the editor instead of being overwritten, tiles stay pixel-aligned, and bridges on extended layers work with the automatic bridges of La Base de Sky 1.3.2. The map editor can also draw the map by priority, as it looks in game.

### Additions
- 🧭 **Render order** — **Map → Render Order** (or **P**, or the **Layers / Priority** toolbar button) switches the map editor between **By Layers**, which draws the layers in order with every event on top, and **By Priority**, which draws the map as it looks in game. Your choice is remembered.
- 🔄 **Files changed outside Maker Studio reload** — maps, tilesets and the database written by another program, a script or the MCP server reload in the open editor instead of being overwritten by its next save. If you have unsaved changes in them, Maker Studio asks whether to load the version on disk or keep yours.
- 🎯 **Scroll to the current map** — a new button in the map tree brings the open map into view.
- 🧩 **Shift+erase keeps neighbouring autotiles** — like Shift+paint, erasing with Shift held leaves the autotiles around it unchanged.
- 💶 **Supporter Lifetime from 10 €** — the minimum price drops from 15 € to 10 €.

### Fixes
- ⚡ **Projects open faster and use less memory** — tileset graphics load when a map opens instead of all at once when the project opens, so a project with 89 tilesets opens in under a second instead of five and uses hundreds of MB less.
- 🧱 **Tiles stay pixel-aligned** — tiles no longer jump by one pixel in the map editor, and the neighbor maps preview has no seams between tiles, keeps every pixel when you zoom in and opens without a jump.
- 🎮 **In-game fixes** — bridges painted on extended layers work with the automatic bridges of La Base de Sky 1.3.2, and events marked to go above a bridge draw above it while the player walks underneath; the plugin loads on La Base de Sky games that ship without Ruby's JSON library; Action Button events with a tile graphic from another tileset trigger when you talk to them; and live reload applies passage, priority and terrain edits to tiles from other tilesets. Update the integration (**Help → Check Game Integration…**) to get these fixes.
- 🕹️ **The Game Simulator draws tile events** with the map's tileset instead of a placeholder marker.
- 🗂️ **Priority and terrain dropdowns in the Tileset Editor** list the built-in, named and used values only, instead of hundreds of bare numbers when a mod adds a high one.
- 👁️ **A second Alt+click on a layer's eye shows the other layers again.**
- 📜 **The tileset palette keeps its scroll position** after **Edit Tileset**.
- 🔽 **Dropdowns stay inside their panel**, and the self switch selector fills its row.
- 🔧 **The Git dialog no longer hangs** when git stops responding, and it can be closed while it loads.
- 🖼️ **The MCP server reads a graphic again once it changes on disk**, so map previews no longer draw the wrong tiles after a tileset is rebuilt.

## v1.12.0

Maker Studio 1.12.0 adds Live Share (beta) to edit a project with other people in real time, per-tile priority, terrain and passage, animated fogs and panoramas with presets, named self switches and an Audio Browser that keeps playing after you close it. Layers can be hidden only in the editor, shadows fall over blocked tiles, settings live in fewer files and Supporter licenses move to a new store.

### Additions
- 🤝 **Live Share (beta)** (Supporter to host, free to join) — edit one project with other people in real time from **File → Live Share (beta)**. The host shares a session code and admits each guest; everyone sees each other's cursors, can follow someone's view, and gets map edits as they happen and saved data, scripts, plugins, graphics and audio as soon as they are saved. Project mods are installed only after you agree to each one. The host can kick or ban participants. Everyone needs the same project open, for example a clone of the same Git repository, and the same Maker Studio version. See [Live Share](live-share.md).
- 🧱 **Priority, terrain and passage per tile** — **Priority**, **Terrain** and **Passage** in **Tile Properties** override what the Tileset Editor says for the tiles you paint, and only for those. Each direction, **Bush** and **Counter** cycle **Auto → On → Off** on their own, and **Auto** keeps following the tileset. **Tile Info** shows whether the values you will paint are **Default** or **Custom**. Update the integration to get them in-game.
- 🌫️ **Animated fogs and panoramas** — fog and panorama layers play animated GIF and WebP images on a loop, in the editor and in game on mkxp-z engines (Essentials v20+ and La Base de Sky). The graphic picker plays them too.
- ⭐ **Fog and panorama presets** — **Presets** in the fog, panorama and custom group popups saves the image and every setting under a name, with a preview, and applies it with one click.
- 🔘 **Named self switches** — every self switch list has **Add new** to create your own beyond A–D. Name, rename and delete them like Terrain Tag labels; self switches your events already use appear on their own.
- 🎞️ **Animation preview** — on a character sheet, **Preview animation** in the graphic picker plays a row, a column or every frame at the event page's speed, with zoom and pan.
- 🔁 **Repeat modes and background music in the Audio Browser** — the repeat button cycles **Repeat one**, **Repeat all** and **No repeat**, and **Keep playing after closing** (also in **Tools**) keeps the track going while you work. Audio subfolders show as folders in the browser and in every audio picker, and a name saved in several formats gets one row per file.
- 🏠 **Replace a stamp on the map** — **Replace on map** in a stamp's row repaints every exact copy of it on the open map, with the stamp's current shadow, in one undo step.
- 🧩 **Autotile source image** — the Autotile Pattern panel switches between the 48 patterns and the original image, which zooms; clicking a tile there picks the pattern it shows.
- 🗺️ **Native tile graphics for events** — one tile of the map's own tileset used as an event page graphic is saved the RPG Maker XP way, so it works without the plugin. With **Tools → Maker Studio Features** off, the graphic picker works like RPG Maker XP.
- 🛒 **New store** — Supporter licenses are sold at the new store, linked from **About** and the Welcome page: pay what you want from 15 €, use discount and gift codes, and find your keys or free a computer in **My licenses**.
- 🧪 **Mods can install project files** — Mod API 1.0.5 lets mods write and remove images, audio and plugins in the project.

### Fixes
- 🌫️ **Fogs stay in place after a transfer** — a fog no longer shifts or wraps when you arrive from another map. The subtract blend mode draws as in-game, and hiding one fog, panorama or shadow no longer hides its whole group.
- 👣 **Player Touch works on walkable picker tiles**, and the shadows of Overworld Shadows EX stay visible on them.
- 🔄 **A soft reset no longer crashes the game** with the integration installed.
- ↩️ **Q and W rotate like the rotate buttons** without moving the selection.
- 📊 **Your global stats are no longer reset** when you restart the app.
- 🪟 **Dialogs open and stay below the title bar** when you drag or resize them.
- 🖥️ **Git no longer flashes console windows** on Windows.

### Changes
- 👁️ **Hide a layer only in the editor** — a click on a layer's eye now hides it in Maker Studio while it still shows in the game. **Ctrl+click** (the eye turns red) or **Hide in Game** in its right-click menu also hides it in game.
- 🌳 **Shadows fall over blocked tiles** — a shadow now covers water, walls, fences and any other impassable tile it crosses, instead of leaving a tile-sized hole on each one. Only the tiles that cast a shadow, overhead tiles and extended layers stay in front of it. The editor, the Game Simulator, image export and the game all agree. Update the integration (**Help → Check Game Integration…**) to get it in-game.
- 🗃️ **Settings in one file** — the editor's settings, stats, recent and favorite projects, window and branding preferences and global presets now live in a single `settings.json` in the app data folder. Each project keeps two files in `.maker-studio/`: `project.json`, with neighbor maps, project presets and the game executable, which you share through version control, and `local.json`, with your personal stats, which Git ignores. Your existing files move into them automatically the first time you open the new version. The project's other editor files also move from `Plugins/MakerStudio/003_Editor/` to `.maker-studio/`.
- 🧠 **Redesigned advanced conditions** — rows stack in narrow columns, **ON / OFF** and comparisons are button pairs, the green **Add** button opens a menu of row types, and removing a row asks first while highlighting what goes.
- 💧 **Holding Alt shows the eyedropper** — over the map, the cursor turns into the eyedropper while Alt is held, so you can tell an Alt+click picks a tile instead of painting. The eyedropper icon and cursor also have a new, closed pipette drawing.
- ⌨️ **K plays and pauses the Game Simulator**, so Space stays free for panning.
- 🔑 **Only days you use the app offline count** — the license is checked on every launch and allows 14 days of offline use since the last check; days the app stays closed no longer count.
- 🏷️ **Maker Studio Autotiles and Effects is now Maker Studio Features** in the **Tools** menu.

## v1.11.1

A fix release: huge tilesets draw as fast as small ones, a crash on Linux when scrolling through tilesets is gone, copied events paste after switching maps, and Maker Studio draws its own title bar, which you can hide on desktops that already show one.

### Additions
- 🪟 **Maker Studio title bar** — Windows and Linux get a title bar drawn by Maker Studio, which removes the doubled bar on some Wayland desktops. **Help → Settings → Window** chooses whether to keep it, hide it while maximized or always use the system's title bar instead.
- 🎨 **Customizable title bar** (Supporter) — replaces the title bar colour: **Apply the current theme to the title bar** makes it follow your theme's colours and font, and **Reveal the title bar pattern under the mouse** shows its checker pattern on hover.
- 📚 **One footer for every Database tab** — shortcut help, undo/redo and **Apply** sit in the same bar on every tab. Switches and Variables get undo and redo, including renames, and **F2** renames the selected entry in any tab.

### Fixes
- 🧱 **Huge tilesets draw quickly** — very large tilesets are drawn in strips, so any tileset RPG Maker XP can address redraws as fast as a small one. The limit is the RPG Maker XP maximum of 32384 tiles, and the large tileset warning is gone.
- 🐧 **No crash when scrolling through tilesets on Linux** — turning the mouse wheel over the tileset palette no longer crashes the editor.
- 📋 **Copied events paste after switching maps.**
- 🖱️ **The mouse wheel is ignored while you pan with the middle button**, so it no longer scrolls or zooms in the middle of a pan.
- 🗂️ **The Database controls button stays at the right end** of the tab bar.

## v1.11.0

Maker Studio 1.11.0 adds reusable multi-layer stamps, reference images and neighbor maps on the canvas, editors for the whole RPG Maker XP database with Battle Test, Line and Ellipse tools, layer-aware copy and paste, and a redesigned Git dialog that resolves merge conflicts. It also adds integration builds for Pokémon Essentials v22 and La Base de Sky 1.3.

### Additions
- 🏠 **Stamps** — save a tree, a house or a fence as a reusable stamp with tiles on several layers and its own shadow, taken from the palette or the map. Pick it in the new **Stamps** tab of the Tile Palette and use it with the Brush, Fill, Rectangle, Ellipse or Line: each piece lands on its own layer, each copy casts its own shadow and each action is one undo step. Tile Properties (rotate with Q/W, flip, hue, saturation, lighting, opacity) apply to the stamp you are painting without changing the saved one. Stamps are global, so every project can use them.
- 🖼️ **Reference images** — bring a PNG, JPEG or WebP sketch into a map with **+** in **Reference Layers**. Move, resize, rotate, flip and fade it on the canvas. References are saved per map, refresh when the original image changes and only appear in the editor.
- 🧭 **Neighbor maps** — **Manage Neighbor Maps** (right-click a map in the tree or the canvas) connects maps by side and offset with a live preview of the shared edge. **View → Show Neighbor Maps** draws the neighbors' edges dimmed around the active map; double-click one to open it.
- 📚 **The whole RPG Maker XP database** — Actors, Classes, Skills, Items, Weapons, Armors, Enemies, Troops, States and System now have editors: parameter charts and an **EXP Curve** for actors, a **Formation** editor for troops and **Battle Test** as in RPG Maker XP. Deleting a record closes the ID gap and updates references across the project. Database tabs can be reordered and hidden.
- 📏 **Line and Ellipse tools** — **Line** (L) draws a straight 1-tile line, diagonals included, and **Ellipse** (O) fills the dragged box. Rectangle and Ellipse get a **Filled** option, and Shift keeps them square or round. Shapes can start or end beside the map, and Escape cancels a drag.
- 📋 **Layer-aware copy and paste** — a copy of several layers pastes each one onto its own layer and creates missing layers in the same undo step. **Ctrl+Shift+V** pastes into the selected layers, **Ctrl+Shift+C** / **Ctrl+Shift+X** copy or cut every visible layer, and empty copied cells only erase with **Edit → Advanced Clipboard → Empty Cells Erase on Paste**.
- 🔀 **Redesigned Git dialog** — a compact toolbar, line counts for text files, before/after previews of maps and images with pan and zoom, copy actions on commits and faster status checks. When Pull hits a conflict, the merge stays open: compare each file, choose **Keep mine** or **Use theirs**, then **Complete merge** or **Abort merge**.
- 🎮 **Pokémon Essentials v22 and La Base de Sky 1.3** — new integration builds. Switch an installed integration to another build from **Help → Check Game Integration…**.
- 🧩 **Native autotiles and effects** — turn off **Tools → Maker Studio Autotiles and Effects** to work only with what RPG Maker XP supports: the tileset's own autotiles, fog, panorama and battleback, and the native event commands for them. Autotiles can also be grouped into one list, and **Autotile Pattern** is now a dockable panel.
- 🧱 **Tileset improvements** — tileset graphics of any width, full-length autotile animations, deleting several tilesets at once, **Change ID** that updates every map using the tileset, and placeholder tiles when a map's tileset is missing. The Tileset Editor selection works like the map selection, with undo.
- 🚶 **Reworked Draw path editor** — **Walk**, **Jump** and **Set Start** tools, drag-to-reorder steps, one undo per stroke, and a start position worked out from earlier commands.
- 🎨 **Color tone presets** — **Normal**, **Black**, **B&W**, **Dark**, **Sepia**, **Sunset** and **Night** in the tone commands; new Screen and Picture tone changes start at 20 frames.
- ⏳ **Wait for the player's route** — **Wait for Move's Completion** can wait only for the route the event gave the **Player**.
- 🌈 **Absolute saturation** — Saturation in Tile Properties goes from 0 % (grayscale) to 100 % (full color). Existing tiles and presets keep their look.
- 🎛️ **Game executable** — choose which executable Run Game and Battle Test launch in **Help → Settings → Game**.
- ⌨️ **Shortcut help in every editor** — a keyboard button in the event editor, Scripts, the simulator and other editors lists their shortcuts, and many more actions can be rebound.
- 🗺️ **Smaller additions** — a **Duplicate Map** button in the Maps panel header, **Discard Changes** on a map tab, a setting for the opacity of dimmed layers, mouse-wheel selection on closed dropdowns, animated events and autotiles under **View → Animate Map Editor**, a **Help → Application Warnings** list of toggles, toasts that stay while hovered, and **Refresh** and **Reload** in the Marketplace.
- 🤖 **More MCP tools** — AI assistants can keep working on a project in the background, edit closed projects, database records and scripts, validate a project, run simulator scenarios, and preview and edit neighbor maps and reference images.
- 🧩 **For mod developers**: Mod API **1.0.4** — map neighbors and reference layers, shadow configuration (`ctx.shadow.getConfig` / `setConfig`), absolute saturation, per-call executables in `ctx.editor.runGame()`, and labels for shortcuts in the contextual help. Tile writes from a mod now undo as one step, and extended layer indices agree everywhere.

### Fixes
- 🎮 **In-game fixes** — swimmer trainers walk up to the player again; tile priority is respected across layers; a follower jump no longer crashes; La Base de Sky footprints no longer crash after a transfer or on connected maps; tile-graphic and Block events keep their collision when another plugin replaces `Game_Map#passable?`; native layers stay above tinted tiles; vertically flipped tiles, shadow depth and fog blend modes display correctly; and **Stop Animation** events loop through every column. Update the integration (**Help → Check Game Integration…**) to get these fixes.
- 🎞️ **GIF and WebP exports animate Stop Animation events.**
- 🐧 **Tile color previews work on Linux.**
- ↩️ **Native autotile graphics can be undone and redone** in the Tileset Editor.
- 🧹 **Interface polish** — event cell markers stay visible over event graphics, the location picker scrolls to the selected map, Tile Properties controls are disabled when no tile is selected, and dropdowns are capped in height.

### Changes
- 🖌️ **Ctrl+click no longer draws a line with the Brush** — use the new **Line** tool.
- 🧾 **Redesigned Tile Properties and Tile Info** — more compact, and Tile Info adds a passage compass and a summary of the selection.
- 💧 **Opacity is shown as 0–100 %** in Tile Properties, the Brush Editor, shadows and fog, so typed values match the readout.
- 📦 **Shorter integration names** — builds are now named `PE21`, `LBDS1.2` and so on; installed integrations with the old names keep working.
- 📄 **Distribution terms** — the editor's terms ship as `EDITOR-LICENSE.txt` with each release.

## v1.10.0

Maker Studio 1.10.0 adds event presets and multi-event selection, lets you pop panels out into their own windows, makes selections part of the undo history, and lets Shift paint without reshaping the autotiles around it. It also fixes several in-game issues with shadows, NPCs and tiles from other tilesets.

### Additions
- ⭐ **Event presets** — save any event as a preset, with every page, condition, graphic and command, in the project's library or in a global one shared by all your projects. Place it on any empty cell from the right-click menu (**Presets…**) or the Events panel; right-click an event and pick **Add to presets** to save it in one step. The event editor can also load a preset into the event you are editing. Tile property and brush presets get the same **Project** / **Global** libraries.
- 👥 **Select several events at once** — **Ctrl+click** events with the Brush, press **Ctrl+A** for every event on the map, or Ctrl/Shift+click rows in the Events panel. Move, cut, copy, paste, delete or save them as presets together: a pasted group keeps its layout, and each action is one undo step.
- 🪟 **Pop panels out into their own windows** — right-click a tab and pick **Pop out to window**, or drag a tab outside the editor. Handy on a second monitor; popouts are saved with your layout and reopen where you left them.
- 🖌️ **Paint without reshaping autotiles** — hold **Shift** while painting with the Brush and the autotiles around it keep their shape (place a corner piece next to an existing path without it reconnecting). Drawing a line moves to **Ctrl+click**; Ctrl+drag still locks painting to one axis.
- ↩️ **Selections can be undone** — making a selection with Select or Wand, adding to it or removing from it, Select All, Deselect and Esc are each one undo step. The undo history now keeps 200 steps instead of 100.
- 📌 **Back where you left off** — the Database reopens on the last tab and entry you had selected, a tileset you applied or saved reopens at the same scroll position, and map tabs come back in order, skipping maps that were deleted.
- 🏷️ **Panel headers with quick actions** — Maps, Layers, Events, Tile Palette and Tile Properties share one header with **Add**, **Delete** and **Presets** buttons, and **F2** renames the selected map, layer or event.
- 🤖 **More MCP map tools** — AI assistants connected through MCP can resize maps and create shadow, fog and panorama layers.
- 🧩 **For mod developers**: Mod API **1.0.3** — panels keep working when popped out into their own window (`ui.popupDocument()`), keyboard shortcuts can be limited to one part of the UI (`registerShortcut` with a `scope`), and the multiply blend on graphic layers is gone.

### Fixes
- 🎮 **In-game fixes** — shadows no longer draw lower layers above upper ones; an event showing a tileset tile beyond the tileset's database rows no longer crashes the game on entering the map; in Pokémon Essentials 17.1 and BES5, changing maps no longer puts NPCs back at their start or brings back erased events; tiles from other tilesets no longer vanish and lose their collision after Continue or a live reload; and La Base de Sky footprints no longer appear on a tile covered by another ground tile. Update the integration (**Help → Check Game Integration...**) to get these fixes.
- 🌫️ **Fog and panorama images reload live** — editing a fog or panorama image on disk now updates the map canvas and a running playtest.
- 🧱 **The event editor no longer crashes** when opening or editing an event with a collapsed block.
- 🗂️ **Changing the active map's tileset switches the tile palette too**, instead of leaving the old tileset in it.
- 🧹 **Interface polish** — long map names in the map tree are cut with an ellipsis and scroll on hover, the tile palette is no longer capped at 300 px wide, the autotiles resize grip drags smoothly, dropping a favourite on the Welcome screen no longer opens that project, the Brush no longer shows a line preview during a Ctrl+drag, and the crash recovery dialog no longer shows a literal `\n`.

### Changes
- 🎯 **Alt+click picks a tile and switches to the Brush** — Fill and Rectangle stay active after the pick.
- 👁️ **View → Events submenu** — **Show Events** and **Show Event Cells** are grouped under **View → Events**; **Create Events on Double-Click** moves to the **Tools** menu.
- 🌗 **Multiply blend removed from fog and panorama layers** — no game engine can draw it; layers that used it now show as Normal, which is what the game always showed.
- ⌨️ **Ctrl+R and F12 work everywhere** — Reset App and DevTools now work inside dialogs, text fields and the simulator. Ctrl+R asks to save, discard or cancel when maps have unsaved changes.
- 🎨 **Refreshed controls** — dropdowns match the app's menus, active tabs get an accent bar, checkboxes and switches follow the theme, and add buttons get a green icon.

## v1.9.2

A hotfix release: Maker Studio no longer reports false hangs after WebView timer pauses, Pokémon Essentials BES5 no longer recurses during movement, and Git can refresh remote status with an optional automatic fetch while keeping Pull manual.

### Additions
- 🔄 **Check remote Git changes** — **Fetch** refreshes ahead/behind counts without changing project files. Optional auto-fetch is off by default and checks every five minutes when enabled; it never merges or pulls for you.

### Fixes
- 🧯 **No false “not responding” alerts** — pauses in WebView timers no longer look like hangs. Unexpected process exits still produce a report for the next launch.
- 🚶 **BES5 movement no longer recurses** — update the game integration (**Help → Check Game Integration...**) to get the fix.
- 🔀 **Pull preserves local commits on conflicts** — Pull requires a clean repository and automatically aborts a failed merge, leaving local commits intact.

## v1.9.1

A hotfix release: events that show a tileset tile now block or let you pass like that tile painted on the map, the map tree keeps its order in RPG Maker XP, the "not responding" prompt no longer appears after the app sat in the background, and the free trial and Supporter links open the new store.

### Fixes
- 🧱 **Tile graphics on events act like painted tiles** — an event whose graphic is a single tileset tile now uses that tile's passability, as if it were painted on the event's cell: a walkable floor lets the player cross a wall underneath, and a blocking tile blocks a floor. **Through** still ignores it. The game and the Game Simulator agree, and it keeps working after a soft reset. Update the integration (**Help → Check Game Integration...**) to get the in-game fix.
- 🗺️ **The map tree keeps its order in RPG Maker XP** — opening the project in RPG Maker XP after reordering or nesting maps in Maker Studio no longer scrambles its map tree.
- ⏱️ **No more false "not responding" prompts** — leaving Maker Studio in the background or putting the computer to sleep no longer shows the "Maker Studio no responde" prompt and a crash report. A real hang is still caught 30 seconds after you come back, and the prompt now has clear **Esperar** (wait) and **Cerrar Maker Studio** (close) buttons instead of Yes/No.
- 🛒 **Licence links open the new store** — the free trial and Supporter purchase buttons now open store.toskan.es (same products and prices).

## v1.9.0

Maker Studio adds an MCP server, a 7-day free trial and paid Supporter licence, reusable tileset bundles, project-file support, and crash recovery.

### Additions

- ⭐ **Free Trial and Supporter licences** — start a 7-day free trial or activate a paid Supporter licence. Both include a local MCP server, a custom window icon, a themed title bar, Welcome screen personalization and favorite-project shortcuts. Supporter adds its title and badges, the Discord activity badge and server role, and may include selected new features early.
- 🤖 **MCP follows your active project** — set up Codex or Claude Code once at user scope, or use JSON config with another local stdio client. Active-project mode requires an open project, follows the focused Maker Studio window and includes unsaved map edits. Fixed `--project <game-dir>` mode remains available to pin a project and edit its files while Maker Studio is closed.
- 📁 **Project files** — create or open `.mkst` files; older `.makerstudio` files still work.
- 🎨 **Reusable tileset bundles** — export selected tilesets and their referenced graphics to a ZIP, then import them into another project with conflict options and archive validation.
- 🧯 **Crash reports, logs and map recovery** — review editor error details, keep a session log, and restore maps autosaved before a crash.

### Fixes
- 🧱 **More reliable maps and event previews** — improve rendering stability and event-command previews, and prevent integrations from setting up maps before the game is ready.
- 🔗 **Windows links open in the default browser** — authorization and other external URLs now open in your default browser.
- 📜 **Long Conditional Branch scripts show in full** — a Conditional Branch with a Script condition now shows the whole script on one line in the event command list, using the available width instead of cutting it at 30 characters.

## v1.8.2

A hotfix release: tiles from other tilesets and named autotiles stay visible after reopening a project, tiles with incomplete properties save correctly and switching projects no longer mixes up tileset graphics.

### Fixes
- 👻 **Tiles no longer vanish after reopening a project** — tiles painted from another tileset and named autotiles (and, before 1.8.1, pasted tiles) could turn invisible in the editor after closing and reopening a project. They were always saved correctly and showed in RPG Maker and in-game; now they show in the editor too.
- 🎨 **Tiles with incomplete properties save correctly** — tiles whose properties were only partly set (for example by a mod) are no longer saved as fully transparent or greyscale.
- 🔀 **Switching projects shows the right tileset graphics** — opening another project no longer shows the previous project's tileset graphics when both have tilesets with the same name.

## v1.8.1

A hotfix release: floors painted over walls are walkable again, pasted tiles keep their graphic and a game crash with extra autotiles is gone.

### Fixes
- 🚶 **Floors over walls are walkable again** — a priority-0 tile painted over a blocked one decides the cell again, as in RPG Maker, so a floor laid over a wall can be walked on. Overhead tiles (priority 1 or higher, ★) still let a block below them apply. This replaces the 1.8.0 rule where a block on any layer kept the cell blocked; the collision overlay, the Game Simulator and the game all agree.
- 📋 **Pasted tiles keep their graphic** — tiles pasted on a map no longer turn invisible while keeping their collision, and tiles already affected show up again when the map is opened.
- 💥 **Fixed a game crash with extra autotiles** — a map using extra autotiles could crash the game while drawing (`undefined method '[]' for nil`). Update the integration (**Help → Check Game Integration...**) to get the fix.

## v1.8.0

Projects get built-in version control: commit changes, browse the commit history and compare files, images and maps without leaving the editor. This release also keeps every tile tied to the tileset it came from, asks before discarding command edits, draws fog under in-game screen effects and fixes two game crashes.

### Additions
- 🌿 **Git integration** — the new **Git** button in the menu bar commits the project files you select, discards a file's changes without restarting the editor, and pulls, pushes or switches branches using the Git installed on your computer. A project that is not a repository yet can be initialized from the same window.
- 🕰️ **Commit history with rich previews** — **Commit history** draws your branches as a graph (up to the 1,000 most recent commits) and lists each commit's **Changed files**. Compare a file with its previous version **Side by side** or **Unified**, with syntax highlighting for Ruby, JSON, Markdown and more; scripts, database records and maps get structured comparisons (maps also a visual side-by-side), images open in a zoomable viewer and audio plays in place. Very large files wait for **Load anyway** so they never slow the editor down.
- 📍 **Move routes know where they start** — the path editor works out the starting tile from earlier commands on the same page (location changes, swaps, previous routes) and marks it as estimated when a branch or variable makes it uncertain. **Set Start** still overrides it.
- 🏷️ **Pasted events get sensible names** — a default name follows the new ID (`EV001` pasted as event 4 becomes `EV004`), and a custom name gets the next free number (`Guard` → `Guard 1` → `Guard 2`). The first paste after a cut keeps the original name.

### Fixes
- 🧱 **Tiles keep their own tileset's properties** — tiles and autotiles painted, picked or pasted from another tileset keep their own passage, priority and terrain tag in the editor, the Game Simulator and in-game, and Fill and Wand no longer mistake them for a same-numbered tile from a different tileset.
- 🎭 **Events and fog draw in the right order** — overlapping event graphics draw back-to-front by depth (tall graphics included) on the canvas, in exported images and in the simulator. In-game, fog now sits below weather, pictures and screen overlays, and follows screen tone and flash.
- 💥 **Fixed two game crashes** — choosing the last option of a nested Show Choices crashed the game (`undefined method 'indent' for nil`); saving the event now adds the branch endings the game needs. Entering a map with an event that uses a tileset tile as its graphic no longer fails with "Operation not supported for mega surfaces". Update the integration (**Help → Check Game Integration...**) to get the in-game fixes.
- ↩️ **Undo after a save sticks** — undoing an event creation, deletion or edit after saving is written on the next save, so deleted events no longer come back and undone ones no longer linger.
- 🎬 **Correct command defaults** — a new **Scroll Map** starts at Down, distance 0, speed 4, and **Change Graphic** in a move route saves the highlighted frame without another click (older commands set to Retain open as Down).
- ⌨️ **Shortcuts stay inside dialogs** — while a dialog is open, the editor behind it no longer reacts to its shortcuts; the dialog's own controls keep working.
- 📜 **Scripts.rxdata opens when your scripts are extracted** — selecting it in the Scripts window now shows its loader instead of doing nothing.
- 🔄 **Updates show up on startup** — the app checks for a new version when it starts and shows it before asking about the project's integration.

### Changes
- 🛡️ **Ask before discarding command edits** — closing a changed command form with Escape, a click outside, the close button or Cancel asks whether to **Apply & Close**, **Discard** or keep editing. Unchanged forms still close straight away.
- 🚧 **Collision combines every layer** — a blocked direction on any native or extra layer stays blocked, even under a priority-0 tile placed on top. The collision overlay, the Game Simulator and the game all apply the same rule.

## v1.7.1

This update keeps Move Route actions in click order and makes large-tileset warnings easier to manage.

### Changes
- ⚠️ **Manage large-tileset warnings** — open the tileset from its warning, dismiss future warnings, and re-enable them from **Help → Show Application Warnings Again → Re-enable Large Tileset Warnings**.

### Fixes
- 🔀 **Keep Move Route actions in click order** — after each insertion, the selection advances to the next position so successive clicks preserve their order.

## v1.7.0

Map editing gets a major pass: organize whole map trees, edit several layers together, use new selection tools, and export timestamped images. This release also improves rendering recovery, saved-map loading and app updates.

### Additions
- 🗺️ **Manage map trees in batches** — select, move and delete several maps at once; reorder map tabs and keep your tab layout between sessions.
- 🪄 **Paint and select faster** — use the Wand and Magic Eraser, edit multiple layers together, and copy or paste a selected layer.
- 🖼️ **Export maps with more control** — choose whether invisible events appear in an image and get timestamped PNG exports.
- ⚙️ **Change more map settings from events** — edit the full layer property set and create layers at runtime.

### Fixes
- 🎨 **Recover the canvas after rendering interruptions** and reload saved maps correctly when continuing a game project.
- 🔄 **Improve updater behavior** on Windows and Linux, and correct event transparency options.
- 👆 **Select all text with a fourth click** in the editor.

## v1.6.1

An event-editor release: the Move Route editor is rebuilt around a sequence panel and grouped actions, event targets are picked from a real event list, and the pickers remember where you were.

### Additions
- 🧭 **A new Move Route editor** — the route lives in a **Sequence** panel on the left with a live step count, and the actions sit on the right grouped into **Movement**, **Orientation**, **Route timing**, **Behavior**, **Appearance & frames** and **Other actions**. Drag the divider (or focus it and press **← / →**) to resize the sequence list; on small windows the groups collapse to one column. Move actions get their own clipboard — **Ctrl+C / Ctrl+X / Ctrl+V** never overwrite copied event commands — and new or pasted steps land above the selection, always inside the route.
- 🎯 **Event targets come from an event picker** — **Set Move Route** and **Control Variables → Character** open the event picker dialog instead of a raw id field: **Player**, **This Event** and every event on the current map, shown with padded id and name (`003: Guard`).
- ⌨️ **Pickers remember and navigate** — the switch and variable pickers preselect the entry you last used or renamed in the project, **↑ / ↓** walks the filtered list, and in the graphic picker **↑ / ↓** selects and previews the previous or next graphic after clicking the folder or favourites list. Searchable pickers open with the focus where you expect it, and **Play SE** starts straight from the audio selector.
- 🔲 **Selecting a block's opening command highlights the whole block**, nested rows included, so what you see selected is exactly what delete, copy, drag and reorder will touch.

### Fixes
- 🔀 **Fixed inserting a Show Choices before another one** — the new command now gets its own When / End block, the existing block and anything between them stay untouched, and cancelling removes only the provisional block.
- 🔢 **Fixed Control Variables → Character carrying over the previous source's value as an event id** — switching to Character now restores **Player** and **Map X**.
- 📝 **Fixed multiline command previews while editing** — continuation rows stay intact, the preview keeps each line's prefix and indentation, and long labels scroll on hover without re-rendering the list on every keystroke.
- ⌨️ **Fixed command-list and move-route shortcuts going quiet** after using the toolbar or clicking empty space — they stay active across the whole editor, still yielding to text inputs and dialogs.

## v1.6.0

Every event command describes itself in the list now, in its own colour — battle commands included. The Scripts window edits any script source the project actually has, whole records copy and paste across the editor, and presets learn multi-selection and an import that asks before overwriting.

### Additions
- 🎨 **A colour per command** — every event command paints its row in its own colour now, and continuation rows (text lines, branch elses, move steps) follow the command they belong to. Settings → Appearance grows an **Individual commands** group with one row per command, and an **RPG Maker XP palette** button that fills the whole set at once, light and dark.
- ⚔️ **The battle commands join the editor** — **If Win / If Escape / If Lose / Battle End / Shop Goods** were unknown to the editor: raw JSON forms, no colour, no block structure. They are real commands now, **Battle Processing** builds and syncs its branch skeleton the way Show Choices does, shops saved in the old shape are adopted on open, and the Game Simulator skips the whole battle block instead of running the win, escape and lose bodies in a row.
- 📝 **Every command row describes itself** — the text after a command's name is written for every code now, not just a few: options by name ("Scroll Map: Down, 3 tiles, speed 4"), items, actors and skills by name, and the later picture rows name their file.
- 📜 **The Scripts window edits any script source** — the list was tied to Scripts.rxdata; it now edits whichever source the project has: Scripts.rxdata, Data/Scripts when the project extracted its scripts, and every Plugins/ folder. Folder sources show a real tree, and you manage the files right there: new file or folder, rename, delete (multi-select included), drag onto a folder to move. The sidebar is resizable, folds and width persist, and the window reopens where you left off. Snippets insert at the cursor now.
- 🗂️ **Copy, cut, paste and duplicate whole records** — every list that holds a record now shares one clipboard: an event page, a tileset, an animation, a common event, a switch or variable name, a whole map layer — copy out of one slot, paste into another, or into another Maker Studio window behind the cross-project toggle. **Ctrl+J** duplicates whatever is selected, and each list keeps its own Ctrl+Z history.
- 🧩 **Presets grow up** — select several presets or folders with Ctrl/Shift and move, export or delete them in one action; the detail pane edits a snippet's code in place; a new snippet can be cut from the editor selection; and importing asks before overwriting — a clash list shows yours against the imported, with a diff, and you tick what to replace.
- 👆 **Double-click the blank row at the end of the command list** to append a command — same as double-clicking the empty space below.
- 🧩 **For mod developers**: Mod API **1.0.2** — event command colours are public: a mod theme can recolour a single command without leaving its category behind, and `commandSchemas()` reports each command's colour category and owning code.

### Fixes
- 🌉 **Shadows no longer draw over an active bridge** — while you cross a bridge the engine forces its tiles to z=0, which sank the shadow's source tiles under the shadow itself.
- 💥 **The Screen Flash preview shows the configured colour** — the swatch was white whatever you picked; it now blends the colour by Strength.
- ⏱️ **Fixed Control Timer running one second per minute** — the editor stored frames where RPG Maker XP stores seconds, so a one-minute timer ran one second in game.
- 🔢 **Fixed the Change HP / SP / EXP / Level rows** reading every option after the actor one off — a missing parameter shifted the rest.
- 🔥 **Fixed a game crash (NoMethodError) in La Base de Sky and Pokémon Essentials projects** when a follower stepped onto a tile no layer decided — the plugin asked the engine for an API RPG Maker XP doesn't have.
- 💧 **Fixed the eyedropper / ALT+click not scrolling the palette** after a click on the palette itself.
- 🧱 **Fixed painting a native autotile over an extra one resurrecting the old name** — the cell kept the displaced autotile's name and drew the old graphic with the new pattern.
- 🖼️ **Fixed autotile previews in the Tileset Editor** showing the last animation frame instead of the first.
- 🗑️ **Fixed deleted maps leaving their render caches behind**, so the next map to take the freed ID rendered with the deleted map's tileset until it was re-picked. **Escape on the Events layer** drops the tile selection now too.
- 💾 **Fixed saving a tileset after painting past the end of a short terrain-tag / priority / passage table** — the save failed with an error.
- 🗺️ **Fixed the transfer-player map picker getting stuck on placeholder tiles.**
- ↩️ **Undo got honest** — cancelling a just-created event deletes it again instead of leaving an empty one on the map; creating one is a single Ctrl+Z; duplicating or pasting a layer is one undo, not two; and reordering layers, which was never undoable, now is.

### Changes
- ✂️ **Show / Move Picture rows are trimmed to name + opacity** — origin, xy, zoom and blend are almost always the defaults and buried the two facts worth scanning for; Move Picture appends the tween duration.

## v1.5.0

Move routes are drawn on the map now instead of clicked together one **Move Up** at a time. The editor installs the game-side plugin by itself, whole maps travel between projects with Ctrl+C / Ctrl+V, any map can change its ID without breaking the transfers pointing at it, and the Show Text box finally tells you what all those `\c[…]` codes do.

### Additions
- 🚶 **Draw path… — the visual move-route editor** — a **Draw path…** button next to Test Move Route opens the map itself and lets you click the route onto it instead of stacking Move Up twelve times. Extend the path with the arrow keys, turn in place with Ctrl+arrows, undo with Backspace, delete several steps at once, and **Apply as Move Route** writes it back. If the command already had a route, it opens showing it, so you extend or trim instead of starting over — and a route that follows a **Wait for Move's Completion** starts from where the previous one ended. Every key in the editor is rebindable.
- 🧩 **The editor installs the game plugin for you** — when a project has no integration, the dialog now offers a **Build** dropdown with every supported engine: pick yours, press **Install**, and it downloads the right zip and sets up `Plugins/MakerStudio/` itself. The two paste-in builds (Essentials v17.1 and BES v5) turn the button into **Download** and then **Open Folder**, since those are one script you paste into the Script Editor by hand.
- 🔤 **Text codes, right in the Show Text box** — a **Text codes** button opens a reference of every message code your game understands, grouped into Substitution, Style and Flow; click one and it lands where your cursor was. Typing `\` filters the same list into an autocomplete you can pick from with the arrow keys. La Base de Sky projects also get that base's extra codes, including the **NameBox** ones, which are copied to your clipboard for a Script command.
- 📋 **Copy a whole map into another project** — **Ctrl+C** in the map list copies the map with all its layers, events and versions, and **Ctrl+V** pastes it into the tree, exactly as RPG Maker XP does. Turn on **Edit → Cross-Project Clipboard** to make it work between two Maker Studio windows. **Delete** removes the selected map from the keyboard too.
- 🗂️ **Reorderable map tabs, and a session that comes back whole** — drag tabs into the order you want, and reopening the project restores the whole set of tabs in that order with the map you were last editing active, not just the first map in the list.
- 🔢 **Change a map's ID** — **Change ID…** in the map tree moves a map to any free number and rewrites **every Transfer Player command in the project** that pointed at it, follows the player start position and renames its baked shadows; the toast says how many commands were updated. New maps also reuse the free IDs left by deleted ones instead of always taking the next number.
- ⚔️ **The battleback belongs to the map, not to the tileset** — a map you never set one on still shows the tileset's, so a fresh project looks like RPG Maker XP; the moment you pick one, that map keeps its own and other maps on the same tileset are left alone. Map versions each get theirs.
- 🏷️ **Game names in Settings** — rename the folder your game keeps its saves in (`Game.ini`'s title) and the caption of the game window (`mkxp.json`), without leaving the editor or touching anything else in those files.
- 🖼️ **Current tileset in the graphic picker** — an event's graphic list starts with a **Current tileset** row, so you can grab tiles from the map's own tileset without browsing for it.
- 👀 **Command rows say more without being opened** — summaries now carry real values instead of bare ids, Transfer Player rows name where they go (`007: Pewter City (12,8)`), long rows scroll sideways when you hover them instead of being cut off, and Text, Comment and Script lines are shown without the wrapping quotes.
- 🎚️ **Every slider takes a typed value** — double-click a slider's number and type the exact one you want, anywhere in the editor.
- 🔄 **Both update checks show two versions** — the one you have and the newest one available, for the editor and for the game-side plugin.
- 🖌️ **Brush strokes can start off the map** — begin a stroke above or to the left of the map edge and the part that lands on the map is painted, instead of nothing happening.
- 🧩 **For mod developers**: Mod API **1.0.1** — mods can restyle any built-in editor UI (`ui.decorate`), add their own content to editor surfaces through named slots, teach the **Game Simulator** to run Script commands and conditions, ask whether the project is an LBDS one, and read where their event command was placed. Mods that need a newer editor than yours are now held back with a **Needs a newer editor** chip instead of failing halfway.

### Fixes
- 🧱 **Fixed an eyedropped autotile turning into the wrong tile** on a map using a different tileset — the pick now travels by name, not by slot.
- 🖌️ **Fixed extra autotiles not connecting mid-stroke** — a stroke drawn with one of the game's own autotiles now joins up as you draw, instead of freezing on the first shape.
- 👻 **Fixed the paint preview of an eyedropped autotile** showing the wrong piece.
- 🎨 **Fixed the palette showing another map's tileset** when several maps came back at once on reopening a project.
- 🏃 **Fixed event Frequency having five levels instead of six** — the page dropdown, Change Freq and the simulator all stopped at *Higher*, silently downgrading events set to *Highest*.

### Changes
- ⬆️ **Insert and Paste now land above the selected row**, as a sibling, instead of inside whatever block was selected. To put a command inside a block, insert on the row that is already inside it.
- ▶️ **Run no longer saves your maps for you** — if anything is unsaved it asks first, and launches straight away when there is nothing pending.
- 🧩 **Check Game Integration has its own icon** in the Help menu.

## v1.4.0

Event pages stopped being a straitjacket: conditions can now be a tree of ANDs and ORs, a switch can be required OFF, and an event can block the tile it stands on. Graphics can be a slice of an image — pick tiles straight off a tileset and give them to an event. The tileset editor lets you write your own terrain tags, and battlebacks finally work in Pokémon Essentials, bases included.

### Additions
- 🌳 **Advanced Conditions on event pages** — a condition *tree* instead of the vanilla four checks: as many switches, variables and self switches as you want, mixed **AND / OR**, nested in groups, each one negatable. "Boss defeated **or** cheat switch on", "any one of five NPCs talked to", "rival beaten **and** not (badge 3 **or** debug mode)". Needs the MakerStudio plugin in-game; the built-in Game Simulator always honours it.
- 🔀 **Switch conditions can ask for OFF** — Switch 1, Switch 2 and Self Switch each get an ON / OFF dropdown, so a page can turn on precisely when a switch turns off.
- 🧱 **Block** — a new page option that makes the event impassable whatever the tile underneath allows. Made for events drawn with a walkable floor tile, which the player used to walk straight through.
- 🔻 **Always on Bottom** — the mirror of Always on Top: the event is drawn underneath every character, for floor decals, rugs, puddles and shadows built as events.
- 🖼️ **Use part of an image as a graphic** — pick a rectangle, or click and drag **tiles straight off a tileset**, and that slice becomes the event's graphic (also available for pictures and move routes). Everything downstream treats the slice as the whole image, so the sheet grid and the animation frames keep working.
- 🏷️ **Custom terrain tags and priorities in the Tileset Editor** — name your own terrain tags instead of living with 0–7, and extract the ones your game already defines from its own data.
- 🖌️ **Multi-tile stamps** — fill an area with a repeating pattern, drag to stamp continuously, and turn any map selection into a brush.
- 🗺️ **New Map, where you meant it** — the New Map dialog now lets you pick the parent map, and the map tree has **New Map Here**.
- ↩️ **Adding and deleting extended layers can be undone.**
- 👁️ **The event-cells view stays how you left it** between sessions, and a double-click confirms your pick in the graphic picker.
- 🐧 **Linux gets the already-running prompt too** — launching a second copy of the game asks first, as it does on Windows.
- 🧩 **For mod developers**: floating panels can set their own size, mods can read and react to events, toasts can carry up to two action buttons, and a mod can open the Keyboard Shortcuts dialog scrolled to a specific action.

### Fixes
- ⚔️ **Fixed the battleback being ignored in Pokémon Essentials and La Base de Sky** — those games read the backdrop from the map's metadata and never looked at the field the editor was writing. It now applies on every supported base (Essentials 17.1, 19.1, 20.1, 21.1, LBDS and BES), each of which keeps that metadata somewhere different.
- 🪨 **Fixed the bases not following the battleback** — picking `cave1` changed the background but left the battlers standing on grass, because Essentials names the bases after the environment. Your battleback now leads, and the environment only narrows it (`cave1_water_base0` on water, `cave1_ice_base0` on ice).
- 💥 **Fixed the plugin refusing to load on Essentials 17.1 and BES** — one line used Ruby syntax those engines are too old to parse, which took the whole plugin down at boot.
- 💾 **Fixed a crash on loading a save in Essentials 17.1 and BES** — the single-file version of the plugin had fallen behind the rest and still called a method those engines don't have.
- 🔄 **Fixed reordering extended layers not showing in the running game.**
- 🧭 **Fixed the location picker opening blank** and made its panning smooth, with a tile grid.
- 🖼️ **Fixed panoramas and battlebacks not hot-reloading** into the game you already had open.
- 👀 **Event indicators are clearer** on the map.
- 🌍 **Fixed untranslated text** in export, map versions, the tile right-click menu, and the ON/OFF labels.

### Changes
- 📄 **The per-project editor settings file is now `ms-editor-config.json`.** Existing projects are unaffected — it is created again on the next save.
- 📐 **The event editor's left panel can be resized**, and the window opens at a more sensible size.
- 🔍 **The tile info section moved to the bottom of the tileset editor's sidebar.**

## v1.3.0

The interface is yours now: pick a theme, recolour anything, and keep your place between sessions. Graphics you repaint in another program reload into the editor **and** into the game you already have running. The tileset editor moved into the Database and got a lot faster on big sheets.

### Additions
- 🎨 **Make the editor look how you want** — a new **Appearance** tab in **Help → Settings…** lets you pick a theme, switch dark/light, and recolour anything the editor draws: backgrounds, text, accents, the event command list, the Ruby syntax colours. Every colour is saved **per theme and per light/dark mode**, so your dark palette and your light one stay separate, and edits to a mod's theme are kept for the next time you turn it on. Colours update as you pick them and are stored when you press Save.
- 🖌️ **Themes from mods** — a mod can ship a full theme, including a wallpaper painted behind your map. A theme can offer both a light and a dark look and follow the Dark Mode toggle, or pin the editor to the one it was designed for. Pick one under **View → Theme** or in the new Appearance tab.
- ♻️ **Graphics reload into the running game** — repaint a tileset, autotile or character sheet in another program and it refreshes in the editor and in the playtest you already have open, without restarting either. Character sheets filed in subfolders are watched too. You can turn it off per project, or for one session from the game's debug menu.
- 🧱 **The tileset editor lives in the Database** — it is now the **Tilesets** tab: the list, the name, the graphic and the property grid on one screen. Each priority level has its **own colour** so a sheet mixing several can be read at a glance, and **Apply** saves without closing while **Save** saves and closes. Right-clicking a tile in the palette and choosing **Edit Properties…** opens it scrolled to that exact tile.
- 🎵 **Audio Browser** — a listening-only audio picker under **Tools** and in the toolbar, with a pitch slider that resamples the way the game does.
- ⚙️ **Editor settings** — a new **Help → Settings…** window: choose the size the editor opens at (default, remember the last one, maximized, fullscreen, or an exact size) and which monitor it opens on, picked by name so it survives unplugging a screen. On Windows you can also choose **which monitor the game opens on**; by default it follows whichever screen you are working on.
- 🪟 **Dialogs can be resized** — drag any edge or corner of a dialog to resize it, and when dialogs are stacked, Escape closes only the one on top.
- 🚶 **Autonomous Movement → Custom** now edits the event page's own route instead of a blank one, and **Wait for Move's Completion** can wait for one character instead of every character on the map.
- 👁️ **Alt+click a layer's eye** to show only that layer; Alt+click again puts back exactly what was visible before.
- 🗂️ **The editor remembers where you were** — reopening a project restores the map you were last editing and the map-tree folders you had folded.
- 📂 **File → Open Project Folder** and **Open Saves Folder** open those folders in your file manager.
- 🖊️ **Syntax highlighting in event script boxes**, and a **Snippets** library for the code you retype.
- 🌍 **Set Move Route is fully translated** — the route options, all 45 move actions and the Frame section.
- ⌨️ **Digit shortcuts in the tileset editor** — in Priority and Terrain Tag mode, 1–9 and 0 pick the value to paint. Rebindable.
- 🔍 **A Marketplace built for many mods** — tags in a searchable popover, All/Installed/Updates filters, a result count, and card or list views.
- 🎯 **Multi-tile stamps** — Ctrl+click adds a tile to the stamp and Shift+click removes it, on the palette and on the map.
- 🎮 **The simulator's Max FPS** is configurable, so it can match your game's own frame rate.
- 🔁 **Close and Reopen** — when the game is already running, Run can close it and start a fresh one.

### Fixes
- 🍎 **Fixed the Saves button doing nothing on macOS** — it pointed at a folder the game never writes to, and failed silently. It now opens the saves folder inside the Wine prefix the game actually ran in.
- 🎨 **Fixed parts of the interface ignoring the theme** — around 130 places were pinned to a fixed colour and never followed the theme you had chosen.
- ⌨️ **Fixed number fields you could not clear** — selecting the number and pressing Backspace snapped it straight back to the minimum. You can now empty a field; it fills in the minimum when you click away.
- 🧊 **Fixed the editor freezing when opening a very large tileset** — a 500-row sheet is no longer drawn all at once.
- ⏱️ **Fixed the simulator running every Wait 1.65× too fast**, and a move route re-issued while still running skipping its Waits.
- 🧍 **Fixed tall events flickering** over tiles set to priority 1.
- ↩️ **Fixed undoing a map resize leaving the events moved** in the saved file.
- ⌨️ **Fixed keyboard shortcuts firing while you were typing** in the event editor.
- 🖍️ **Fixed unreadable text selection** in the Scripts editor's dark theme.

### Changes
- 🖱️ **Events are created with a double-click** by default, matching RPG Maker — a single click selects the tile. Switch it back under **View → Create Events on Double-Click**.
- 🎚️ **Scrollbars are thicker and easier to grab**, and checkboxes, radios and sliders follow the theme instead of the system blue.
- 🗑️ **Deleting a layer asks first.**
- ⚠️ **"Don't warn me again" is gone from the already-running prompt** — launching a second copy of the game, or closing the one that is running, is worth confirming every time.
- 🐧 **Clear Proton Preference is only listed when there is a choice to forget.**

## v1.2.1

Hotfix for v1.2.0: the Integration stopped games from starting.

### Fixes
- 🚑 **Fixed the game refusing to start after installing the v1.2.0 Integration** — it failed at boot with a plugin error about an invalid registration key (`Invalid plugin registry key 'msintegration'` / `Clave de registro de plugin no válida 'msintegration'`). The line the editor uses to recognise which Integration you have is now hidden from the engine, so it identifies itself exactly as before without the engine ever seeing it. Affected every folder-installed Integration on every engine; if you installed v1.2.0, update to v1.2.1.

## v1.2.0

A big update to the event editor and the game-side plugin: a redesigned command picker, an editor that keeps your Integration up to date on its own, a reusable script library, per-map default music, and in-game tile colors that finally match what you see in the editor.

### Additions
- 🎛️ **Redesigned event command picker** — commands are now split across nine named tabs (Messages, Logic, Party & Items, Movement, Screen & Pictures, Audio, Actors, Battle, System) instead of three numbered pages, each with a one-line description of what it covers. The list keeps a fixed height, so the dialog no longer grows and shrinks as you switch tabs, and the picker reopens on the tab you were last using. If you have enough tabs to overflow, the tab bar scrolls with the mouse wheel and gets arrow buttons at its ends. **Favourites** can now be reordered: open the Favourites tab, click the pencil, and drag them into the order you want.
- 🔌 **The editor keeps your Integration up to date** — open a project and Maker Studio checks the plugin installed in your game. If it's older than the editor, it offers to download and install the right one for you (**Update Now**), point you at the download page, or remind you later. It works out which Integration your project uses on its own, keeps your project's mods and settings untouched, and handles the paste-in builds (BES v5, v17.1) by replacing just their script. You can run the check any time from **Help → Check Game Integration…**.
- ✂️ **Script snippets** — every script box in the event editor now has a **Snippets…** button: save the bits of code you retype, then drop them in with one click. One shared library across your whole project, with rename, overwrite, delete, and import/export to a file.
- 🎵 **Default music per map** — a new **Map Audio** dialog lets you set a map's Auto-Change BGM and BGS, so entering it starts the music you picked without needing an event to do it.
- 🧩 **One more supported engine** — vanilla Pokémon Essentials v17.1 now has its own Integration to install.
- ⌨️ **Command list touches** — multi-line commands now indent their continuation lines to line up under the command name, like the classic editor; **Ctrl+A** selects every command in the page; and cancelling an insert takes you back to the picker on the tab you were browsing.
- 🐧 **Linux polish** — `.makerstudio` project files now show the Maker Studio icon in your file manager, and the app icon shows correctly on the KDE Wayland dock.

### Fixes
- 🎨 **In-game tile colors now match the editor** — tiles with a hue or saturation change rendered far more vivid in-game than in the editor. The plugin now reproduces the editor's color math exactly, including tiles that combine hue with saturation or lighting.
- 🖌️ **Autotiles now take color and lighting in-game** — hue, saturation and lighting set on an autotile were shown in the editor but ignored by the game; they now render in-game too, animation intact, without affecting other tiles using the same autotile.
- 🧱 **Fixed tiles flickering in-game while walking** — a tile stacked on two extended layers could show one layer or the other depending on where you were standing, so parts of a map appeared and disappeared as you moved.
- 💾 Fixed Ctrl+S not saving while the Scripts window was open.

### Changes
- 🔄 **Autotiles are never rotated or flipped** — an autotile picks its pattern from the tiles around it, so a rotated or mirrored one no longer matched the edge it was chosen for (and could look upright in the editor but rotated in-game). The transform controls are now greyed out while an autotile is selected, and rotating a stamp that contains autotiles leaves them alone. Rotations saved on autotiles by older versions are ignored everywhere.

## v1.1.1

Small update: a faster way to open projects, plus editor and in-game preview performance fixes.

### Additions
- 📂 **Open a project by double-clicking it** — create a `.makerstudio` file for your project (**File → Create Project File…**) and double-click it in your file manager to launch Maker Studio straight into that project, just like RPG Maker XP's project file. (On the Linux AppImage, register it once with **Help → Install Linux File Association…**.)

### Fixes
- ⚡ **Editor performance** — the map canvas no longer lags when painting lots of tiles, tiles with color or rotation properties, or autotiles, or when working on very large maps.
- 🗺️ **Faster in-game map previews** — the debug "jump to map" and map-connection editor screens no longer freeze on maps with many styled tiles.

## v1.1.0

Update focused on stability: several in-game and editor bugs fixed, plus broader engine support.

### Additions
- 🍷 **Play/test on macOS** — the editor's "Run Game" button now launches your game through Wine on macOS (needs Wine, or Game Porting Toolkit/Whisky on Apple Silicon).
- 🧩 **Two more supported engines** — vanilla Pokémon Essentials v19.1 and v20.1 now have their own Integration to install.

### Fixes
- 🐢 **Big performance fix** — maps with lots of autotiles or extended-layer content used to run at single-digit FPS in-game; they now run at full speed regardless of map size.
- 🧱 Fixed several in-game collision bugs: tiles that should block movement could sometimes be walked through, and object hitboxes could land one tile off.
- 🎨 Fixed autotile passage/priority/terrain properties sometimes saving the wrong values to the wrong tileset, which could make a shared autotile graphic (e.g. sand, water) behave inconsistently across maps.
- 🖼️ Fixed a crash when placing tiles from another tileset onto very tall tilesets.
- 🌑 Fixed shadows occasionally drawing in front of or behind the wrong tiles.
- 👣 Fixed footprints (La Base de Sky 1.2.1) not appearing on sand painted with Maker Studio's autotiles or extended layers.
- 🔍 Fixed map search not finding maps nested several folders deep.
- 🖌️ Fixed autotile previews sometimes going blank after switching projects.
- 📐 Fixed map resize not saving events' new positions in-game.
- 💡 Fixed lighting/color effects looking different in the Game Simulator than in the actual game.
- 🧩 Fixed mods being unable to read or edit an event's list of commands.

### Changes
- 📝 The event editor now shows each line of a multi-line Show Text, Comment or Script command as its own row, matching the classic editor's look — while still selecting, moving and deleting as one command.
- 🪟 The event editor window no longer resizes itself when switching between pages.

## v1.0.0

First public release. See the [GitHub release notes](https://github.com/Toskan4134/maker-studio/releases/tag/v1.0.0) for details.
