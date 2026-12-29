# Getting Started

## Prerequisites

Choose the root of an RPG Maker XP project containing `Data/MapInfos.rxdata`, your maps and your tilesets. To playtest from the editor, you also need a [game executable](map-management.md#running-the-game). The editor reads and writes `.rxdata` files directly, so no export or conversion step is required.

## Installation

The desktop editor's source code is currently private. See the
[licensing information](https://github.com/Toskan4134/maker-studio#licensing) for the
editor, documentation, game integrations, and mods.

Maker Studio has two parts, and you want both:

1. **The editor app** — the desktop program (Windows / macOS / Linux) you make maps with.
2. **A game-side plugin ("integration")** — a small Ruby plugin you copy into your game project. It is what makes your *game* display the Maker Studio content that plain RPG Maker XP doesn't support (extended layers, shadows, extra autotiles…), and it adds a **Maker Studio** entry to the game's Debug menu to launch the editor. The editor itself runs fine without it, but the game will ignore the extended content until the plugin is installed.

### Step 1 — Install the editor app

Download the build for your system (these links always point to the latest version):

| Platform | Direct download |
|----------|-----------------|
| **Windows** | [`.exe` installer](https://github.com/Toskan4134/maker-studio/releases/latest/download/Maker.Studio_x64-setup.exe) (recommended) · [`.msi`](https://github.com/Toskan4134/maker-studio/releases/latest/download/Maker.Studio_x64-setup.msi) (alternative) |
| **macOS** | [`.dmg`](https://github.com/Toskan4134/maker-studio/releases/latest/download/Maker.Studio_aarch64.dmg) (Apple Silicon) |
| **Linux** | [`.AppImage`](https://github.com/Toskan4134/maker-studio/releases/latest/download/Maker.Studio_x86_64.AppImage) (universal) · [`.deb`](https://github.com/Toskan4134/maker-studio/releases/latest/download/Maker.Studio_amd64.deb) (Debian/Ubuntu) |

Every build (current and previous versions) is also on the [Releases](https://github.com/Toskan4134/maker-studio/releases) page. Once installed, the app checks for updates when it starts and shows an available update before asking about a project's integration.

If you’d like to support the project, [Maker Studio Supporter](supporter.md) is a paid license that includes a few extra perks in the editor.

The installers are **not code-signed** yet, so your OS shows a one-time warning on install:

- **Windows** — run the `.exe` and when SmartScreen says "Windows protected your PC", click **More info → Run anyway**, then follow the installer.
- **macOS** — open the `.dmg` and drag Maker Studio into **Applications**. Gatekeeper blocks the first launch: right-click the app and choose **Open**, or on macOS 15+ go to **System Settings → Privacy & Security** and click **Open Anyway**.
- **Linux** — make the AppImage executable (`chmod +x Maker.Studio_x86_64.AppImage`) and run it. It uses your system's WebKit: if it doesn't start, install `webkit2gtk-4.1` and `gtk3` (Arch) or `libwebkit2gtk-4.1-0` and `libgtk-3-0` (Debian/Ubuntu). The `.deb` installs with `sudo apt install ./Maker.Studio_amd64.deb`. The AppImage updates itself in place from the in-app updater (it keeps the same file path, so launchers keep working); the `.deb` does not — install the new package from the [releases page](https://github.com/Toskan4134/maker-studio/releases/latest).

### Step 2 — Install the game-side plugin

**The editor can do this for you.** Open your project: when it finds no integration, the dialog shows a **Build** dropdown with every supported engine. Pick the one that matches your project, press **Install**, and it downloads the right zip and sets up `Plugins/MakerStudio/` itself. Restart the game afterwards. You can reopen that dialog any time from **Help → Check Game Integration…**.

The two paste-in builds — **Essentials v17.1** and **BES v5** — cannot be installed automatically, because they are a single script rather than a folder. Picking one turns the button into **Download**; once it finishes, **Open Folder** takes you to the zip so you can paste the `.rb` into the Script Editor yourself.

For a manual installation, choose the build that matches your engine. The ZIP must come from the integrations release for your editor version.

| Your project | Integration ZIP or in-app option |
|--------------|-----------------|
| Pokémon Essentials **v22** (vanilla) | [`PE22.Maker.Studio.zip`](https://github.com/Toskan4134/maker-studio/releases/download/integrations-v1.12.2/PE22.Maker.Studio.v1.12.2.zip) |
| Pokémon Essentials **v21.1** (vanilla) | [`PE21.1.Maker.Studio.zip`](https://github.com/Toskan4134/maker-studio/releases/download/integrations-v1.12.2/PE21.Maker.Studio.v1.12.2.zip) |
| Pokémon Essentials **v20.1** (vanilla) | [`PE20.1.Maker.Studio.zip`](https://github.com/Toskan4134/maker-studio/releases/download/integrations-v1.12.2/PE20.Maker.Studio.v1.12.2.zip) |
| Pokémon Essentials **v19.1** (vanilla) | [`PE19.1.Maker.Studio.zip`](https://github.com/Toskan4134/maker-studio/releases/download/integrations-v1.12.2/PE19.Maker.Studio.v1.12.2.zip) |
| Pokémon Essentials **v17.1** (vanilla) | [`PE17.1.Maker.Studio.zip`](https://github.com/Toskan4134/maker-studio/releases/download/integrations-v1.12.2/PE17.Maker.Studio.v1.12.2.zip) |
| La Base de Sky **1.1.x** | [`LBDS1.1.0.Maker.Studio.zip`](https://github.com/Toskan4134/maker-studio/releases/download/integrations-v1.12.2/LBDS1.1.Maker.Studio.v1.12.2.zip) |
| La Base de Sky **1.2.x** | [`LBDS1.2.0.Maker.Studio.zip`](https://github.com/Toskan4134/maker-studio/releases/download/integrations-v1.12.2/LBDS1.2.Maker.Studio.v1.12.2.zip) |
| La Base de Sky **1.3.x** | [`LBDS1.3.Maker.Studio.zip`](https://github.com/Toskan4134/maker-studio/releases/download/integrations-v1.12.2/LBDS1.3.Maker.Studio.v1.12.2.zip) |
| Pokémon Essentials **BES v5** | [`BES5.Maker.Studio.zip`](https://github.com/Toskan4134/maker-studio/releases/download/integrations-v1.12.2/BES5.Maker.Studio.v1.12.2.zip) |

> **Pokémon Essentials v22 and La Base de Sky 1.3.x** need Maker Studio 1.11.0 or later.

> **Note on v19.1, v17.1 and BES v5:** these engines' older tile renderers mean per-tile passage/priority/terrain overrides on a plain (non-extended) tile don't affect in-game collision. Extended layers, extra autotiles, and cross-tileset tiles all work normally.

Then:

1. Unzip the download.
2. Copy the **`MakerStudio`** folder from inside it into your game's **`Plugins/`** directory, so the final path is `<your game>/Plugins/MakerStudio/`. Don't rename the folder — the editor reads project mods from `Plugins/MakerStudio/003_Editor/Mods/`. Its other project files (config, stats, presets) live in `.maker-studio/` at the game root.
3. **BES v5 and Essentials v17.1 only:** those engines have no `Plugins/` auto-loader, so instead of copying a folder you paste a single merged `.rb` into the RPG Maker XP Script Editor (in the slot above `Main`) — follow the `README.md` inside the zip.

Each zip also ships its own `README.md` with engine-specific notes, in case anything differs on your setup.

To check it worked: start your game in **Debug mode**, open the Debug menu (F9), and look for **Maker Studio…** — from there you can launch the editor directly (if the app isn't installed yet, that menu shows the download link).

### Keeping the plugin up to date

To change an installed folder integration, open **Help → Check Game Integration…**, select the new build, and click **Replace**. The editor preserves `003_Editor/`.

After upgrading La Base de Sky from 1.2.x to 1.3.x, close the game and select `[LBDS1.3] Maker Studio`. For manual installation, use `LBDS1.3.Maker.Studio.v<version>.zip` from the integrations release.

The plugin ships alongside the editor, so a project can end up running an older one than the app — usually after you update the editor and forget to re-copy the folder. Symptoms are subtle: the game renders something differently from the editor, or a fix you read about in the changelog doesn't apply in-game.

The editor checks the integration when you open a project. If it is older than the app, it offers three choices:

- **Update Now** — downloads the matching integration and replaces the plugin files for you. Your `003_Editor/` folder (project mods and the portable editor if you keep one there) is left untouched. Restart the game afterwards.
- **Download Manually** — opens the release page so you can copy the folder in yourself.
- **Later** — dismisses it for this project until the next editor update.

You can run the check any time from **Help → Check Game Integration…**, which also tells you which build the project has (`PE21`, `LBDS1.2`, …) and its version next to the newest one available.

**BES v5 and v17.1 projects are covered too.** Those builds are one pasted script rather than a folder, so they carry their version as a comment in the script itself. The editor finds it in `Data/Scripts/` or `Scripts.rxdata` and, on **Update Now**, replaces that single script in place — no other script is touched, and the script bank is backed up first.

If the editor finds no integration at all, it says so once per project and offers to install one (see [Step 2](#step-2--install-the-game-side-plugin)) — the editor works fine without one, but your game will ignore extended layers, shadows, extra autotiles and per-tile effects.

One caveat for existing projects: integrations installed before this check existed carry no version marker. A folder plugin is still recognised — the editor works out which build it is from the plugin's own files and shows it as *(detected)* — but a *pasted* script reads as "not installed" until you paste the current one over it once.

## Launching

Run the editor executable. On first launch you will see a welcome screen prompting you to select a game folder. Click **Open Game Folder** and navigate to your RPG Maker XP project root (the folder containing `Data/MapInfos.rxdata`).

[![Welcome screen with the Open Game Folder button.](../docs-site/public/guide-media/welcome-en.webp)](../docs-site/public/guide-media/welcome-en.webp)

The editor remembers your last-opened project, so subsequent launches go straight to the map tree.

## Editing a project with other people

**File → Live Share (beta)** opens a session where several people edit the same project in real time. Starting a session needs a [Supporter license](supporter.md); anyone with the session code can join for free. Everyone needs the same project open, for example a clone of the same Git repository. See [Live Share](live-share.md).

## Using Maker Studio with an MCP client

In **Help → Settings → Supporter → MCP server**, copy a setup command for Codex or Claude Code, or copy the JSON configuration for another local client. This feature requires MCP access in your [Supporter license](supporter.md).

When working with the MCP, `edit_map` applies and saves by default. Use `mode: "preview"` to review the changes first. If the map already has unsaved changes, use `includeUnsaved: true` only when you want to save them together.

The MCP can edit every part of an event, one page, field or command at a time, and work on any map version as well as the base map. It can also change a map's tileset, music, panorama and battleback.

Run `validate_project` to audit saved maps and versions for broken transfers and missing local assets. Request `includeDependencies: true` for project-relative asset paths. The simulator accepts starting switch and variable values and can check the final state of a scenario.

In active-project mode, the MCP follows the focused Maker Studio window. Use `project_session` with `action: "list"` to see open projects, then `action: "select"` with the listed `path` to keep working on that project in the background. Use `action: "followFocus"` to switch back automatically.

For a closed project, the MCP can rename or move maps, edit tile properties, update existing map versions, and edit supported database records and compressed script sections. With the editor open, it can select a map tab, adjust its tile layers, control the game process and run a short simulator scenario. Git writes and local integration installation require a separate confirmation call.

Use an existing `MakerStudioTransfer` directory at the project root to transfer maps or assets, archive a resource or export a ZIP of selected files. Map imports preserve IDs used by the source map, so check its tileset, event destinations and assets in the destination project.

## Opening a Map

The Map Tree panel on the left shows every map in your project, organized in the same hierarchy you set up in RPG Maker XP. Double-click any map to open it in a new editor tab. Maps with a dot indicator next to their name have unsaved changes.

When you open a project, a "Loading project..." card appears in the map editor area listing each load step (maps, tilesets, system data, and opening the first map). The rest of the layout stays visible around it, and the card disappears once the first map is ready to edit. Each map loads its tileset graphics when you open it, so projects open quickly and use less memory.

## Navigation

Moving around the canvas is straightforward:

- **Pan**: Hold Space and drag, or middle-click and drag, or Shift and drag.
- **Zoom**: Ctrl + scroll wheel, or use the + / - buttons in the toolbar. Zoom ranges from 5% to 400% — the low end lets you see a large map in full at once.
- **Status Bar**: Shows your cursor coordinates (X, Y) along the bottom edge of the window.

## Saving

Press Ctrl+S to save the current map. Changes are written directly to the corresponding `.rxdata` file. Every save first backs up the previous file into `Data/map-backups/` (the newest 10 backups per file are kept), so you can always revert if something goes wrong, and writes are crash-safe — a crash or power loss mid-save can never leave a half-written file. Unsaved work is also autosaved in the background every few minutes; see [Map Management → Autosave and Crash Recovery](map-management.md#autosave-and-crash-recovery).

## Crash Reports and Logs

If a rendering error crashes the editor interface, Maker Studio shows the error summary and full details, with buttons to copy the error or reload the interface. Other uncaught errors remain visible as error notifications.

Maker Studio writes a session log to `%APPDATA%/maker-studio/logs/` on Windows (the app's configuration directory on macOS and Linux). Each run creates a `log-YYYYMMDD-HHMMSS-PID.txt` file containing startup and shutdown, project and resource loading, map and tileset edits, map exports, script-file actions, mod loading, and errors. Edited event-script text is not included. If Maker Studio exits unexpectedly, the next launch shows the saved report.

## Credits

Thanks to **DPertierra** and **ZikSanchez** for contributing to Maker Studio's development.
