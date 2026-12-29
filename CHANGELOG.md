# Changelog

User-facing changes to the Maker Studio app and its game-side plugin. Older
releases: see [GitHub Releases](https://github.com/Toskan4134/maker-studio/releases).

User guides and mod API reference: https://makerstudio.toskan.es/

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
- 🤝 **Live Share (beta)** (Supporter to host, free to join) — edit one project with other people in real time from **File → Live Share (beta)**. The host shares a session code and admits each guest; everyone sees each other's cursors, can follow someone's view, and gets map edits as they happen and saved data, scripts, plugins, graphics and audio as soon as they are saved. Project mods are installed only after you agree to each one. The host can kick or ban participants. Everyone needs the same project open, for example a clone of the same Git repository, and the same Maker Studio version.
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

---

# Registro de cambios

Cambios de cara al usuario en la app de Maker Studio y su plugin del lado del
juego. Versiones anteriores: consulta los [Releases de GitHub](https://github.com/Toskan4134/maker-studio/releases).

Guías de usuario y referencia de la API de mods: https://makerstudio.toskan.es/

## v1.11.0

Maker Studio 1.11.0 añade sellos reutilizables de varias capas, imágenes de referencia y mapas vecinos en el lienzo, editores para toda la base de datos de RPG Maker XP con prueba de batalla, las herramientas Línea y Elipse, copiar y pegar por capas y un diálogo de Git rediseñado que resuelve conflictos de fusión. También añade integraciones para Pokémon Essentials v22 y La Base de Sky 1.3.

### Novedades
- 🏠 **Sellos** — guarda un árbol, una casa o una valla como un sello reutilizable con tiles en varias capas y su propia sombra, tomado de la paleta o del mapa. Elígelo en la nueva pestaña **Sellos** de la **Paleta de tiles** y úsalo con el **Pincel**, **Relleno**, **Rectángulo**, **Elipse** o **Línea**: cada pieza va a su propia capa, cada copia proyecta su propia sombra y cada acción es un único paso de deshacer. Las **Propiedades de tile** (girar con Q/W, voltear, tono, saturación, iluminación, opacidad) se aplican al sello que estás pintando sin cambiar el guardado. Los sellos son globales, así que todos tus proyectos pueden usarlos.
- 🖼️ **Imágenes de referencia** — trae un boceto PNG, JPEG o WebP a un mapa con **+** en **Capas de referencia**. Muévelo, redimensiónalo, gíralo, voltéalo y ajusta su opacidad en el lienzo. Las referencias se guardan por mapa, se actualizan cuando cambia la imagen original y solo aparecen en el editor.
- 🧭 **Mapas vecinos** — **Gestionar mapas vecinos** (clic derecho en un mapa del árbol o en el lienzo) conecta mapas por lado y desplazamiento con una vista previa en vivo del borde compartido. **Vista → Mostrar mapas vecinos** dibuja atenuados los bordes de los vecinos alrededor del mapa activo; haz doble clic en uno para abrirlo.
- 📚 **Toda la base de datos de RPG Maker XP** — Actores, Clases, Habilidades, Objetos, Armas, Armaduras, Enemigos, Tropas, Estados y Sistema tienen ahora editor: gráficas de parámetros y **Curva de experiencia** para los actores, un editor de **Formación** para las tropas y **Prueba de batalla** como en RPG Maker XP. Eliminar un registro cierra el hueco de IDs y actualiza las referencias en todo el proyecto. Las pestañas de la **Base de datos** se pueden reordenar y ocultar.
- 📏 **Herramientas Línea y Elipse** — **Línea** (L) dibuja una línea recta de un tile de grosor, diagonales incluidas, y **Elipse** (O) rellena la caja arrastrada. **Rectángulo** y **Elipse** tienen la opción **Relleno**, y Shift las mantiene cuadradas o redondas. Las formas pueden empezar o terminar fuera del mapa, y Esc cancela un arrastre.
- 📋 **Copiar y pegar por capas** — una copia de varias capas pega cada una en su propia capa y crea las que falten en el mismo paso de deshacer. **Ctrl+Shift+V** pega en las capas seleccionadas, **Ctrl+Shift+C** / **Ctrl+Shift+X** copian o cortan todas las capas visibles, y las casillas vacías copiadas solo borran con **Edición → Portapapeles avanzado → Las casillas vacías borran al pegar**.
- 🔀 **Diálogo de Git rediseñado** — barra de herramientas compacta, recuento de líneas en los archivos de texto, vistas previas de antes y después de mapas e imágenes con desplazamiento y zoom, acciones de copiar en los commits y comprobaciones de estado más rápidas. Cuando **Traer** encuentra un conflicto, la fusión queda abierta: compara cada archivo, elige **Conservar el mío** o **Usar el entrante** y luego **Completar fusión** o **Cancelar fusión**.
- 🎮 **Pokémon Essentials v22 y La Base de Sky 1.3** — nuevas integraciones. Cambia una integración instalada a otra versión desde **Ayuda → Comprobar integración del juego…**.
- 🧩 **Autotiles y efectos nativos** — desactiva **Herramientas → Autotiles y efectos de Maker Studio** para trabajar solo con lo que admite RPG Maker XP: los autotiles propios del tileset, la niebla, el panorama y el fondo de batalla, y sus comandos de evento nativos. Los autotiles también se pueden agrupar en una sola lista, y **Patrones de autotile** es ahora un panel acoplable.
- 🧱 **Mejoras en los tilesets** — gráficos de tileset de cualquier ancho, animaciones de autotile completas, eliminar varios tilesets a la vez, **Cambiar ID** actualizando todos los mapas que usan el tileset, y tiles de sustitución cuando falta el tileset de un mapa. La selección del **Editor de tilesets** funciona como la del mapa, con deshacer.
- 🚶 **Editor de Dibujar ruta renovado** — herramientas **Caminar**, **Saltar** y **Fijar inicio**, reordenar pasos arrastrándolos, un paso de deshacer por trazo y una posición inicial deducida de los comandos anteriores.
- 🎨 **Preajustes de tono de color** — **Normal**, **Negro**, **Grises**, **Oscuro**, **Sepia**, **Atardecer** y **Noche** en los comandos de tono; los nuevos cambios de tono de pantalla y de imagen empiezan en 20 frames.
- ⏳ **Esperar a la ruta del jugador** — **Esperar fin del movimiento** puede esperar solo a la ruta que el evento asignó al **Jugador**.
- 🌈 **Saturación absoluta** — la saturación de **Propiedades de tile** va del 0 % (escala de grises) al 100 % (color pleno). Los tiles y preajustes existentes conservan su aspecto.
- 🎛️ **Ejecutable del juego** — elige qué ejecutable lanzan **Ejecutar juego** y **Prueba de batalla** en **Ayuda → Ajustes → Juego**.
- ⌨️ **Ayuda de atajos en cada editor** — un botón de teclado en el editor de eventos, **Scripts**, el simulador y otros editores muestra sus atajos, y se pueden reasignar muchas más acciones.
- 🗺️ **Otras novedades** — botón **Duplicar mapa** en la cabecera del panel **Mapas**, **Descartar cambios** en la pestaña de un mapa, un ajuste para la opacidad de las capas atenuadas, selección con la rueda del ratón en los desplegables cerrados, eventos y autotiles animados en **Vista → Animar el editor de mapas**, una lista de interruptores en **Ayuda → Avisos de la aplicación**, avisos que se quedan mientras pasas el ratón por encima, y **Actualizar** y **Recargar** en el Marketplace.
- 🤖 **Más herramientas MCP** — los asistentes de IA pueden seguir trabajando en un proyecto en segundo plano, editar proyectos cerrados, registros de la base de datos y scripts, validar un proyecto, ejecutar escenarios del simulador y previsualizar y editar mapas vecinos e imágenes de referencia.
- 🧩 **Para quien hace mods**: Mod API **1.0.4** — mapas vecinos y capas de referencia, configuración de sombras (`ctx.shadow.getConfig` / `setConfig`), saturación absoluta, ejecutable por llamada en `ctx.editor.runGame()` y etiquetas para los atajos en la ayuda contextual. Las escrituras de tiles de un mod se deshacen en un solo paso, y los índices de las capas extendidas coinciden en toda la API.

### Correcciones
- 🎮 **Correcciones en el juego** — los entrenadores nadadores vuelven a acercarse al jugador; se respeta la prioridad de los tiles entre capas; el salto de un seguidor ya no cuelga el juego; las huellas de La Base de Sky ya no fallan tras un traslado ni en mapas conectados; los eventos con gráfico de tile y los de bloqueo conservan su colisión cuando otro plugin reemplaza `Game_Map#passable?`; las capas nativas quedan por encima de los tiles teñidos; los tiles volteados en vertical, la profundidad de las sombras y los modos de mezcla de la niebla se ven bien; y los eventos con **Animación al parar** recorren todas las columnas. Actualiza la integración (**Ayuda → Comprobar integración del juego…**) para recibir estas correcciones.
- 🎞️ **Las exportaciones GIF y WebP animan los eventos con Animación al parar.**
- 🐧 **Las vistas previas de color de los tiles funcionan en Linux.**
- ↩️ **Los gráficos de autotiles nativos se pueden deshacer y rehacer** en el **Editor de tilesets**.
- 🧹 **Pulido de la interfaz** — los marcadores de casilla de los eventos se ven sobre sus gráficos, el selector de ubicación se desplaza hasta el mapa seleccionado, los controles de **Propiedades de tile** se desactivan sin un tile seleccionado y los desplegables tienen una altura máxima.

### Cambios
- 🖌️ **Ctrl+clic ya no dibuja una línea con el Pincel** — usa la nueva herramienta **Línea**.
- 🧾 **Propiedades de tile e Información de tile rediseñadas** — más compactas, e **Información de tile** añade una brújula de paso y un resumen de la selección.
- 💧 **La opacidad se muestra de 0 a 100 %** en **Propiedades de tile**, el **Editor de pincel**, las sombras y la niebla, para que los valores escritos coincidan con lo que se muestra.
- 📦 **Nombres de integración más cortos** — las versiones se llaman ahora `PE21`, `LBDS1.2`, etc.; las integraciones instaladas con los nombres antiguos siguen funcionando.
- 📄 **Términos de distribución** — los términos del editor se incluyen como `EDITOR-LICENSE.txt` en cada versión.

## v1.10.0

Maker Studio 1.10.0 añade preajustes de eventos y selección de varios eventos, permite sacar paneles a sus propias ventanas, incluye las selecciones en el historial de deshacer y deja pintar con Shift sin cambiar la forma de los autotiles de alrededor. También corrige varios problemas en el juego con las sombras, los NPC y los tiles de otros tilesets.

### Novedades
- ⭐ **Preajustes de eventos** — guarda cualquier evento como preajuste, con todas sus páginas, condiciones, gráficos y comandos, en la biblioteca del proyecto o en una global compartida por todos tus proyectos. Colócalo en cualquier casilla vacía desde el menú contextual (**Preajustes…**) o el panel **Eventos**; haz clic derecho en un evento y elige **Añadir a presets** para guardarlo de un paso. El editor de eventos también puede cargar un preajuste en el evento que estás editando. Los preajustes de propiedades de tile y de pincel tienen las mismas bibliotecas **Proyecto** / **Global**.
- 👥 **Selecciona varios eventos a la vez** — **Ctrl+clic** en eventos con el **Pincel**, **Ctrl+A** para todos los eventos del mapa, o Ctrl/Shift+clic en las filas del panel **Eventos**. Muévelos, córtalos, cópialos, pégalos, elimínalos o guárdalos como preajustes juntos: un grupo pegado conserva su disposición y cada acción es un único paso de deshacer.
- 🪟 **Saca paneles a sus propias ventanas** — clic derecho en una pestaña y elige **Pop out to window**, o arrastra una pestaña fuera del editor. Útil en un segundo monitor; las ventanas aparte se guardan con tu distribución y se reabren donde las dejaste.
- 🖌️ **Pinta sin cambiar la forma de los autotiles** — mantén **Shift** mientras pintas con el **Pincel** y los autotiles de alrededor conservan su forma (coloca una esquina junto a un camino existente sin que se vuelva a conectar). Dibujar una línea pasa a **Ctrl+clic**; Ctrl+arrastrar sigue bloqueando el pintado a un solo eje.
- ↩️ **Las selecciones se pueden deshacer** — hacer una selección con **Selección** o **Varita**, ampliarla o recortarla, **Seleccionar todo**, **Deseleccionar** y Esc cuentan cada uno como un paso de deshacer. El historial de deshacer guarda ahora 200 pasos en lugar de 100.
- 📌 **Vuelves a donde lo dejaste** — la **Base de datos** se reabre en la última pestaña y entrada que tenías seleccionadas, un tileset que aplicaste o guardaste se reabre en la misma posición de desplazamiento, y las pestañas de mapas vuelven en orden, saltándose los mapas eliminados.
- 🏷️ **Cabeceras de panel con acciones rápidas** — **Mapas**, **Capas**, **Eventos**, **Paleta de tiles** y **Propiedades de tile** comparten una cabecera con botones **Añadir**, **Eliminar** y **Preajustes**, y **F2** renombra el mapa, la capa o el evento seleccionado.
- 🤖 **Más herramientas de mapa por MCP** — los asistentes de IA conectados por MCP pueden redimensionar mapas y crear capas de sombra, niebla y panorama.
- 🧩 **Para quien hace mods**: Mod API **1.0.3** — los paneles siguen funcionando al sacarlos a su propia ventana (`ui.popupDocument()`), los atajos de teclado pueden limitarse a una parte de la interfaz (`registerShortcut` con un `scope`) y desaparece el modo de mezcla multiplicar en las capas gráficas.

### Correcciones
- 🎮 **Correcciones en el juego** — las sombras ya no dibujan las capas inferiores por encima de las superiores; un evento que muestra un tile del tileset más allá de las filas de su entrada en la base de datos ya no cuelga el juego al entrar en el mapa; en Pokémon Essentials 17.1 y BES5, cambiar de mapa ya no devuelve los NPC a su posición inicial ni hace reaparecer los eventos borrados; los tiles de otros tilesets ya no desaparecen ni pierden su colisión tras Continuar o una recarga en vivo; y las huellas de La Base de Sky ya no aparecen en un tile cubierto por otro tile de suelo. Actualiza la integración (**Ayuda → Comprobar integración del juego…**) para recibir estas correcciones.
- 🌫️ **Las imágenes de niebla y panorama se recargan en vivo** — editar una imagen de niebla o panorama en disco actualiza ahora el lienzo del mapa y una prueba de juego en marcha.
- 🧱 **El editor de eventos ya no se cierra con un error** al abrir o editar un evento con un bloque plegado.
- 🗂️ **Cambiar el tileset del mapa activo cambia también la paleta de tiles**, en lugar de dejar en ella el tileset anterior.
- 🧹 **Pulido de la interfaz** — los nombres largos del árbol de mapas se recortan con puntos suspensivos y se desplazan al pasar el ratón, la paleta de tiles ya no está limitada a 300 px de ancho, el tirador para redimensionar los autotiles se arrastra con suavidad, soltar un favorito en la pantalla de bienvenida ya no abre ese proyecto, el **Pincel** ya no muestra una vista previa de línea durante un Ctrl+arrastrar y el diálogo de recuperación tras un cierre inesperado ya no muestra un `\n` literal.

### Cambios
- 🎯 **Alt+clic toma un tile y cambia al Pincel** — **Relleno** y **Rectángulo** siguen activos tras tomar el tile.
- 👁️ **Submenú Vista → Eventos** — **Mostrar eventos** y **Mostrar casilla de los eventos** se agrupan en **Vista → Eventos**; **Crear eventos con doble clic** pasa al menú **Herramientas**.
- 🌗 **Se elimina el modo multiplicar de las capas de niebla y panorama** — ningún motor de juego puede dibujarlo; las capas que lo usaban se muestran ahora en Normal, que es lo que el juego mostraba siempre.
- ⌨️ **Ctrl+R y F12 funcionan en todas partes** — **Reiniciar aplicación** y **Alternar DevTools** funcionan ahora dentro de diálogos, campos de texto y el simulador. Ctrl+R pregunta si guardar, descartar o cancelar cuando hay mapas con cambios sin guardar.
- 🎨 **Controles renovados** — los desplegables combinan con los menús de la app, las pestañas activas llevan una barra de acento, las casillas e interruptores siguen el tema y los botones de añadir llevan un icono verde.

## v1.9.2

Una versión de corrección: Maker Studio ya no muestra falsos bloqueos cuando se pausan los temporizadores del WebView, Pokémon Essentials BES5 ya no entra en recursión al moverse y Git puede actualizar el estado remoto con una búsqueda automática opcional, manteniendo Pull bajo control manual.

### Novedades
- 🔄 **Consultar cambios remotos de Git** — **Fetch (Buscar remotos)** actualiza los contadores de commits pendientes sin modificar los archivos del proyecto. La búsqueda automática, desactivada por defecto, comprueba los remotos cada cinco minutos al activarla; nunca hace merge ni Pull por su cuenta.

### Correcciones
- 🧯 **Sin avisos falsos de “no responde”** — las pausas de los temporizadores del WebView ya no parecen bloqueos. Los cierres inesperados siguen generando un informe para el siguiente inicio.
- 🚶 **BES5 ya no entra en recursión al moverse** — actualiza la integración del juego (**Ayuda → Comprobar integración del juego…**) para recibir la corrección.
- 🔀 **Pull conserva los commits locales si hay conflictos** — necesita un repositorio limpio y cancela automáticamente un merge fallido sin perder los commits locales.

## v1.9.1

Una versión de corrección: los eventos que muestran un tile del tileset bloquean o dejan pasar como ese tile pintado en el mapa, el árbol de mapas conserva su orden en RPG Maker XP, el aviso de "no responde" ya no aparece tras dejar la app en segundo plano y los enlaces de la prueba gratuita y de Supporter abren la nueva tienda.

### Correcciones
- 🧱 **Los tiles como gráfico de evento actúan como tiles pintados** — un evento cuyo gráfico es un único tile del tileset usa ahora la pasabilidad de ese tile, como si estuviera pintado en la casilla del evento: un suelo transitable deja pasar al jugador aunque debajo haya un muro, y un tile que bloquea bloquea un suelo. **Atravesar** la sigue ignorando. El juego y el Simulador de juego coinciden, y sigue funcionando tras un soft reset. Actualiza la integración (**Ayuda → Comprobar integración del juego…**) para recibir la corrección en el juego.
- 🗺️ **El árbol de mapas conserva su orden en RPG Maker XP** — abrir el proyecto en RPG Maker XP después de reordenar o anidar mapas en Maker Studio ya no desordena su árbol de mapas.
- ⏱️ **Se acabaron los avisos falsos de "no responde"** — dejar Maker Studio en segundo plano o suspender el ordenador ya no muestra el aviso "Maker Studio no responde" ni genera un informe de fallo. Un bloqueo real se sigue detectando 30 segundos después de volver, y el aviso tiene ahora los botones **Esperar** y **Cerrar Maker Studio** en lugar de Sí/No.
- 🛒 **Los enlaces de licencia abren la nueva tienda** — los botones de la prueba gratuita y de compra de Supporter abren ahora store.toskan.es (mismos productos y precios).

## v1.9.0

Maker Studio incorpora un servidor MCP, una prueba gratuita de 7 días y la licencia de pago Supporter, paquetes reutilizables de tilesets, archivos de proyecto y recuperación tras fallos.

### Novedades

- ⭐ **Prueba gratuita y licencia Supporter** — inicia la prueba gratuita de 7 días o activa una licencia Supporter de pago. Ambas incluyen un servidor MCP local, un icono de ventana personalizado, la barra de título con el tema, la pantalla de inicio personalizada y accesos directos a proyectos favoritos. Supporter añade su título e insignias, la insignia de actividad y el rol del servidor de Discord, y puede dar acceso anticipado a algunas funciones nuevas.
- 🤖 **MCP sigue tu proyecto activo** — configura Codex o Claude Code una sola vez en el ámbito de usuario, o usa JSON con otro cliente local stdio. El modo activo necesita un proyecto abierto, sigue la ventana de Maker Studio enfocada e incluye cambios de mapa sin guardar. El modo fijo `--project <game-dir>` sigue disponible para fijar un proyecto y editar sus archivos con Maker Studio cerrado.
- 📁 **Archivos de proyecto** — crea o abre archivos `.mkst`; los archivos `.makerstudio` anteriores siguen funcionando.
- 🎨 **Paquetes reutilizables de tilesets** — exporta tilesets seleccionados y sus gráficos vinculados a un ZIP e impórtalos en otro proyecto, con opciones para resolver conflictos y validación del archivo.
- 🧯 **Informes de fallos, registros y recuperación de mapas** — consulta los detalles de errores del editor, guarda un registro de sesión y restaura los mapas con autoguardado tras un cierre inesperado.

### Correcciones
- 🧱 **Mapas y vistas previas de eventos más fiables** — se mejora la estabilidad del renderizado y la vista previa de comandos de evento, y las integraciones esperan a que el juego termine de inicializarse antes de preparar mapas.
- 🔗 **Los enlaces externos se abren en el navegador predeterminado en Windows** — la autorización y otras URL se abren en el navegador que uses habitualmente.
- 📜 **Los scripts largos de Condiciones y efectos se ven completos** — una condición de Script en **Condiciones y efectos** muestra ahora el script entero en una línea de la lista de comandos del evento, aprovechando el ancho disponible en lugar de cortarse a los 30 caracteres.

## v1.8.2

Una versión de corrección: los tiles de otros tilesets y los autotiles con nombre siguen visibles al reabrir un proyecto, los tiles con propiedades incompletas se guardan bien y cambiar de proyecto ya no mezcla los gráficos de los tilesets.

### Correcciones
- 👻 **Los tiles ya no desaparecen al reabrir un proyecto** — los tiles pintados desde otro tileset y los autotiles con nombre (y, antes de la 1.8.1, los tiles pegados) podían volverse invisibles en el editor tras cerrar y reabrir un proyecto. Siempre se guardaban bien y se veían en RPG Maker y en el juego; ahora también se ven en el editor.
- 🎨 **Los tiles con propiedades incompletas se guardan bien** — los tiles con propiedades definidas solo en parte (por ejemplo, por un mod) ya no se guardan totalmente transparentes ni en escala de grises.
- 🔀 **Cambiar de proyecto muestra los gráficos de tileset correctos** — al abrir otro proyecto ya no aparecen los gráficos de tileset del proyecto anterior cuando ambos tienen tilesets con el mismo nombre.

## v1.8.1

Una versión de corrección: los suelos pintados sobre muros vuelven a ser transitables, los tiles pegados conservan su gráfico y desaparece un cuelgue del juego con los autotiles extra.

### Correcciones
- 🚶 **Los suelos sobre muros vuelven a ser transitables** — un tile con prioridad 0 pintado sobre uno bloqueado vuelve a decidir la casilla, como en RPG Maker, así que un suelo puesto sobre un muro se puede pisar. Los tiles por encima (prioridad 1 o superior, ★) siguen dejando que se aplique el bloqueo de debajo. Esto sustituye la regla de la 1.8.0, en la que un bloqueo en cualquier capa mantenía la casilla bloqueada; el overlay de colisión, el Simulador de juego y el juego coinciden.
- 📋 **Los tiles pegados conservan su gráfico** — los tiles pegados en un mapa ya no se vuelven invisibles manteniendo su colisión, y los que ya estaban afectados vuelven a verse al abrir el mapa.
- 💥 **Corregido un cuelgue del juego con autotiles extra** — un mapa con autotiles extra podía colgar el juego al dibujarse (`undefined method '[]' for nil`). Actualiza la integración (**Ayuda → Comprobar integración del juego…**) para recibir la corrección.

## v1.8.0

Los proyectos estrenan control de versiones integrado: haz commit de los cambios, recorre el historial de commits y compara archivos, imágenes y mapas sin salir del editor. Esta versión también mantiene cada tile ligado al tileset del que viene, pregunta antes de descartar cambios en un comando, dibuja la niebla por debajo de los efectos de pantalla en el juego y corrige dos cuelgues del juego.

### Novedades
- 🌿 **Integración con Git** — el nuevo botón **Git** de la barra de menús hace commit de los archivos del proyecto que elijas, descarta los cambios de un archivo sin reiniciar el editor, y hace pull, push o cambia de rama con el Git instalado en tu ordenador. Un proyecto que aún no es un repositorio se puede inicializar desde la misma ventana.
- 🕰️ **Historial de commits con vistas previas completas** — **Historial de commits** dibuja tus ramas como un grafo (hasta los 1.000 commits más recientes) y lista los **Archivos modificados** de cada commit. Compara un archivo con su versión anterior en **Lado a lado** o **Unificado**, con resaltado de sintaxis para Ruby, JSON, Markdown y más; los scripts, los registros de la base de datos y los mapas tienen comparaciones estructuradas (los mapas, también una visual lado a lado), las imágenes se abren en un visor con zoom y el audio se reproduce ahí mismo. Los archivos muy grandes esperan a **Cargar de todos modos** para no ralentizar el editor.
- 📍 **Las rutas de movimiento saben dónde empiezan** — el editor de rutas calcula la casilla de inicio a partir de los comandos anteriores de la misma página (cambios de posición, intercambios, rutas previas) y la marca como estimada cuando una rama o una variable la hacen incierta. **Fijar inicio** sigue teniendo prioridad.
- 🏷️ **Los eventos pegados reciben nombres con sentido** — un nombre predeterminado sigue a la ID nueva (`EV001` pegado como evento 4 pasa a `EV004`), y un nombre personalizado recibe el siguiente número libre (`Guard` → `Guard 1` → `Guard 2`). El primer pegado tras cortar conserva el nombre original.

### Correcciones
- 🧱 **Los tiles conservan las propiedades de su tileset** — los tiles y autotiles pintados, cogidos o pegados desde otro tileset mantienen su propio paso, prioridad y terrain tag en el editor, en el Simulador de juego y en el juego, y Relleno y Varita ya no los confunden con un tile del mismo número de otro tileset.
- 🎭 **Eventos y niebla se dibujan en el orden correcto** — los gráficos de evento solapados se dibujan de atrás hacia delante según su profundidad (incluidos los gráficos altos) en el lienzo, en las imágenes exportadas y en el simulador. En el juego, la niebla queda ahora por debajo del clima, las imágenes y los overlays de pantalla, y sigue el tono y el destello de pantalla.
- 💥 **Corregidos dos cuelgues del juego** — elegir la última opción de un Mostrar opciones anidado colgaba el juego (`undefined method 'indent' for nil`); al guardar el evento se añaden ahora los cierres de rama que el juego necesita. Entrar en un mapa con un evento que usa un tile del tileset como gráfico ya no falla con "Operation not supported for mega surfaces". Actualiza la integración (**Ayuda → Comprobar integración del juego…**) para recibir las correcciones del juego.
- ↩️ **Deshacer tras guardar se mantiene** — deshacer la creación, el borrado o la edición de un evento después de guardar se escribe en el siguiente guardado, así los eventos borrados ya no vuelven y los deshechos ya no se quedan.
- 🎬 **Valores por defecto correctos en los comandos** — un **Desplazar mapa** nuevo empieza en Abajo, distancia 0, velocidad 4, y **Cambiar gráfico** en una ruta de movimiento guarda el frame resaltado sin otro clic (los comandos antiguos con Mantener se abren como Abajo).
- ⌨️ **Los atajos se quedan dentro de los diálogos** — mientras hay un diálogo abierto, el editor de detrás ya no reacciona a sus atajos; los controles propios del diálogo siguen funcionando.
- 📜 **Scripts.rxdata se abre aunque tus scripts estén extraídos** — seleccionarlo en la ventana de Scripts muestra ahora su cargador en vez de no hacer nada.
- 🔄 **Las actualizaciones aparecen al arrancar** — la app busca una versión nueva al iniciarse y la muestra antes de preguntar por la integración del proyecto.

### Cambios
- 🛡️ **Pregunta antes de descartar cambios en un comando** — cerrar un formulario de comando modificado con Escape, un clic fuera, el botón de cierre o Cancelar pregunta si quieres **Aplicar y cerrar**, **Descartar** o seguir editando. Los formularios sin cambios se cierran directamente.
- 🚧 **La colisión combina todas las capas** — una dirección bloqueada en cualquier capa nativa o extra sigue bloqueada aunque encima haya un tile con prioridad 0. El overlay de colisión, el Simulador de juego y el juego aplican la misma regla.

## v1.7.1

Esta actualización respeta el orden de los clics al añadir acciones a Move Route y facilita la gestión de los avisos de tilesets grandes.

### Cambios
- ⚠️ **Gestiona los avisos de tilesets grandes** — abre el tileset desde el aviso, silencia los siguientes y vuelve a activarlos desde **Ayuda → Volver a mostrar los avisos de la aplicación → Reactivar avisos de tilesets grandes**.

### Correcciones
- 🔀 **Respeta el orden de los clics al añadir acciones a Move Route** — tras insertar una acción, la selección avanza al hueco siguiente para que la próxima quede después.

## v1.7.0

La edición de mapas recibe una puesta al día importante: organiza árboles enteros de mapas, edita varias capas a la vez, incorpora nuevas herramientas de selección y exporta imágenes con fecha y hora. También mejora la recuperación del renderizado, la carga de mapas guardados y las actualizaciones de la app.

### Novedades
- 🗺️ **Gestiona árboles de mapas en bloque** — selecciona, mueve y borra varios mapas a la vez; reordena las pestañas y conserva su disposición entre sesiones.
- 🪄 **Pinta y selecciona más rápido** — usa la Varita y el Borrador mágico, edita varias capas a la vez y copia o pega una capa seleccionada.
- 🖼️ **Exporta mapas con más control** — elige si aparecen los eventos invisibles y obtén PNG con fecha y hora.
- ⚙️ **Cambia más ajustes del mapa desde eventos** — edita todas las propiedades de capa y crea capas durante el juego.

### Correcciones
- 🎨 **Recupera el lienzo tras interrupciones del renderizado** y vuelve a cargar correctamente los mapas guardados al continuar un proyecto.
- 🔄 **Mejora las actualizaciones** en Windows y Linux, y corrige las opciones de transparencia de eventos.
- 👆 **Selecciona todo el texto con cuatro clics** en el editor.

## v1.6.1

Una versión del editor de eventos: el editor de Move Route se reconstruye alrededor de un panel de secuencia y acciones agrupadas, los objetivos de evento se eligen de una lista de eventos de verdad, y los selectores recuerdan dónde estabas.

### Novedades
- 🧭 **Un nuevo editor de Move Route** — la ruta vive en un panel **Secuencia** a la izquierda con el recuento de pasos en vivo, y las acciones quedan a la derecha agrupadas en **Movimiento**, **Orientación**, **Tiempos de ruta**, **Comportamiento**, **Apariencia y fotogramas** y **Otras acciones**. Arrastra el divisor (o enfócalo y pulsa **← / →**) para redimensionar la lista de secuencia; en ventanas pequeñas los grupos se pliegan a una columna. Las acciones de movimiento tienen su propio portapapeles — **Ctrl+C / Ctrl+X / Ctrl+V** nunca pisan los comandos de evento copiados — y los pasos nuevos o pegados caen encima de la selección, siempre dentro de la ruta.
- 🎯 **Los objetivos de evento salen de un selector de eventos** — **Set Move Route** y **Control Variables → Character** abren el diálogo selector de eventos en vez de un campo de id: **Player**, **This Event** y todos los eventos del mapa actual, con id rellenado y nombre (`003: Guard`).
- ⌨️ **Los selectores recuerdan y navegan** — los selectores de switch y variable preseleccionan la entrada que usaste o renombraste por última vez en el proyecto, **↑ / ↓** recorre la lista filtrada, y en el selector de gráficos **↑ / ↓** selecciona y previsualiza el gráfico anterior o siguiente tras hacer clic en la lista de carpetas o favoritos. Los selectores con búsqueda se abren con el foco donde esperas, y **Play SE** arranca directamente desde el selector de audio.
- 🔲 **Seleccionar el comando de apertura de un bloque resalta el bloque entero**, filas anidadas incluidas, así lo que ves seleccionado es exactamente lo que borrar, copiar, arrastrar y reordenar van a tocar.

### Correcciones
- 🔀 **Corregida la inserción de un Show Choices antes de otro** — el comando nuevo recibe ahora su propio bloque When / End, el bloque existente y lo que hubiera entre medias quedan intactos, y cancelar borra solo el bloque provisional.
- 🔢 **Corregido que Control Variables → Character arrastrara el valor de la fuente anterior como id de evento** — al cambiar a Character se restauran ahora **Player** y **Map X**.
- 📝 **Corregidas las vistas previas de comandos multilínea al editar** — las filas de continuación se mantienen intactas, la vista previa conserva el prefijo y la sangría de cada línea, y las etiquetas largas se desplazan al pasar el ratón sin volver a renderizar la lista con cada tecla.
- ⌨️ **Corregidos los atajos de la lista de comandos y de la ruta de movimiento que dejaban de responder** tras usar la barra de herramientas o hacer clic en un hueco vacío — siguen activos por todo el editor, cediendo igualmente ante campos de texto y diálogos.

## v1.6.0

Cada comando de evento se describe ahora en la lista, con su propio color — incluidos los comandos de batalla. La ventana de Scripts edita cualquier fuente de scripts que tenga el proyecto, los registros enteros se copian y pegan por todo el editor, y los preajustes aprenden multiselección y una importación que pregunta antes de sobrescribir.

### Novedades
- 🎨 **Un color por comando** — cada comando de evento pinta ahora su fila con su propio color, y las filas de continuación (líneas de texto, else de ramas, pasos de ruta) siguen al comando al que pertenecen. Ajustes → Apariencia estrena un grupo **Comandos individuales** con una fila por comando, y un botón **Paleta RPG Maker XP** que rellena el conjunto entero de golpe, claro y oscuro.
- ⚔️ **Los comandos de batalla se suman al editor** — **If Win / If Escape / If Lose / Battle End / Shop Goods** eran desconocidos para el editor: formularios en JSON crudo, sin color y sin estructura de bloque. Ahora son comandos de verdad, **Battle Processing** construye y sincroniza su esqueleto de ramas igual que Show Choices, las tiendas guardadas con el formato antiguo se adoptan al abrir, y el Simulador de juego se salta el bloque de batalla entero en vez de ejecutar seguidos los cuerpos de victoria, huida y derrota.
- 📝 **Cada fila de comando se describe a sí misma** — el texto tras el nombre de un comando está escrito ya para todos los códigos, no solo para unos pocos: opciones por nombre ("Scroll Map: Down, 3 tiles, speed 4"), objetos, héroes y habilidades por nombre, y las filas de imagen posteriores dicen su archivo.
- 📜 **La ventana de Scripts edita cualquier fuente de scripts** — la lista estaba atada a Scripts.rxdata; ahora edita la fuente que tenga el proyecto: Scripts.rxdata, Data/Scripts si el proyecto extrajo sus scripts, y cada carpeta de Plugins/. Las carpetas se muestran como árbol real, y los archivos se gestionan ahí mismo: nuevo archivo o carpeta, renombrar, borrar (con multiselección), arrastrar a una carpeta para mover. La barra lateral se redimensiona, pliegues y ancho se recuerdan, y la ventana vuelve donde la dejaste. Los fragmentos se insertan ahora en el cursor.
- 🗂️ **Copiar, cortar, pegar y duplicar registros enteros** — toda lista que guarda un registro comparte ahora un portapapeles: una página de evento, un tileset, una animación, un evento común, el nombre de un switch o variable, una capa entera del mapa — copia de un sitio, pega en otro, o en otra ventana de Maker Studio con el portapapeles entre proyectos activado. **Ctrl+J** duplica lo que esté seleccionado, y cada lista mantiene su propia historia de Ctrl+Z.
- 🧩 **Los preajustes maduran** — selecciona varios preajustes o carpetas con Ctrl/Shift y muévelos, expórtalos o bórralos de una acción; el panel de detalle edita el código de un fragmento en el sitio; un fragmento nuevo puede salir de la selección del editor; y la importación pregunta antes de sobrescribir — una lista de conflictos muestra lo tuyo contra lo importado, con las diferencias, y tú marcas qué reemplazar.
- 👆 **Doble clic en la fila vacía del final de la lista de comandos** para añadir un comando — igual que el doble clic en el hueco de abajo.
- 🧩 **Para quien hace mods**: Mod API **1.0.2** — los colores de los comandos de evento son públicos: el tema de un mod puede recolorear un solo comando sin abandonar su categoría, y `commandSchemas()` informa de la categoría de color de cada comando y del código que lo pinta.

### Correcciones
- 🌉 **Las sombras ya no se dibujan sobre un puente activo** — al cruzar un puente el motor fuerza sus tiles a z=0, lo que hundía los tiles de origen de la sombra por debajo de la propia sombra.
- 💥 **La vista previa del Destello de pantalla muestra el color configurado** — el recuadro salía blanco eligieras lo que eligieras; ahora mezcla el color según la fuerza.
- ⏱️ **Corregido que Control Timer durara un segundo por minuto** — el editor guardaba fotogramas donde RPG Maker XP guarda segundos, así que un temporizador de un minuto duraba un segundo en el juego.
- 🔢 **Corregidas las filas de Change HP / SP / EXP / Level**, que leían todas las opciones posteriores al héroe desplazadas en uno — un parámetro que faltaba recorría el resto.
- 🔥 **Corregido un cuelgue del juego (NoMethodError) en proyectos de La Base de Sky y Pokémon Essentials** cuando un seguidor pisaba un tile que ninguna capa decidía — el plugin pedía al motor una API que RPG Maker XP no tiene.
- 💧 **Corregido el cuentagotas / ALT+clic sin desplazamiento de la paleta** después de un clic en la propia paleta.
- 🧱 **Corregido que pintar un autotile nativo sobre uno extra resucitara el nombre antiguo** — la celda conservaba el nombre del autotile desplazado y dibujaba el gráfico viejo con el patrón nuevo.
- 🖼️ **Corregidas las vistas previas de autotiles en el editor de tilesets**, que mostraban el último fotograma de animación en vez del primero.
- 🗑️ **Corregido que los mapas borrados dejaran sus cachés de render**, así el siguiente mapa que tomaba el ID libre se renderizaba con el tileset del mapa borrado hasta re-elegirlo. **Escape en la capa de eventos** suelta ahora también la selección de tiles.
- 💾 **Corregido el guardado de un tileset tras pintar más allá del final de una tabla corta de terrain tags / prioridades / pasajes** — el guardado fallaba con error.
- 🗺️ **Corregido el selector de mapa de Transfer Player atascándose en tiles de relleno.**
- ↩️ **El deshacer se pone serio** — cancelar un evento recién creado lo borra de nuevo en vez de dejar uno vacío en el mapa; crear uno es un solo Ctrl+Z; duplicar o pegar una capa es un deshacer, no dos; y reordenar capas, que nunca se pudo deshacer, ahora sí.

### Cambios
- ✂️ **Las filas de Show / Move Picture se recortan a nombre + opacidad** — origen, xy, zoom y mezcla casi siempre son los de por defecto y enterraban los dos datos que merece la pena ver; Move Picture añade la duración de la transición.

## v1.5.0

Las rutas de movimiento ahora se dibujan sobre el mapa, en vez de montarse a base de pulsar **Move Up** doce veces. El editor instala el plugin del juego él solo, los mapas enteros viajan de un proyecto a otro con Ctrl+C / Ctrl+V, cualquier mapa puede cambiar de ID sin romper los transfers que apuntan a él, y el cuadro de Show Text por fin te dice qué hacen todos esos códigos `\c[…]`.

### Novedades
- 🚶 **Dibujar ruta… — el editor visual de rutas de movimiento** — un botón **Dibujar ruta…** junto a Test Move Route abre el mapa y te deja trazar la ruta encima en vez de apilar Move Up doce veces. Extiende el camino con las flechas, gira en el sitio con Ctrl+flechas, deshaz con Retroceso, borra varios pasos de golpe, y **Aplicar como ruta de movimiento** la escribe de vuelta. Si el comando ya tenía ruta, se abre mostrándola, así que la extiendes o la recortas en vez de empezar de cero — y una ruta que va detrás de un **Wait for Move's Completion** empieza donde acabó la anterior. Todas las teclas del editor son reasignables.
- 🧩 **El editor instala el plugin del juego por ti** — cuando un proyecto no tiene integración, el diálogo ofrece un desplegable **Integración** con todos los motores soportados: elige el tuyo, pulsa **Instalar**, y descarga el zip correcto y monta `Plugins/MakerStudio/` él solo. Las dos integraciones que se pegan a mano (Essentials v17.1 y BES v5) convierten el botón en **Descargar** y luego **Abrir carpeta**, porque son un único script que pegas tú en el Editor de scripts.
- 🔤 **Códigos de texto, dentro del cuadro de Show Text** — un botón **Códigos de texto** abre una referencia de todos los códigos de mensaje que entiende tu juego, agrupados en Sustitución, Estilo y Flujo; haz clic en uno y aparece donde tenías el cursor. Al escribir `\` esa misma lista se filtra en un autocompletado que eliges con las flechas. Los proyectos de La Base de Sky reciben además los códigos extra de esa base, incluidos los de **NameBox**, que se copian al portapapeles para un comando Script.
- 📋 **Copia un mapa entero a otro proyecto** — **Ctrl+C** en la lista de mapas copia el mapa con todas sus capas, eventos y versiones, y **Ctrl+V** lo pega en el árbol, igual que en RPG Maker XP. Activa **Portapapeles entre proyectos** en el menú Edit para que funcione entre dos ventanas de Maker Studio. **Supr** también borra el mapa seleccionado desde el teclado.
- 🗂️ **Pestañas de mapa reordenables, y una sesión que vuelve entera** — arrastra las pestañas al orden que quieras, y al reabrir el proyecto vuelve el conjunto completo de pestañas en ese orden, con el mapa que estabas editando como activo, en vez del primero de la lista.
- 🔢 **Cambiar el ID de un mapa** — **Cambiar ID…** en el árbol de mapas mueve un mapa a cualquier número libre y reescribe **todos los comandos Transfer Player del proyecto** que apuntaban a él, sigue la posición inicial del jugador y renombra sus sombras generadas; el aviso te dice cuántos comandos se han actualizado. Los mapas nuevos además reaprovechan los IDs libres que dejaron los borrados en vez de coger siempre el siguiente número.
- ⚔️ **El battleback es del mapa, no del tileset** — un mapa en el que nunca hayas puesto uno sigue mostrando el del tileset, así que un proyecto recién abierto se ve como en RPG Maker XP; en cuanto eliges uno, ese mapa se queda con el suyo y los demás mapas del mismo tileset no se tocan. Cada versión de mapa tiene la suya.
- 🏷️ **Nombres del juego en Ajustes** — cambia el nombre de la carpeta donde el juego guarda las partidas (el título de `Game.ini`) y el título de la ventana del juego (`mkxp.json`) sin salir del editor ni tocar nada más de esos archivos.
- 🖼️ **Tileset actual en el selector de gráficos** — la lista de gráficos de un evento empieza por una fila **Tileset actual**, así coges tiles del propio tileset del mapa sin tener que buscarlo.
- 👀 **Las filas de comando cuentan más sin abrirlas** — los resúmenes llevan valores de verdad en vez de ids sueltos, las filas de Transfer Player dicen a dónde van (`007: Ciudad Plateada (12,8)`), las filas largas se desplazan al pasar el ratón en vez de quedarse cortadas, y las líneas de Text, Comment y Script se muestran sin las comillas que las envolvían.
- 🎚️ **Todos los sliders aceptan un valor escrito** — haz doble clic en el número de un slider y escribe el valor exacto que quieres, en cualquier parte del editor.
- 🔄 **Las dos comprobaciones de actualización muestran dos versiones** — la que tienes y la más nueva disponible, tanto para el editor como para el plugin del juego.
- 🖌️ **Los trazos de pincel pueden empezar fuera del mapa** — empieza un trazo por encima o a la izquierda del borde y se pinta la parte que cae dentro, en vez de no pasar nada.
- 🧩 **Para quien hace mods**: Mod API **1.0.1** — los mods pueden reestilizar cualquier parte de la interfaz del editor (`ui.decorate`), añadir contenido propio en zonas con nombre, enseñar al **Simulador de juego** a ejecutar comandos y condiciones Script, preguntar si el proyecto es de LBDS, y saber dónde se colocó su comando de evento. Los mods que necesitan un editor más nuevo que el tuyo se frenan con una etiqueta **Necesita un editor más nuevo** en vez de fallar a medias.

### Correcciones
- 🧱 **Corregido que un autotile cogido con el cuentagotas se convirtiera en otro tile** en un mapa con otro tileset — ahora la elección viaja por nombre, no por posición.
- 🖌️ **Corregidos los autotiles extra que no se unían durante el trazo** — un trazo dibujado con uno de los autotiles del propio juego ahora se conecta mientras dibujas, en vez de quedarse con la primera forma.
- 👻 **Corregida la vista previa de pintado de un autotile cogido con el cuentagotas**, que mostraba la pieza equivocada.
- 🎨 **Corregida la paleta mostrando el tileset de otro mapa** cuando varios mapas volvían a la vez al reabrir un proyecto.
- 🏃 **Corregido que la frecuencia de los eventos tuviera cinco niveles en vez de seis** — el desplegable de la página, Change Freq y el simulador se quedaban en *Higher* y bajaban en silencio los eventos puestos en *Highest*.

### Cambios
- ⬆️ **Insert y Pegar ahora caen encima de la fila seleccionada**, como hermanos, en vez de dentro del bloque que estuviera seleccionado. Para meter un comando dentro de un bloque, insértalo sobre una fila que ya esté dentro.
- ▶️ **Run ya no guarda tus mapas por ti** — si hay algo sin guardar pregunta antes, y si no hay nada pendiente lanza directamente.
- 🧩 **Comprobar integración del juego tiene su propio icono** en el menú Help.

## v1.4.0

Las páginas de evento dejan de ser una camisa de fuerza: las condiciones pueden ser un árbol de Y y O, un switch puede exigirse en OFF, y un evento puede bloquear el tile en el que está. Un gráfico puede ser un trozo de una imagen — elige tiles directamente de un tileset y dáselos a un evento. El editor de tilesets te deja escribir tus propios terrain tags, y los battlebacks por fin funcionan en Pokémon Essentials, bases incluidas.

### Novedades
- 🌳 **Condiciones avanzadas en las páginas de evento** — un *árbol* de condiciones en vez de las cuatro de siempre: tantos switches, variables y self switches como quieras, mezclando **Y / O**, anidados en grupos y cada uno negable. "Jefe derrotado **o** switch de trucos activo", "hablado con cualquiera de cinco NPC", "rival derrotado **y** no (medalla 3 **o** modo debug)". Necesita el plugin de MakerStudio en el juego; el simulador integrado siempre lo respeta.
- 🔀 **Las condiciones de switch pueden pedir OFF** — Switch 1, Switch 2 y Self Switch tienen ahora un desplegable ON / OFF, así que una página puede activarse justo cuando un switch se apaga.
- 🧱 **Bloquear** — una nueva opción de página que hace el evento infranqueable permita lo que permita el tile de debajo. Pensada para eventos dibujados con un tile de suelo transitable, que antes se atravesaban sin más.
- 🔻 **Siempre debajo** — el reflejo de Siempre encima: el evento se dibuja por debajo de todos los personajes, para calcomanías de suelo, alfombras, charcos y sombras hechas con eventos.
- 🖼️ **Usa parte de una imagen como gráfico** — elige un rectángulo, o haz clic y arrastra sobre **los tiles de un tileset**, y ese trozo pasa a ser el gráfico del evento (también sirve para imágenes y rutas de movimiento). Todo lo demás trata el trozo como si fuera la imagen entera, así que la rejilla de la hoja y los fotogramas de animación siguen funcionando.
- 🏷️ **Terrain tags y prioridades propios en el editor de tilesets** — ponle nombre a tus terrain tags en vez de apañarte con 0–7, y extrae los que tu juego ya define desde sus propios datos.
- 🖌️ **Sellos de varios tiles** — rellena un área con un patrón repetido, arrastra para sellar en continuo y convierte cualquier selección del mapa en un pincel.
- 🗺️ **Nuevo mapa, donde querías** — el diálogo de nuevo mapa te deja elegir el mapa padre, y el árbol de mapas tiene **Nuevo mapa aquí**.
- ↩️ **Añadir y borrar capas extendidas se puede deshacer.**
- 👁️ **La vista de celdas de evento se queda como la dejaste** entre sesiones, y un doble clic confirma tu elección en el selector de gráficos.
- 🐧 **Linux también tiene el aviso de juego en ejecución** — lanzar una segunda copia del juego pregunta antes, como en Windows.
- 🧩 **Para quien hace mods**: los paneles flotantes pueden fijar su propio tamaño, los mods pueden leer los eventos y reaccionar a ellos, los avisos pueden llevar hasta dos botones de acción, y un mod puede abrir el diálogo de atajos de teclado desplazado hasta una acción concreta.

### Correcciones
- ⚔️ **Corregido que el battleback se ignorara en Pokémon Essentials y La Base de Sky** — esos juegos leen el fondo de batalla desde los metadatos del mapa y nunca miraban el campo que escribía el editor. Ahora se aplica en todas las bases soportadas (Essentials 17.1, 19.1, 20.1, 21.1, LBDS y BES), y cada una guarda esos metadatos en un sitio distinto.
- 🪨 **Corregido que las bases no siguieran al battleback** — elegir `cave1` cambiaba el fondo pero dejaba a los combatientes sobre hierba, porque Essentials nombra las bases según el entorno. Ahora manda tu battleback, y el entorno solo lo afina (`cave1_water_base0` sobre agua, `cave1_ice_base0` sobre hielo).
- 💥 **Corregido que el plugin no cargara en Essentials 17.1 y BES** — una línea usaba sintaxis de Ruby que esos motores son demasiado antiguos para interpretar, y eso tumbaba el plugin entero al arrancar.
- 💾 **Corregido un cierre inesperado al cargar partida en Essentials 17.1 y BES** — la versión de un solo archivo del plugin se había quedado atrás y aún llamaba a un método que esos motores no tienen.
- 🔄 **Corregido que reordenar las capas extendidas no se viera en el juego en marcha.**
- 🧭 **Corregido que el selector de ubicación se abriera en blanco**, y su desplazamiento ahora es suave y con rejilla de tiles.
- 🖼️ **Corregido que los panoramas y battlebacks no se recargaran en caliente** en el juego que ya tuvieras abierto.
- 👀 **Los indicadores de evento se ven más claros** en el mapa.
- 🌍 **Corregidos textos sin traducir** en la exportación, las versiones de mapa, el menú contextual de tiles y las etiquetas ON/OFF.

### Cambios
- 📄 **El archivo de ajustes del editor por proyecto pasa a llamarse `ms-editor-config.json`.** Los proyectos existentes no se ven afectados — se vuelve a crear en el siguiente guardado.
- 📐 **El panel izquierdo del editor de eventos se puede redimensionar**, y la ventana se abre con un tamaño más sensato.
- 🔍 **La sección de información del tile se ha movido al final de la barra lateral del editor de tilesets.**

## v1.3.0

Ahora la interfaz es tuya: elige un tema, recolorea lo que quieras y conserva tu sitio entre sesiones. Los gráficos que repintes en otro programa se recargan en el editor **y** en el juego que ya tengas abierto. El editor de tilesets se ha mudado a la base de datos y va mucho más rápido con hojas grandes.

### Novedades
- 🎨 **Deja el editor como te guste** — la nueva pestaña **Appearance** en **Help → Settings…** te deja elegir tema, cambiar entre claro y oscuro, y recolorear todo lo que dibuja el editor: fondos, texto, acentos, la lista de comandos de evento, los colores de sintaxis de Ruby. Cada color se guarda **por tema y por modo claro/oscuro**, así tu paleta oscura y la clara no se pisan, y los cambios sobre el tema de un mod se conservan para la próxima vez que lo actives. Los colores se aplican según los eliges y se guardan al pulsar Save.
- 🖌️ **Temas desde mods** — un mod puede traer un tema completo, incluido un fondo pintado detrás del mapa. Un tema puede ofrecer versión clara y oscura y seguir el conmutador de modo oscuro, o fijar el editor al modo para el que fue diseñado. Elígelo en **View → Theme** o en la nueva pestaña Appearance.
- ♻️ **Los gráficos se recargan en el juego en marcha** — repinta un tileset, un autotile o una hoja de personaje en otro programa y se actualiza en el editor y en la partida de prueba que ya tengas abierta, sin reiniciar ninguno de los dos. También se vigilan las hojas guardadas en subcarpetas. Puedes desactivarlo por proyecto, o para una sesión desde el menú de depuración del juego.
- 🧱 **El editor de tilesets vive en la base de datos** — ahora es la pestaña **Tilesets**: la lista, el nombre, el gráfico y la rejilla de propiedades en una sola pantalla. Cada nivel de prioridad tiene **su propio color**, así una hoja que mezcla varios se lee de un vistazo, y **Aplicar** guarda sin cerrar mientras que **Guardar** guarda y cierra. Si haces clic derecho en un tile de la paleta y eliges **Edit Properties…**, se abre desplazado justo hasta ese tile.
- 🎵 **Explorador de audio** — un selector de audio de solo escucha en **Tools** y en la barra de herramientas, con un deslizador de tono que remuestrea igual que el juego.
- ⚙️ **Ajustes del editor** — una nueva ventana **Help → Settings…**: elige el tamaño con el que se abre el editor (por defecto, recordar el último, maximizada, pantalla completa o un tamaño exacto) y en qué pantalla se abre, elegida por nombre para que sobreviva a desconectar un monitor. En Windows también puedes elegir **en qué pantalla se abre el juego**; por defecto sigue a la pantalla en la que estés trabajando.
- 🪟 **Los diálogos se pueden redimensionar** — arrastra cualquier borde o esquina de un diálogo para cambiar su tamaño, y cuando hay diálogos apilados, Escape cierra solo el de arriba.
- 🚶 **Autonomous Movement → Custom** ahora edita la ruta propia de la página del evento en vez de una en blanco, y **Wait for Move's Completion** puede esperar a un personaje concreto en vez de a todos los del mapa.
- 👁️ **Alt+clic en el ojo de una capa** para ver solo esa capa; otro Alt+clic devuelve exactamente lo que estaba visible antes.
- 🗂️ **El editor recuerda dónde estabas** — al reabrir un proyecto se recupera el último mapa que editabas y las carpetas del árbol que tenías plegadas.
- 📂 **File → Abrir carpeta del juego** y **Abrir carpeta de partidas guardadas** abren esas carpetas en tu gestor de archivos.
- 🖊️ **Resaltado de sintaxis en las cajas de script de los eventos**, y una biblioteca de **fragmentos** para el código que reescribes siempre.
- 🌍 **Set Move Route está totalmente traducido** — las opciones de ruta, las 45 acciones de movimiento y la sección Frame.
- ⌨️ **Atajos numéricos en el editor de tilesets** — en modo Prioridad y Terrain Tag, del 1 al 9 y el 0 eligen el valor a pintar. Reasignables.
- 🔍 **Un Marketplace pensado para muchos mods** — etiquetas en un desplegable con búsqueda, filtros Todos/Instalados/Actualizaciones, contador de resultados y vista de tarjetas o de lista.
- 🎯 **Sellos de varios tiles** — Ctrl+clic añade un tile al sello y Mayús+clic lo quita, tanto en la paleta como en el mapa.
- 🎮 **El Max FPS del simulador** es configurable, así que puede coincidir con la tasa de fotogramas de tu juego.
- 🔁 **Cerrar y volver a abrir** — cuando el juego ya está en marcha, Run puede cerrarlo y arrancar uno nuevo.

### Correcciones
- 🍎 **Corregido que el botón Saves no hiciera nada en macOS** — apuntaba a una carpeta en la que el juego nunca escribe, y fallaba en silencio. Ahora abre la carpeta de guardados dentro del prefijo de Wine en el que realmente se ejecutó el juego.
- 🎨 **Corregido que partes de la interfaz ignoraran el tema** — unos 130 sitios estaban clavados a un color fijo y nunca seguían el tema que hubieras elegido.
- ⌨️ **Corregidos los campos numéricos que no se podían borrar** — seleccionar el número y pulsar Retroceso lo devolvía al mínimo al instante. Ahora puedes dejar el campo vacío; se rellena con el mínimo al salir de él.
- 🧊 **Corregido que el editor se congelara al abrir un tileset muy grande** — una hoja de 500 filas ya no se dibuja entera de golpe.
- ⏱️ **Corregido que el simulador ejecutara cada Wait 1,65× más rápido**, y que una ruta de movimiento reemitida mientras seguía en marcha se saltara sus Wait.
- 🧍 **Corregido el parpadeo de los eventos altos** sobre tiles con prioridad 1.
- ↩️ **Corregido que deshacer una redimensión de mapa dejara los eventos movidos** en el archivo guardado.
- ⌨️ **Corregido que los atajos de teclado se dispararan mientras escribías** en el editor de eventos.
- 🖍️ **Corregida la selección de texto ilegible** en el tema oscuro del editor de scripts.

### Cambios
- 🖱️ **Los eventos se crean con doble clic** por defecto, como en RPG Maker — un solo clic selecciona el tile. Puedes volver atrás en **View → Crear eventos con doble clic**.
- 🎚️ **Las barras de desplazamiento son más gruesas y fáciles de agarrar**, y las casillas, radios y deslizadores siguen el tema en vez del azul del sistema.
- 🗑️ **Borrar una capa pregunta antes.**
- ⚠️ **Se ha quitado "No volver a avisar" del aviso de juego en ejecución** — lanzar una segunda copia del juego, o cerrar la que está abierta, merece confirmarse siempre.
- 🐧 **Clear Proton Preference solo aparece cuando hay una elección que olvidar.**

## v1.2.1

Corrección urgente de la v1.2.0: la integración impedía que el juego arrancase.

### Correcciones
- 🚑 **Corregido que el juego no arrancaba tras instalar la integración v1.2.0** — fallaba al iniciar con un error de plugin sobre una clave de registro no válida (`Clave de registro de plugin no válida 'msintegration'` / `Invalid plugin registry key 'msintegration'`). La línea que usa el editor para reconocer qué integración tienes queda ahora oculta al motor, así que se sigue identificando igual que antes sin que el motor llegue a verla. Afectaba a todas las integraciones que se instalan como carpeta, en todos los motores; si instalaste la v1.2.0, actualiza a la v1.2.1.

## v1.2.0

Una actualización grande del editor de eventos y del plugin del lado del juego: selector de comandos rediseñado, un editor que mantiene tu integración al día por su cuenta, una biblioteca de fragmentos de código reutilizables, música por defecto por mapa, y colores de tiles en el juego que por fin coinciden con lo que ves en el editor.

### Novedades
- 🎛️ **Selector de comandos rediseñado** — los comandos se reparten ahora en nueve pestañas con nombre (Mensajes, Lógica, Grupo y objetos, Movimiento, Pantalla e imágenes, Audio, Héroes, Combate, Sistema) en lugar de tres páginas numeradas, cada una con una descripción de una línea de lo que incluye. La lista mantiene una altura fija, así que el diálogo ya no crece y encoge al cambiar de pestaña, y el selector se vuelve a abrir en la última pestaña que usaste. Si tienes suficientes pestañas como para que no quepan, la barra se desplaza con la rueda del ratón y aparecen botones de flecha en los extremos. Los **Favoritos** ahora se pueden reordenar: abre la pestaña de favoritos, haz clic en el lápiz y arrástralos al orden que quieras.
- 🔌 **El editor mantiene tu integración al día** — al abrir un proyecto, Maker Studio comprueba el plugin instalado en tu juego. Si es más antiguo que el editor, se ofrece a descargar e instalar el correcto por ti (**Actualizar ahora**), a llevarte a la página de descargas, o a recordártelo más tarde. Deduce solo qué integración usa tu proyecto, no toca los mods ni la configuración del proyecto, y en las versiones que se pegan en el Editor de Scripts (BES v5, v17.1) reemplaza únicamente su script. Puedes lanzar la comprobación cuando quieras desde **Ayuda → Comprobar integración del juego…**.
- ✂️ **Fragmentos de código** — cada campo de script del editor de eventos tiene ahora un botón **Fragmentos…**: guarda ese código que reescribes una y otra vez y colócalo con un clic. Una biblioteca compartida para todo el proyecto, con renombrar, sobrescribir, borrar e importar/exportar a un archivo.
- 🎵 **Música por defecto en cada mapa** — un nuevo diálogo **Audio del mapa** te deja fijar el **Cambio automático de BGM** y **BGS** de un mapa, para que al entrar suene la música que elegiste sin necesidad de un evento que lo haga.
- 🧩 **Un motor más compatible** — Pokémon Essentials v17.1 (vanilla) ya tiene su propia integración para instalar.
- ⌨️ **Detalles de la lista de comandos** — los comandos multilínea ahora indentan sus líneas de continuación para alinearlas bajo el nombre del comando, como en el editor clásico; **Ctrl+A** selecciona todos los comandos de la página; y cancelar una inserción te devuelve al selector en la pestaña que estabas mirando.
- 🐧 **Mejoras en Linux** — los archivos de proyecto `.makerstudio` ya muestran el icono de Maker Studio en el explorador de archivos, y el icono de la app se ve correctamente en el dock de KDE Wayland.

### Correcciones
- 🎨 **Los colores de los tiles en el juego ya coinciden con el editor** — los tiles con cambio de hue o saturación se veían mucho más vivos en el juego que en el editor. El plugin reproduce ahora exactamente el cálculo de color del editor, incluidos los tiles que combinan hue con saturación o iluminación.
- 🖌️ **Los autotiles ya aceptan color e iluminación en el juego** — el hue, la saturación y la iluminación aplicados a un autotile se veían en el editor pero el juego los ignoraba; ahora también se dibujan en el juego, sin romper la animación y sin afectar a otros tiles que usen el mismo autotile.
- 🧱 **Corregidos los tiles que parpadeaban en el juego al caminar** — un tile colocado en dos capas extendidas podía mostrar una capa u otra según dónde estuvieras, así que partes del mapa aparecían y desaparecían al moverte.
- 💾 Corregido que Ctrl+S no guardaba con la ventana de Scripts abierta.

### Cambios
- 🔄 **Los autotiles nunca se rotan ni se voltean** — un autotile elige su patrón según los tiles de alrededor, así que uno rotado o reflejado dejaba de encajar con el borde para el que se eligió (y podía verse recto en el editor pero rotado en el juego). Los controles de transformación aparecen ahora atenuados mientras hay un autotile seleccionado, y rotar una estampa que contenga autotiles los deja intactos. Las rotaciones guardadas en autotiles por versiones anteriores se ignoran en todas partes.

## v1.1.1

Actualización pequeña: una forma más rápida de abrir proyectos, más correcciones de rendimiento en el editor y las previsualizaciones dentro del juego.

### Novedades
- 📂 **Abrir un proyecto con doble clic** — crea un archivo `.makerstudio` para tu proyecto (**Archivo → Crear archivo de proyecto…**) y haz doble clic sobre él en tu explorador de archivos para abrir Maker Studio directamente en ese proyecto, igual que el archivo de proyecto de RPG Maker XP. (En el AppImage de Linux, regístralo una vez con **Ayuda → Instalar asociación de archivo en Linux…**.)

### Correcciones
- ⚡ **Rendimiento del editor** — el lienzo del mapa ya no va lento al pintar muchos tiles, tiles con propiedades de color o rotación, o autotiles, ni al trabajar en mapas muy grandes.
- 🗺️ **Previsualizaciones de mapa más rápidas en el juego** — las pantallas de depuración "saltar a mapa" y el editor de conexiones de mapa ya no se congelan en mapas con muchos tiles con efectos.

## v1.1.0

Actualización centrada en estabilidad: se corrigen varios errores del editor y del juego, y se amplía el soporte de motores.

### Novedades
- 🍷 **Jugar/probar en macOS** — el botón "Run Game" del editor ahora lanza el juego a través de Wine en macOS (necesita Wine, o Game Porting Toolkit/Whisky en Apple Silicon).
- 🧩 **Dos motores más soportados** — Pokémon Essentials vanilla v19.1 y v20.1 ya tienen su propia Integration para instalar.

### Correcciones
- 🐢 **Corrección de rendimiento importante** — los mapas con muchos autotiles o contenido de capas extendidas llegaban a ir a un puñado de FPS dentro del juego; ahora van a velocidad completa sin importar el tamaño del mapa.
- 🧱 Se corrigen varios errores de colisión en el juego: a veces se podía atravesar tiles que deberían bloquear el paso, y las hitboxes de objetos podían quedar desplazadas un tile.
- 🎨 Se corrige que las propiedades de paso/prioridad/terreno de los autotiles a veces se guardaran con valores incorrectos en el tileset equivocado, lo que podía hacer que un gráfico de autotile compartido (arena, agua...) se comportara de forma distinta según el mapa.
- 🖼️ Se corrige un cuelgue al colocar tiles de otro tileset sobre tilesets muy altos.
- 🌑 Se corrige que las sombras a veces se dibujaran delante o detrás del tile equivocado.
- 👣 Se corrige que las huellas (La Base de Sky 1.2.1) no aparecieran sobre arena pintada con autotiles o capas extendidas de Maker Studio.
- 🔍 Se corrige que el buscador de mapas no encontrara mapas anidados varias carpetas dentro.
- 🖌️ Se corrige que las previsualizaciones de autotiles a veces quedaran en blanco al cambiar de proyecto.
- 📐 Se corrige que redimensionar un mapa no guardara la nueva posición de los eventos en el juego.
- 💡 Se corrige que los efectos de iluminación/color se vieran distintos en el Simulador respecto al juego real.
- 🧩 Se corrige que los mods no pudieran leer ni editar la lista de comandos de un evento.

### Cambios
- 📝 El editor de eventos ahora muestra cada línea de un comando de Mostrar Texto, Comentario o Script multilínea como su propia fila, igual que el editor clásico — pero seleccionando, moviendo y borrando como un único comando.
- 🪟 La ventana del editor de eventos ya no cambia de tamaño al cambiar de página.
