# Live Share (beta)

Live Share lets several people edit the same project at the same time. You see each other's map edits as they happen, where each person is pointing on the map, and the files they save. Starting a session needs a [Supporter license](supporter.md); anyone with the session code can join for free.

Live Share is in **beta**: it works, but expect rough edges, and keep your project in Git so you can always go back.

## Before you start

Everyone must use **the same version of Maker Studio**. Joining a session from another version stops with a message asking you to update.

Everyone must have **the same project** open on their own computer. Live Share keeps copies in step; it does not download the whole project. The easiest way to get identical copies is a Git repository that everyone clones and pulls before the session (see [Git Integration](git.md)). Graphics, audio and other files outside the map data must already match.

Nobody gets in with the code alone: the host lets each person in. Admit only people you trust. Everyone in the session can change the project's data and scripts, and those changes are written to every participant's computer.

## Start a session

1. Open the project.
2. Open **File → Live Share**, or select the **Live Share** button (two people) in the Maker Studio title bar. If you hid the title bar under **Settings → Window**, use the menu.
3. Enter **Your name**. Other participants see it next to your cursor and in the list. Maker Studio remembers it for the next session.
4. Select **Start session**.

The dialog shows the **Session code**, hidden as dots so it does not leak on a shared screen or a stream. Select the eye button to show it, or the copy button to copy it without showing it, and send it to the people you want to invite. While the session runs, the title bar button shows a dot: green when connected, yellow while connecting and red if the connection failed.

When someone uses the code, they appear under **Waiting to join** in the dialog, and a notice with **Review** appears if the dialog is closed. Select **Admit** to let them in or **Deny** to turn them away. To remove someone later, select **Kick** next to their name under **Participants**, then confirm. **Ban** also removes them after you confirm, and refuses new connections from their network until the session ends; it is available for waiting guests too. Ending the session and starting a new one clears all bans.

**Start session** is disabled without a Supporter license; the free trial does not include it. The dialog links to the store instead.

## Join a session

1. Open your copy of the same project, and save or discard any unsaved maps: joining replaces open maps with the host's copies, so Maker Studio refuses to join while you have unsaved changes.
2. Open **File → Live Share** or the title bar button, and enter **Your name**.
3. Paste the code under **Join a session** and select **Join** (or press **Enter**). The code is not case-sensitive.
4. Wait until the host lets you in. The dialog shows **Waiting for the host to let you in…**; select **Cancel** to give up.

When you join, Maker Studio compares your map and data files (`Data/*.rxdata`) and the shared project settings with the host's. If they differ, **Take the host's files?** tells you how many files will be replaced with the host's copies and how many will be deleted because the host does not have them. Select **Join** only if you opened the same project; the files are overwritten on disk. If you cancel, you leave the session and nothing changes.

After joining, every map you open shows the host's current version of it, including edits the host has not saved yet.

## Working together

- **Participants** lists everyone in the session. The host is marked **Host** and you are marked **You**.
- **Cursors**: the cell another participant points at is outlined in their colour, with their name above it, when they are on the same map as you. It updates up to twice a second and disappears while their Maker Studio window is in the background.
- **Follow**: select **Follow** next to a participant to open the map they are working on and keep your view on theirs. Scroll, zoom or pan your own view to stop following, or select **Unfollow**.

### What syncs live and what syncs on save

| Change | When others see it |
| --- | --- |
| Map edits: tiles, events, layers, shadows, map size and anything else you can undo | When you finish the action. A stroke appears when you release the mouse, not while you drag. |
| A map's battleback and panorama settings | Right away |
| Undo and redo | Right away. **Ctrl+Z** undoes only your own changes. |
| Saving a map | Its file is written on every computer, and the map is marked as saved for everyone. Edits made after the save stay unsaved. |
| Database, scripts, tilesets, the map list and project settings | When they are saved |
| Images in `Graphics/`, audio in `Audio/` and plugins in `Plugins/` | When the file is written, by Maker Studio or another program |
| Project mods | When saved, after you agree. Mods run code on your computer when the project opens, so Maker Studio asks before installing each mod someone shares. Select **Install** or **Don't install**; tick **Don't ask again this session** to apply that answer to every other mod until you leave. Installed mods run the next time you open the project. |

If a computer falls out of step (for example after a discard, a crash or a lost connection), Maker Studio notices within a minute at most, usually within seconds, and brings it back to the host's copy. The host's version always wins.

A change from another participant marks the map as unsaved on your computer too, and opens it as a tab if it was not open, so you are asked about it before closing. Anyone can save; the saved file reaches everyone.

Live Share shares data, scripts and plugins (`.rxdata`, `.rb`, `.txt`, `.md`, `.json`, `.js`, `.css`), images (`.png`, `.jpg`, `.jpeg`, `.bmp`, `.gif`) and audio (`.ogg`, `.wav`, `.mp3`, `.mid`, `.midi`) in `Data/`, `Graphics/`, `Audio/`, `Plugins/` and `.maker-studio/`. Project mods in `Plugins/MakerStudio/003_Editor/Mods/` are shared too, after you agree. It never sends programs (`.exe`, `.dll`…), fonts or files from other folders, and files over 8 MB only show a notice to copy them by hand. When you join, and regularly during the session, all these files are compared with the host's, so a missing or different file is fixed automatically. Each computer keeps its own personal stats (`local.json`) and the game executable chosen in the project settings.

## Leave or end the session

- A participant selects **Leave session** in the Live Share dialog.
- The host selects **End session**, which ends it for everyone. Closing Maker Studio or the project as host also ends it.
- Opening another project leaves the session.

If the connection drops, you leave the session. Join again with the same code while the host is still in it; the host has to let you in again.

## Limits

- Up to 8 people can be in one session.
- Undo history is per person. If two people change the same cell, the last change wins.
- Live edits to a [map version](map-versions.md) appear only for people viewing that same version of the map.
- Files larger than 8 MB are not sent. Maker Studio shows a notice; copy the file by hand and reopen the project.
- A changed fog, panorama or battleback image cannot be reloaded during the session. Maker Studio asks you to reopen the project to see it.
- Starting many sessions, or trying many codes, in a short time is limited. Wait a minute and try again.
- If Maker Studio cannot reach its server, your provider may block Cloudflare, as some Spanish providers do during football matches; [Cloudflare WARP](https://one.one.one.one/) (free) gets around it. The same applies to activating a license.
- Session data passes through the Maker Studio server over an encrypted connection. The server forwards it without storing it, but it is not end-to-end encrypted.
