# Map Management

Map tree branches animate when expanded or collapsed. The parent-map picker and context menus animate on open.

## Creating a New Map

Choose Map then New Map from the menu, or click the **+** button in the **Maps panel header** (next to the map list, mirroring the add-layer **+** in the Layers panel). Fill in the details:

- **ID**: Prefilled with the **lowest free ID starting at 1**, so IDs left free by deleted maps get reused instead of the numbering climbing forever. You can type a different one — any ID from 1 to 999 that no existing map uses. If it is taken, the field says so and Create stays disabled.
- **Name**: The map's display name.
- **Width / Height**: Dimensions in tiles.
- **Tileset**: Which tileset the map uses for its native layers.
- **Parent**: Where the map sits in the hierarchy tree. The list is ordered and indented exactly like the Map Tree, and you can filter it by **name or ID** — type `cave` or `042`. Pick **(root)** for a top-level map.

Click Create to add the map to your project.

### Creating a map inside another map

To nest the new map under an existing one, **right-click that map** in the Map Tree and choose **New Map Here…**. The New Map dialog opens with that map already filled in as the **Parent**, and the new map is created as its child. (You can still change the parent before clicking Create.)

## Changing a Map's ID

Right-click the map in the Map Tree and choose **Change ID**, then type a free ID from 1 to 999. Maker Studio renames `Map###.rxdata`, moves the map's entry in `MapInfos.rxdata` (its child maps stay attached), rewrites **every Transfer Player command in the project** that pointed at the old ID, follows the **player start position** if it was on that map, and renames the map's baked shadow images. The toast tells you how many Transfer Player commands were updated.

Map IDs written inside **Ruby scripts** are not touched — nothing can find them reliably, so check those by hand. Unsaved maps are saved first, since the rewrite happens on disk.

## Opening Maps

Double-click any map in the Map Tree to open it in a new editor tab.

When you reopen a project, Maker Studio restores the saved map tabs in left-to-right order, including pinned tabs, and activates the map you were last editing when it is still available. Tabs for maps that have been removed are skipped; if the active map was removed, the last recovered tab becomes active. If none of the saved tabs can be restored, the first available map opens. An intentionally empty tab bar stays empty. Older sessions that only saved the last active map still reopen that map. (Opening a map file directly — by double-clicking it in your file manager — still wins over this and opens just that one map.) A tab context menu lets you pin or unpin a tab; pinned tabs stay at the beginning of the tab bar and group close commands preserve them. You can also **drag map tabs to reorder them within their pinned or regular group**; the new order is what gets restored next time. Your folded map-tree folders come back the way you left them too. All of this is remembered per project, on this computer only, and nothing is written into the project itself.

To rename a map, select its row in the Map Tree and press **F2**, or double-click its name. The name is edited inline. F2 renames the only selected map, or the active map when no rows are explicitly selected. It does nothing with multiple rows selected, when there is no selection and no active map, or unless the tree has focus.

To revert a map to its last saved state, right-click its tab and choose **Discard Changes**, then confirm. The tab stays open.

## Neighbor Maps

Right-click a map in the tree or right-click anywhere on the active map’s canvas and choose **Manage Neighbor Maps**. Add a neighboring map, choose its side, and adjust its offset in tiles. Positive offsets shift a north or south neighbor to the right, or an east or west neighbor down. Check the shared edge in the live tile preview, then click **Save**. Use Space+drag or middle-drag to pan and Ctrl+scroll or the zoom buttons to inspect the edge. **Fit view** shows the whole preview again. Click a neighbor strip to select it, or drag it along the edge to change its offset. While dragging, dashed drop zones mark the other three sides. Drag toward another edge to move the connection there. Ctrl+drag moves the selected neighbor even where strips overlap. Each connection can override the global depth in both directions. Enter `0` to use the global setting or `−1` for full depth. A connection works both ways. You can attach several neighbors to the same side if each touches the edge and their shared stretches do not overlap. Right-click a neighbor in the list or preview for its actions. Ctrl+T adds neighbors, Delete removes the selected one, Ctrl+D deselects it, and Ctrl+Z / Ctrl+Y undo or redo changes until you save. Ctrl+C, Ctrl+X and Ctrl+V copy, cut and paste a neighbor with its side and offset, including into another map’s neighbor manager. Pasting a neighbor that is already attached only updates its side and offset. A map copied with **Copy Map** in the map tree also pastes here; it is added on the east side.

**View → Show Neighbor Maps** is enabled by default and displays dimmed, read-only tiles beyond the outlined active map. By default the editor draws four tiles into each neighbor. In Settings, set **Neighbor map depth** to `−1` to see the full depth along that shared stretch. Double-click a neighbor’s strip to edit it while keeping the current zoom and edge position. Neighbor strips appear after their tile graphics have loaded and include unsaved tile edits from open neighbors.

The project stores these editor references in `.maker-studio/map-connections.json`, which you can share through version control. The game uses its own connections. If resizing breaks an edge or causes an overlap, open the manager to repair the link marked for review.

## Duplicating a Map

To make a full copy of a map as a **brand-new map** (a separate `map_id`, not a version):

- Right-click a map in the Map Tree and choose **Duplicate Map**,
- Open the map and choose **Map → Duplicate Map** from the menu,
- Click the **Duplicate selected map** button (the copy icon) in the Maps panel header, next to the Delete button, or
- Click the map in the Maps panel to give it focus and press **Ctrl+J**.

The copy is named *"<original> (copy)"*, placed under the same parent, and opened automatically. It is a faithful clone — tiles, events, layers, shadows/fog, **and any map versions** come along. If the source map has unsaved edits, they're saved first so the copy is current. This is different from a **map version** (same map, swapped in-game); use Duplicate Map when you want an independent map you can change without affecting the original.

## Copying a Map Between Projects

Use the Maps panel context menu to copy an entire map, including its layers, events, and versions.

1. Turn on **Edit → Cross-Project Clipboard** (it's off by default). With it off, copy/paste still works **within the same window**, but the copy is not mirrored to your OS clipboard, so a second window can't see it.
2. Open two Maker Studio windows on the two projects (File → Open Project… in a second window).
3. In the source project, right-click the map and choose **Copy Map**.
4. In the destination project, right-click a map and choose **Paste Map** to insert the new map directly below it. To paste at the end of the root, right-click an empty area of the list. The new map opens automatically.

**Cut Map** asks for confirmation, saves a snapshot to the clipboard, and removes the original. Its descendants stay in the tree. The disk backup contains the changes that were already saved.

Tips:

- Copying across windows needs **Cross-Project Clipboard** on. Within a single window the toggle doesn't matter — use **Duplicate Map** for a same-project clone.
- The copy goes through your OS clipboard (when the toggle is on), so it survives closing the source window. It is large, though — paste soon to avoid leaving a big payload on the clipboard.
- The pasted map lands right below the selected map; drag it elsewhere afterwards if you want it nested under a different parent (or use **New Map Here…** for a fresh nested map).
- The map's tileset is referenced by the tile graphics it uses; if the destination project lacks those tilesets/autotiles, the tiles still paste with their original ids but will render wrong until you add the missing graphics. Extended-layer tiles keep their original tileset reference.

## Resizing and Shifting Maps

Open the resize dialog from Map then Resize / Shift Map, or right-click a map in the Map Tree and choose Resize/Shift.

### Resizing

Enter the new width and height. A **9-way anchor pad** decides where the existing content lands in the new canvas — pick the center to keep the map centered as it grows or shrinks, or a corner/edge to anchor there. The dialog auto-computes the shift from your anchor choice.

### Wrap

A **Wrap** toggle (on by default) controls what happens to content that falls outside the new bounds:

- **Wrap on**: tiles, events, and shadows that move off one edge reappear on the opposite side (toroidal wrap).
- **Wrap off**: anything outside the new bounds is dropped.

You can also shift content manually by overriding the computed shift values.

### Preview & Undo

An SVG preview shows where your content will sit inside the new canvas before you commit. The resize is a single undo step — press Ctrl+Z afterward to restore the original size and content.

[![Resize Map dialog previewing a 16 × 11 map reduced to 12 × 10, with the center anchor and Wrap enabled.](../docs-site/public/guide-media/map-resize-en.webp)](../docs-site/public/guide-media/map-resize-en.webp)

## Changing a Map's Tileset

Right-click a map in the Map Tree and choose Change Tileset, or use Map then Change Tileset from the menu. Pick from the searchable list and click Apply — the map repaints with the new tileset's graphics right away, no reload needed. If the map is active, the tile palette also switches to the new tileset; changing an inactive map leaves the palette as it is. Changing the tileset only affects the native layers, and does not remap tile IDs (existing tiles keep their numbers, so they may look different under the new tileset). Extended layers can continue to use tiles from any tileset.

## Panorama Layers and Battleback

Use **Tools → Maker Studio Autotiles and Effects** or the autotile palette switch to choose how you edit backgrounds. The setting is saved per project. Turning it off shows a warning about existing content that may need the integration in-game.

With the setting off, fog and panorama belong to the tileset. Use **Change Fog** or **Change Panorama** in the Map menu, or edit the native entry in the Layers panel. Applying a change saves it immediately for every map that uses the tileset. **Map → Change Battleback** sets the tileset graphic in standard RPG Maker XP or the map's `BattleBack` metadata in Pokémon Essentials and its derivatives. An empty selection restores the engine default. If the editor reports that the PBS change is pending, compile the PBS data in Essentials before testing.

With the setting on, use the options below to edit multiple layers and set battlebacks per map or version.

### Panoramas — the "Panorama Layers" group

In grouped mode, edit panoramas in the **Panorama Layers** group in the Layer panel.

- Click the group's **+** to add a panorama layer; use a layer's sub-row to edit or delete it. The group's eye icon shows/hides all panorama layers at once.
- The edit popup picks the image from `Graphics/Panoramas/` with the same image picker used everywhere else (live preview, favourites, Browse), and offers per-layer **hue**, **opacity**, **blend mode**, **zoom**, **scroll** speeds, **Follow camera**, and a **Parallax** slider (0–1): `1` moves 1:1 with the map, `0.5` matches RPG Maker XP's classic half-speed panorama scrolling, and `0` stays fixed on screen. The slider hides while **Follow camera** is checked (that already means fully screen-locked). New panorama layers default to full opacity and parallax `0.5`.
- You can stack **several panorama layers** on one map. They are drawn on the editor canvas beneath your tiles, so you see exactly how they look while mapping, and in-game each map's panoramas are clipped to that map (they don't bleed onto connected maps).
- Each [map version](map-versions.md) keeps its own panorama layers — a "destroyed" version can have a different sky than the normal one. Press **Ctrl+S** to save them with the map.

If a map already has a panorama from its tileset (or a version override saved with an older build), the editor shows it automatically as a single panorama layer. As long as you leave that layer untouched, nothing changes on disk — the map keeps using the stock tileset panorama, plugin or no plugin. The moment you edit the panorama layers (change, add, or delete one), they become part of the map: the MakerStudio plugin renders them in-game and quietly stops the tileset's own panorama from drawing twice (the tileset itself is never modified). Like fog layers, edited panorama layers need the plugin to show in-game, so the group carries the MS badge.

> Mods can also register their own **custom layer groups** — extra image-layer groups like Panorama Layers or Fog Layers, drawn beneath or above the tiles at a priority the mod chooses. They appear as additional groups in the Layer panel and are saved with the map, so they keep working in-game even without the mod installed.

### Battleback

There are three ways to change the battleback, all opening the same image picker:

- **Menu bar → Map → Change Battleback** (next to Change Tileset).
- **Right-click a map** in the Map Tree → **Change Battleback**.
- When you're editing a [map version](map-versions.md), the version's right-click submenu has **Change Battleback (this version)**.

Pick a battleback from `Graphics/Battlebacks/`. Battlebacks come in families of files that share one name: `<name>_bg`, `<name>_base0`, `<name>_base1`, `<name>_message` in Pokémon Essentials 19.1 and newer (and LBDS), or `battlebg<Name>`, `playerbase<Name>`, `enemybase<Name>` in Essentials 17.1 and BES. Either way the picker lists **one entry per family** and stores that shared name, not an individual file. Leave it blank to clear it.

You only pick the background: **the bases the battlers stand on come with it.** Pick `cave1` and battles on that map use `cave1_base0` / `cave1_base1`, narrowed to the environment you're standing in whenever that variant exists — `cave1_water_base0` on water, `cave1_ice_base0` on ice. If your battleback has no bases of its own, the game's usual bases for the environment are used instead, so nothing is ever left without one.

> **Needs the plugin.** Left to itself, Pokémon Essentials 19.1 and newer name the bases after the *environment*, not after your battleback — a cave battleback on a grassy map shows grass bases. The MakerStudio plugin is what puts your battleback first. Essentials 17.1 and BES already worked this way.

**The battleback belongs to the map, not to the tileset.** A map you have never set one on simply shows the battleback its tileset came with — so a fresh project looks exactly like RPG Maker XP. The moment you pick one, that map keeps its own: other maps on the same tileset are left alone, and later tileset changes stop reaching it. Map versions work the same way, each with its own.

This is the same idea as fog and panorama layers: start from what the tileset gives you, then break away from it per map the first time you change something.

Picking a battleback is a normal edit — press **Ctrl+S** to keep it. It is applied in-game by the MakerStudio plugin, which is why all three menu items carry the MS badge: Pokémon Essentials / LBDS games read the backdrop from map metadata, and the plugin bridges the value onto that field on every supported base (Essentials 17.1, 19.1, 20.1, 21.1, LBDS and BES), each of which keeps that metadata in a different place.

The **battleback is not shown on the map canvas** — it only appears in battles in-game — but it is stored and editable here.

> The same in-game plugin also stops the tileset's own fog from drawing twice when a map uses Maker Studio fog layers.

## Map Audio (Auto-Change BGM / BGS)

Each map can carry its own background music and background sound, played automatically when the player enters it — the same **Auto-Change BGM / BGS** fields RPG Maker XP puts in Map Properties. Open the dialog from:

- **Menu bar → Map → Map Audio**, or
- **Right-click a map** in the Map Tree → **Map Audio**

The dialog has one row per track:

- Tick **Auto-Change BGM** (or **Auto-Change BGS**) to turn that track on for this map. While the box is unticked the picker is greyed out and the map plays whatever was already playing.
- Click the **…** button to choose the file from your project's `Audio/BGM/` (or `Audio/BGS/`) folder, with the usual volume and pitch sliders and a play button to preview it.

Click **OK** to write the change **straight to the map file** — there is no separate save step and no unsaved-changes marker, so **Ctrl+S is not needed**. **Cancel** discards it.

These are **native RPG Maker XP fields**, so the music plays in any game with no plugin installed — that's why the menu items carry no MS badge.

> **One setting per map, shared by every version.** Map audio is stored on the base map file, so all of a map's [versions](map-versions.md) play the same BGM/BGS — there is no per-version override (the same limitation as Change Tileset). To change the music for a specific situation, use the **Play BGM** / **Play BGS** event commands instead.

## Deleting a Map

Click the Map Tree header's **Delete** button or right-click a map and choose **Delete Map**, then confirm. The header button deletes the explicitly selected maps plus the active map if it is not already selected; with no explicit selection, it deletes only the active map. The button is disabled when there is neither a selection nor an active map. The confirmation names the map when there is one target, and lists the names when there are several. If a selected map has descendants, you can delete only the selected maps and move their children into their places, or delete the selected maps and all descendants. The confirmation warns if deleting the chosen maps will discard unsaved changes in open tabs. Map files are backed up before deletion.

Use **Ctrl+click** to toggle map rows in the selection, or **Shift+click** to select the visible range. Drag any selected row to move all selected map roots together; each root carries its descendants, and their order is preserved. A filter or collapsed folder limits the rows included in a Shift range.

You can also **delete the selected maps from the keyboard**: with the Maps panel focused, press **Delete**. The same confirmation appears; after deletion, open map tabs and cached data are closed.

## Exporting Maps

The editor supports four export formats. All exports stream their work in the background — the bottom status bar shows a progress bar while frames render and encode, and a toast pops up when the export finishes with an **Open folder** button that reveals the output file in your OS file explorer.

### Export as JSON

Map then Export Map then Export as JSON saves a complete dump of the map including extended layers and shadow data. This is useful for backups, sharing, or re-importing.

### Export as PNG

Map then Export Map then Export as PNG renders the entire map to a PNG image at full resolution. The save dialog suggests a filename with the map ID and local date and time, for example `Map001_2026-09-26_18-30-45-123.png`, which helps avoid overwriting exports made at different times. You can edit the name before saving.

### Export as GIF (Animated)

Map then Export Map then Export as GIF creates an animated GIF showing autotile and shadow animations in motion. GIF is limited to a 256-color palette, so heavily shaded maps may look posterized — prefer WebP for those.

### Export as WebP (Animated)

Map then Export Map then Export as WebP creates an animated WebP. WebP supports the full 24-bit color space, so it preserves shadow gradients and fog colors GIF cannot. Before saving, the editor asks whether the animation should loop forever or play once and stop — pick "Play once" if you intend to embed the file somewhere that should not repeat. Output is lossless by default.

### Events in exported images

PNG, GIF and WebP all ask the same question before saving, with three answers:

- **Visible events** — draws each event with its active page's graphic, and nothing at all for the ones a player would never see: events with no graphic, and events whose graphic file is missing. This is what the map actually looks like.
- **All events** — the same, plus an orange box on every invisible event. Use it when you want the image to double as a map of where your events sit.
- **No events** — scenery only.

Event graphics draw back-to-front by depth, with event ID as the tie-breaker. Tall graphics are included in the depth calculation; the same order is used in the canvas and simulator.

## Importing Maps

Map then Import Map from JSON loads a previously exported JSON file as a new map in your project.

## Setting the Player Start Position

The player start position is where the player appears when a new game begins. To set it:

1. Right-click any tile on the map you want the game to start on.
2. Choose **Set as Player Start** from the menu.

A green **Start** marker appears on that tile, and the position is saved to your project immediately (no map save needed). There is only one start position per project — setting a new one moves it. The marker is only drawn on the map it belongs to. To move it, right-click a different tile (on any map) and choose Set as Player Start again.

## Running the Game

Click **Run Game** in the toolbar or choose **File → Run Game** to launch the project in debug mode. Automatic detection checks for `Game.exe`, `mkxp-z.exe` and `mkxp.exe`.

In **Help → Settings → Game**, enter a project-relative path in **Game executable** or click **…** to browse from the project folder. Leave it blank for automatic detection. The change applies the next time you run the game.

If any open map has unsaved changes, you are asked first — the editor no longer saves them for you:

- **Save & Run** — saves every map with unsaved changes, then launches.
- **Run Without Saving** — launches the game as your files are on disk, leaving your unsaved edits open in the editor. Handy when you want to check how the map behaves *before* your latest changes.
- **Cancel** — nothing is saved and the game is not launched.

With nothing unsaved there is no prompt; Run launches straight away.

### If the Game Is Already Open

Press Run while a game the editor launched is still running and it asks what you want to do, with three choices:

- **Cancel** — leave things as they are.
- **Close and Reopen** — closes the running game and starts a fresh one. Use this after changing something a running game won't pick up (it only ever closes the game *the editor* started, never one you launched yourself).
- **Open Anyway** — starts a second copy alongside the first.

The question is asked every time. Both answers do something you can't take back — one closes the game you're playing, the other leaves two copies running against the same save files — so there is no "don't warn me again".

### Choosing Which Screen the Game Opens On

On **Windows**, the **Game** tab of **Help → Settings…** has a **Which monitor the game opens on** option. The default, **The same one as the editor**, opens the game on whichever screen you are working on — without it RPG Maker always centres the game on your primary screen. Or pin it to a specific screen with **Always this monitor**. It applies at your next Run, and the window may jump once or twice while the game boots before it settles. On macOS and Linux the option is there but greyed out — Wine/Proton owns the game window. See [Settings](interface-guide.md#settings-help--settings).

### Running on macOS (Wine)

`Game.exe` is a Windows executable, so on macOS the editor launches it through **Wine**. You need a working Wine install: plain Wine on Intel Macs, or **Game Porting Toolkit / Whisky** on Apple Silicon (both expose the `wine`/`wine64` command the editor looks for). The editor creates its own dedicated Wine prefix the first time you press Run, separate from any default `~/.wine`, and suppresses the usual first-run Mono/Gecko install prompts. If Wine isn't installed, Run stops with an error asking you to install it and try again.

### Running on Linux (Proton / Wine / Native)

`Game.exe` is a Windows executable, so on Linux the editor normally runs it through **Proton** or **Wine**. If your project also has a native Linux build (a `Game_Linux` folder next to `Game.exe`, from a native mkxp-z build), the editor detects it and offers that as an option too. The first time you press Run, a dialog lets you pick how to launch:

- **Proton**: choose an installed Proton version (and, if needed, the Steam app id to use). The editor sets up a dedicated Wine prefix for your game the first time.
- **Wine**: launch through your system Wine instead.
- **Native Linux build** (when available): runs `Game_Linux` directly, with no Proton/Wine involved. If it's already running, the editor just focuses its window instead of starting a second copy; otherwise it opens your terminal emulator and launches it there in debug mode.

Your choice is remembered per project, so later runs launch straight away without asking again. To make the dialog reappear later — for example to switch between Proton and the native build — use **File → Clear Proton Preference**. That item only appears when there is actually a Proton/Wine choice to forget: on Linux, with a project open, and only if you launched it through Proton or Wine (a project you run with the native Linux build has nothing to clear).

### Seeing Map Changes After Restart

After you save native map data — tiles, events, a map's tileset or its audio —
close and reopen the game, then continue the same save to see those changes on
the map you're already on. Event dialogue edits are included, and this works
without the Maker Studio integration plugin.

This applies to map data supported by the game engine itself. Map versions and
extended features that rely on the integration plugin still require it.
To reload changes while the game stays open, use Live Reload below; that
requires the integration plugin.

### Live Reload While the Game Is Running

With the Maker Studio plugin installed, you don't have to restart the game to see an edit. When you
save anything — map tiles, layers, events, tilesets, the database, the map tree — the editor leaves a
small marker in the plugin folder, and the running game notices it within a second and re-applies the
map you're standing on. Tiles, events, passability and the extended layers all come back fresh.

**Graphics count too.** Repaint a tileset, an autotile or a character sheet in Photoshop (or whatever
you draw in) and save it over the file: the palette and the map editor refresh on their own, and the
running game reloads those bitmaps on its next check — no restart, no re-entering the map.

It only ever fires while the editor is open on that project (the editor is what writes the marker),
and you can turn it off per project with `LIVE_RELOAD = false` in
`Plugins/MakerStudio/000_Settings.rb` — or, without leaving the game, from the debug menu under
**Maker Studio… → Live Reload (on save)**, which flips it for that session.

### Opening the Saves Folder

**File → Open Saves Folder** opens the folder where the game writes its save files. After your first Run, a **Saves** button in the toolbar does the same thing. Either way, where it lands depends on how the game was launched:

- **Windows**: opens the native saves folder, `%AppData%\<Game>`.
- **macOS**: opens the saves folder inside the Wine prefix the game ran in — macOS runs `Game.exe` through Wine, so the game writes to Wine's `AppData\Roaming`, not to `~/Library/Application Support`.
- **Linux, Proton/Wine**: opens the relevant folder inside the Proton/Wine prefix the game ran in.
- **Linux, native build**: opens `~/.local/share/<GameTitle>/`, where native Linux builds keep their save data.

This makes it easy to back up or clear save files while testing.

## Autosave and Crash Recovery

You still save with **Ctrl+S** as usual, but the editor quietly protects unsaved work in the background:

- Every **5 minutes**, any open map with unsaved changes is snapshotted to a private autosave folder in your user profile. Your real map files are **never** touched by an autosave — there is nothing to clean up and nothing changes in your project.
- Saving a map normally discards its snapshot (it is no longer needed).
- If the editor (or your PC) crashes with unsaved changes, the next time you open that project a notification lists the maps with autosaved work and offers two choices. The notification stays up until you pick one:
  - **Restore** — writes the autosaved changes into the map files and reloads any of those maps you have open. The pre-restore state is kept in the regular `Data/map-backups/` history, so you can still go back if you didn't want the restore.
  - **Discard** — throws the autosaved work away and removes the snapshot, so the notification won't come back for it.
- Closing the notification with the **✕** without choosing leaves the snapshot in place, so you'll be offered the recovery again next session. Use **Discard** to stop the prompt for good.
- Discarding a map's unsaved changes (when closing a tab, switching projects, or exiting) also drops that map's snapshot, so discarded work is never offered for recovery later.

Saves themselves are also crash-safe: the editor writes to a temporary file and swaps it in only once it is fully on disk, so a crash or power loss mid-save can never leave a half-written map file. On top of that, every save first copies the previous file into `Data/map-backups/` (the newest 10 backups per file are kept).

## Opening the Same Project in Two Windows

Running two Maker Studio windows on **different** projects is fully supported (it's how the [Cross-Project Clipboard](interface-guide.md) works). Opening the **same** project in two windows is risky, though: both windows write the same map files, and the last one to save silently wins. The editor detects this and shows a warning when a second window opens a project that is already open elsewhere. You can keep editing, but it's best to close one of the windows.

## Close Confirmation

Right-click a tab to close it, close other tabs, close tabs to its right, close saved tabs, or close all regular tabs. These group actions leave pinned tabs open; the individual close action can close a pinned tab too. If a requested group includes unsaved maps, one confirmation covers the group:

- **Save**: Saves every map with changes, then closes the requested tabs after all saves succeed.
- **Discard**: Closes the requested tabs without saving and removes recovery snapshots for discarded changes.
- **Cancel**: Returns to the editor with all requested tabs still open.

## Switching Projects with Unsaved Changes

If you choose **File → Open Project…**, pick a project from **File → Open Recent**, choose **File → Close Project**, or use **Help → Reset App** / **Ctrl+R** while any open map has unsaved changes, the editor opens a Save All / Discard / Cancel dialog before leaving the project:

- **Save All**: Saves every dirty map, then switches to the selected project or returns to Welcome.
- **Discard**: Leaves without saving — unsaved edits are lost.
- **Cancel**: Stays on the current project.

If any save fails or a map remains dirty, the project stays open so you can resolve the problem and try again. With no dirty maps, **Close Project** and **Reset App** return directly to Welcome. Reset App preserves the panel layout; **View → Layout → Refresh Layout** still confirms before discarding unsaved work and restores the default layout.

## "Not a Project Folder" Dialog

When you point the editor at a folder that does not look like an RPG Maker XP project (no `Data/MapInfos.rxdata` inside), it shows a **Not a Project Folder** dialog with two buttons:

- **Choose Another…**: Re-opens the folder picker so you can try a different folder.
- **Go Back**: Returns to your previous project (or to the welcome screen if this was the first launch).

This replaces the previous behaviour where picking a non-game folder left the editor in an empty / stuck state.
