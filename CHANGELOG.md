# Changelog — kiro-hyprland-dms

All notable changes to this config package are documented here.
Format: one entry per date (`YYYY.MM.DD`), newest first.

## 2027.01.02

### The terminal has a margin

- **What Changed:** for a new user the terminal (Alacritty) starts with room around the text. Without it, round window corners cut into the first letters.
  An Alacritty config that is already there is not changed.
- **Technical Details:** `alacritty-colours.sh` writes `[window] padding = { x = 24, y = 20 }` into the config it makes at the first login.
- **Files Modified:** `scripts/alacritty-colours.sh`, `CHANGELOG.md`

## 2026.12.28

### The first login works again with DMS 2.2

- **The first login works again with DMS 2.2.** `firstrun-wallpaper.sh` waited for a program called `qs`, which DMS 2.2 replaced with its own runtime
  (`dms qs -p …`). It gave up after 60 seconds, without a message, so a new install got no Kiro wallpaper, no colours from it and no
  screen-off after 15 minutes, and the Premium Welcome page came after 70 seconds. Both names are recognised now.
- **The screens stay on in the live session:** the 15-minute screen-off is only set on an installed system, so a slow install never goes dark.
- **Your own wallpaper stays:** on an install that missed this step, a wallpaper you chose since is kept.
- Tested on riker with a brand-new user: wallpaper and colours after 10 seconds, the Welcome page after 20 (was 70).
- **Files Modified:** `scripts/firstrun-wallpaper.sh`, `CHANGELOG.md`

### Updates now reach people who already use this edition

- **What Changed:** a new key or a fix in Kiro's Hyprland config reaches existing users with the package update, at their next login.
  Until now it reached new installs only (Super + Ctrl + Shift + V of 2026.12.26 was in `/etc/skel`, not in the user's config).
  Own changes go in the new `custom.lua`, which updates never touch.
- **Technical Details:** the user's `hyprland.lua` is now a short loader that reads the package's copy in
  `/usr/share/kiro/kiro-hyprland-dms/`, then `custom.lua`, then `appearance.lua`. The session wrapper swaps it in at login only when the
  user's file matches a version Kiro shipped (raw, or as the installer leaves it), with a backup in `.kiro-before-layered-<date>/`. An
  edited file or a link stays, with a note on how to switch. Once layered, unedited `scripts/` and `keybindings.txt` are kept current.
  `hyprland-hq-dualscreen.lua` stays a full config of its own. No split into modules: later settings win, so one `custom.lua` is enough.
- **Files Modified:** `usr/bin/kiro-hyprland-dms-session`, `usr/share/kiro-hyprland-dms/loader.lua`, `hyprland.lua`, `custom.lua`,
  `README.md`, `CLAUDE.md`, `CHANGELOG.md`; recipe `PKGBUILD`
- **Later that day:** the "new key" example in `custom.lua` used Super + F12, which can be taken already; now Super + Ctrl + Y. Goes out with the
  next build.

## 2026.12.26

### Super + Ctrl + Shift + V: Virtual Machine Tweak Tool

- **What Changed:** Super + Ctrl + Shift + V opens the Virtual Machine Tweak Tool (Erik), next to G for the Gaming Tweak Tool, the same key on every Kiro
  desktop. With Virtual Machine Tweak Tool Premium installed it opens Premium.
- **Technical Details:** the key was free here. New users get it; existing users keep their own configuration.
- **Files Modified:** `hyprland-hq-dualscreen.lua`, `hyprland.lua`, `keybindings.txt`, `CHANGELOG.md`

## 2026.12.21

### What Changed
- **Super+Ctrl+Space opens the Variety wallpaper selector**, the same key as on ohmychadwm, every X11 TWM
  and the full desktops (Erik: "should be on all wayland"). Alt+W no longer opens it: Super+Ctrl+Space is the
  only selector key now. Ctrl+Alt+W (fastfetch-tweak-tool) is unchanged.
- Both `hyprland.lua` and its dual-screen variant.

### Files Modified
- `etc/skel/.config/kiro-hyprland-dms/` dual-screen variant of `hyprland.lua`
- `etc/skel/.config/kiro-hyprland-dms/hyprland.lua`
- `etc/skel/.config/kiro-hyprland-dms/keybindings.txt`

## 2026.12.20

### What Changed
- **Super+Ctrl+Shift+G opens the Gaming Tweak Tool.** The key runs `gaming-tweak-tool`; when the paid Premium is installed the same command opens Premium. It sits next to Super+Ctrl+S (kiro-keybindings) and is listed in the keybindings cheatsheet.

### Technical Details
- Added in the same syntax as the existing `kiro-keybindings` (Super+Ctrl+S) binding, directly after it; no existing Super+Ctrl+Shift+G binding was present. Cheatsheet line: `super + ctrl + shift + g  gaming-tweak-tool (Steam, GameMode, game tweaks)`.

### Files Modified
- `etc/skel/.config/kiro-hyprland-dms/hyprland-hq-dualscreen.lua`, `etc/skel/.config/kiro-hyprland-dms/hyprland.lua`, `etc/skel/.config/kiro-hyprland-dms/keybindings.txt`

## 2026.12.08

### What Changed
- **Config folder created at login** when it is missing (a desktop installed after the user was made never got it from skel), through kiro-seed-config from kiro-system-files.
- Super+Shift+D opens the app launcher too.
- Alacritty colours: a broken import line is repaired at login.

### Technical Details
- Promoted from the testing twin kiro-hyprland-dms-nemesis (1593419): its tested files copied in, not merged, so the twin's docs and package name stay there.
- Tested on the twin on picard and riker (logins as new and existing users, break test, ATT install test 2026-12-08).

### Files Modified
- the dual-screen example config in `etc/skel/.config/kiro-hyprland-dms/`
- `etc/skel/.config/kiro-hyprland-dms/hyprland.lua`
- `etc/skel/.config/kiro-hyprland-dms/keybindings.txt`
- `etc/skel/.config/kiro-hyprland-dms/scripts/alacritty-colours.sh`
- `usr/bin/kiro-hyprland-dms-session`

## 2026.12.03

### What Changed
- CLAUDE.md no longer lists kiro-hyprland-noctura among the noctalia editions: kiro-hyprland-noctura is retired (never an official edition; packages and repos deleted).

### Technical Details
- Docs only; no package change.

### Files Modified
- `CLAUDE.md`

## 2026.12.02

### What Changed
- **DMS keeps the notifications at login; mako can no longer take them.** mako comes along through
  kiro-wayland-dotfiles and D-Bus starts it when an app sends a notification before DMS is up. mako then held
  `org.freedesktop.Notifications` for the whole session: toasts in mako's style and an empty notification centre
  (riker, 2026-12-01: 5 of 9 fresh DMS logins, through kiro-news). A `mako.service` drop-in now refuses mako while
  this edition runs, like the Impasto and Caelestia editions. Other editions on the same machine keep mako.

### Technical Details
- `usr/lib/systemd/user/mako.service.d/kiro-hyprland-dms.conf`: `ExecCondition` with `pgrep -f
  "[k]iro-hyprland-dms/hyprland[.]lua"`: the session wrapper starts Hyprland with that config. The `[k]` and `[.]`
  stop pgrep from matching the `sh -c` line itself (a plain pattern always matched and refused mako in every session);
  no backslash, since systemd parses escapes in Exec lines.
- Tested on riker (Hyprland DMS SSD, 2026-12-02) with fresh users per session: inside each session the condition of
  the own edition refuses mako (exit 1) and the other edition's allows it (exit 0); `systemctl --user start
  mako.service` leaves mako stopped and `qs` keeps the name.

### Files Modified
- `usr/lib/systemd/user/mako.service.d/kiro-hyprland-dms.conf` (new)

## 2026.12.01

### What Changed
- **The bar no longer vanishes for ~3 s at the first login.** The first-run script switched DMS from its purple
  default to the Dynamic theme with `dms restart`, which emptied the bar and left a polkit prompt in that window
  without an agent (one kiro-audit FAIL on msi, 2026-11-03). DMS's start line now writes
  `{"currentThemeName": "dynamic"}` to `~/.config/dms/settings.json` when that file does not exist yet, so DMS starts
  on the Dynamic theme and no restart is needed.

### Technical Details
- Proven on riker (Hyprland DMS v26.12.01 install, fresh users, autologin): unpatched, DMS was restarted 14 s after
  login (`dms run -d --daemon-child`, started 16:39:04 after login 16:38:50); patched, the original `dms run` and `qs`
  from 16:44:32 kept running, theme dynamic, all three first-run stamps at 16:44:42, screenshot: Kiro wallpaper with
  the bar already in its colours, 0 failed units.
- DMS 2.1.2 (`Common/SettingsData.qml` + `settings/SettingsStore.js`): `migrateToVersion()` returns null for a file
  without `configVersion` ("hand-written … files carry no version and are authored against the current format") and
  `parse()` assigns the spec default to every missing key, so a one-key file is a complete settings file. DMS rewrites
  it at its first save (riker: 8 keys, `configVersion` 42). The old "no seed" rule was about a skel copy; this is a
  runtime seed of a file that does not exist yet, so existing settings are never touched.
- `firstrun-wallpaper.sh` is unchanged: `dynamic_theme()` finds "dynamic" and stamps without a restart; when the seed
  could not land (a future DMS renames the key) it still falls back to the old switch + restart.

### Files Modified
- `etc/skel/.config/kiro-hyprland-dms/hyprland.lua` (the `dms run` on_start line)
- `CLAUDE.md`, `CHANGELOG.md`

## 2026.11.15

### What Changed
- The screen now turns off after 15 minutes idle, like XFCE. DankMaterialShell ships every idle timeout at 0
  (never), so the screen stayed on for hours. The idle lock stays off; pick one in DMS Settings → Power if wanted.

### Technical Details
- `scripts/firstrun-wallpaper.sh`: new `screen_off()` step with its own stamp (`.firstrun-screen-off-done`). It waits
  until `dms ipc call settings get acMonitorTimeout` answers a number, then sets `acMonitorTimeout` and
  `batteryMonitorTimeout` to 900 only where they are still 0, so a timeout the user picked stays. Over IPC, not a
  seeded `settings.json`, per this repo's rule. DMS reads the value live (IdleService binds it), no restart needed.
- Proven on riker (Hyprland DMS): IPC set saves to `~/.config/dms/settings.json`; at 60 s both monitors went off
  (`dpmsStatus` false); the script took 0/0 to 900/900 and wrote the stamp; a second run left a user's 600 alone.
- Reaches new installs only (the script is copied from `/etc/skel`); existing installs get it with `skell`.
  Same change in kiro-niri-dms.

### Files Modified
- `etc/skel/.config/kiro-hyprland-dms/scripts/firstrun-wallpaper.sh`
- `CLAUDE.md`

## 2026.11.14

### What Changed
- First login now really switches DankMaterialShell to its wallpaper (Dynamic) theme. The old step never worked:
  every install stayed on DMS's purple default, so the bar and apps never followed the wallpaper.

### Technical Details
- `scripts/firstrun-wallpaper.sh`: DMS saves a setting a moment after `dms ipc call settings set`, and the step ran
  `dms restart` right away, which lost it (proven A/B on picard: restart at once = purple twice, after 2 s = Dynamic).
  It now waits 2 s, restarts, and stamps only when DMS reports `dynamic`; otherwise it retries at the next login,
  3 times at most (`.firstrun-dynamic-theme-tries`). New stamp `.firstrun-dynamic-theme-v2-done`. `theme_name()`
  only accepts a quoted answer: right after a start DMS says "No running instances", then "Target not found".
- Reaches new installs only: the script is copied from `/etc/skel` into the user's home. Tested on picard
  (hyprland-dms): purple -> dynamic in ~6 s, saved, second run is a no-op, bar stays up.

### Files Modified
- etc/skel/.config/kiro-hyprland-dms/scripts/firstrun-wallpaper.sh, CHANGELOG.md

## 2026.11.03

### What Changed
- Ctrl+Alt+H runs `kiro-premium-hint hyprland` (kiro-wayland-dotfiles) instead of an inline `sh -c` with an English
  notify-send. The notification about the premium app is now translated in 13 languages.

### Technical Details
- Same behaviour: the premium app opens when it is installed; otherwise the notification shows with its
  "Get KiroTux" button. The text and logic live once in kiro-wayland-dotfiles, which this edition depends on.

### Files Modified
- etc/skel/.config/kiro-hyprland-dms/hyprland.lua, hyprland-hq-dualscreen.lua

## 2026.10.24

### What Changed
- **Hyprland now starts through `start-hyprland`.** The session wrapper ran Hyprland directly under uwsm, so Hyprland 0.56 logged "launched without start-hyprland" and had no watchdog. `start-hyprland` runs Hyprland with `--watchdog-fd`, so a crashed or hung compositor can be recovered. Reaches every install with the package update; nothing to do in `~/.config`. Tested on the RTX 2060 test box with a fresh KiroTux Hyprland DMS install: 4 fast logout/login rounds, every time with working portals (ScreenCast, FileChooser) and DMS up.
- **New keybindings from ohmychadwm, where the key was free:** Super+Shift+F file manager, Super+Shift+B browser, Super+Shift+M Spotify, Super+Ctrl+Shift+A AI agent (`claude` in the terminal), Super+Ctrl+A volume control, Super+Ctrl+L lock screen (DMS) and Alt+volume keys for 1% steps (DMS audio IPC, so the OSD shows). Super+K (focus up), Super+Shift+N (notification center) and the mic-mute key (DMS) were already in use and stay as they are. New installs only (skel). Existing users: copy the new `bind(...)` lines from `/etc/skel/.config/kiro-hyprland-dms/hyprland.lua` into `~/.config/kiro-hyprland-dms/hyprland.lua`.

### Technical Details
- `exec uwsm start -- Hyprland --config …` → `exec uwsm start -e -D Hyprland -- start-hyprland -- --config …`. `start-hyprland` passes everything after `--` to Hyprland and adds `--watchdog-fd`.
- `-e -D Hyprland` keeps `XDG_CURRENT_DESKTOP=Hyprland`, so xdg-desktop-portal still picks the Hyprland backend.
- The uwsm unit is now `wayland-wm@start\x2dhyprland.service` instead of `wayland-wm@Hyprland.service`; nothing in this package refers to the old name.
- Keybindings: each new bind sits next to its sibling (Super+Shift+F after Super+Shift+Return, …), uses the edition's own `files`/`browser`/`editor`/`term`/lock variables, and was added only where the chord was free (no existing bind changed). `keybindings.txt` updated in the same commit; duplicate-chord scan clean. Loaded on the RTX 2060 test box: no config errors, all 8 binds live in `hyprctl binds`.

### Files Modified
- `usr/bin/kiro-hyprland-dms-session`
- `etc/skel/.config/kiro-hyprland-dms/hyprland.lua`
- the dual-screen example config in `etc/skel/.config/kiro-hyprland-dms/`
- `etc/skel/.config/kiro-hyprland-dms/keybindings.txt`
- `CHANGELOG.md`

## 2026.10.23

### What Changed
- **Alacritty follows the wallpaper's colours.** DMS already wrote a terminal palette (`~/.config/alacritty/dank-theme.toml`) on every wallpaper change, but nothing imported it, so Alacritty kept its built-in colours. A login helper now gives users who have no `alacritty.toml` a small one that imports it. Every wallpaper change (Variety's Alt+N/P/T, or the DMS picker) recolours open terminals. New installs only (skel); existing users can run `/etc/skel/.config/kiro-hyprland-dms/scripts/alacritty-colours.sh` once. Terminals opened before that keep their colours until reopened. An existing `alacritty.toml` (yours or kiro-dot-files') is never edited.
- **Keyboard layout switch moves to both Ctrl keys; Alt+Shift+N/P/T/F change the wallpaper.** With two layouts (for example `us,be`), Alt+Shift switched the layout the moment both keys were down. Alt+Shift+N then switched the layout and changed the wallpaper too, because xkb took the Shift and Hyprland saw Alt+N. The layout switch is now left Ctrl + right Ctrl, as on kiro-wayfire. Alt+Shift+N/P/T/F run the same Variety commands as Alt+N/P/T/F, so the keys match the editions where Alt+Shift+N recolours. Here DMS re-themes from every wallpaper anyway. New installs only. Existing users: change `grp:alt_shift_toggle` to `grp:ctrls_toggle` in `~/.config/kiro-hyprland-dms/hyprland.lua` and copy the four `ALT + SHIFT` binds from `/etc/skel`.
- **The desktop follows the wallpaper's colours from the first login.** DMS started on its fixed purple theme, so the bar, apps and terminal kept the same colours whatever the wallpaper. The first-login script now switches DMS to its wallpaper (dynamic) theme once, right after it sets the Kiro wallpaper. Existing installs get it once at their next login, but only when DMS is still on that untouched default; a theme you picked stays, and later choices are never changed.

### Technical Details
- New `scripts/alacritty-colours.sh` (POSIX sh, like `firstrun-wallpaper.sh`), started with `on_start` after the first-run wallpaper script. It exits when `~/.config/alacritty/alacritty.toml` exists; otherwise it writes `[general] import = ["~/.config/alacritty/dank-theme.toml"]`. Alacritty watches imported files, so no reload is needed. No pywal: DMS's matugen makes the palette, about 1s after Variety hands DMS the wallpaper (measured on picard). Tested on picard with a live terminal and Alt+N.
- Not shipped as `/etc/skel/.config/alacritty/alacritty.toml`: kiro-dot-files owns that path, so a second package shipping it would be a pacman file conflict.
- `kb_options = "grp:ctrls_toggle,compose:caps"` in both hyprland.lua files. Tested on picard with `us,be` and real key presses: Ctrl+Ctrl switches layouts, Alt+Shift+N changes the wallpaper and keeps the layout. With `grp:ctrls_toggle` and no Alt+Shift binds, Alt+Shift+N did nothing (Hyprland got the real chord), so the binds are needed. The dual-screen config's Super+Alt+Shift workspace keys no longer meet the layout switch either. keybindings.txt lists the new keys.
- `scripts/firstrun-wallpaper.sh`: two steps, each with its own stamp. The wallpaper step is unchanged (`.firstrun-wallpaper-done`). The new theme step (`.firstrun-dynamic-theme-done`) waits until `dms ipc call settings get currentThemeName` answers, runs `settings set currentThemeName dynamic` + `dms restart` only when the answer is `"purple"`, then writes its stamp; no answer means no stamp, so it retries at the next login. Its own stamp is what lets existing installs (wallpaper stamp already written) get it. Tested on riker: purple → dynamic with the wallpaper left alone, blue stays blue, both stamps → exits in 1ms. Tested on picard (kiro-niri-dms): setting the theme over IPC changes nothing until DMS restarts, even when the wallpaper is set again. With the restart the palette follows every Variety wallpaper. The script took 5s from purple to dynamic.

### Files Modified
- `etc/skel/.config/kiro-hyprland-dms/scripts/alacritty-colours.sh` (new)
- `etc/skel/.config/kiro-hyprland-dms/hyprland.lua`, `etc/skel/.config/kiro-hyprland-dms/hyprland-hq-dualscreen.lua`
- `etc/skel/.config/kiro-hyprland-dms/keybindings.txt`
- `etc/skel/.config/kiro-hyprland-dms/scripts/firstrun-wallpaper.sh`

## 2026.10.10

### What Changed
- Source repo moved from `~/KIROTUX/kiro-hyprland-dms` to `~/KIRO/kiro-hyprland-dms` and its recipe to `~/KIRO-PKG-BUILD-APPS/kiro-hyprland-dms`: ATT installs it from nemesis_repo, so it is a Kiro package, not KiroTux-only. Paths and links in the docs follow. The package itself is unchanged.

### Files Modified
- `CLAUDE.md`, `CHANGELOG.md`

## 2026.10.09

### What Changed
- **Cursor size is 24 everywhere.** `hyprland.lua` set `XCURSOR_SIZE`/`HYPRCURSOR_SIZE` to 12, while the GTK settings files, the dconf defaults (`kiro-wayland-dotfiles`) and DMS all use 24. Apps and the compositor drew the cursor at different sizes. Both now say 24.
- **The Ctrl+Alt+H notification now says where to get the premium app.** When `kirotux-hyprland-premium` isn't
  installed (free Kiro users), the "Get Kirotux Hyprland Premium" notification has a **Get KiroTux** button that
  opens https://kiroproject.be/kirotux.html. Before, it said the app comes with the KiroTux ISOs but gave no link.

### Technical Details
- Changed in `hyprland.lua` and `hyprland-hq-dualscreen.lua` (the `/usr/share/kiro/kiro-hyprland-dms` golden copy is built from them). Existing installs keep their `~/.config` copy with 12 until the user changes it; no `~/.config` overwrite.
- `notify-send -A get="Get KiroTux"` waits for the user and prints `get` when the button is clicked; the shell
  then `exec`s `xdg-open` on the page. Closing the notification prints nothing, so nothing opens. Links to the
  website, not the Ko-fi product, so the page explains KiroTux first and the bind survives a Ko-fi link change.
- Same edit in both configs. The other Hyprland editions (kiro-hyprland, -noctalia, -noctura) keep the old line
  for now: only DMS ships as a KiroTux ISO today.

### Files Modified
- `etc/skel/.config/kiro-hyprland-dms/hyprland.lua`
- the dual-screen example config in `etc/skel/.config/kiro-hyprland-dms/`
- `CHANGELOG.md`

## 2026.10.08

### What Changed
- The session now runs `kiro-kvantum-default` at start (from kiro-wayland-dotfiles 2026.10.08): Qt apps get the
  KvGnomeDark Kvantum theme, matching adw-gtk3-dark, unless the user picked an installed theme. Before, the
  shipped ArcDark config pointed at a theme this ISO doesn't carry, so Qt apps used Kvantum's built-in look.
- The comment above `QT_QPA_PLATFORMTHEME=gtk3` no longer says `/etc/environment` sets
  `QT_QPA_PLATFORMTHEME=qt5ct` — KIROTUX's `/etc/environment` holds only `EDITOR`. It now explains that Qt6
  needs a platform theme for the tray icons and that the session sets it because nothing else does.
  Comment only; the environment variables are unchanged.

### Files Modified
- etc/skel/.config/kiro-hyprland-dms/hyprland.lua
- etc/skel/.config/kiro-hyprland-dms/hyprland-hq-dualscreen.lua

## 2026.10.05

### What Changed
- DMS's startup output is now saved to `$XDG_RUNTIME_DIR/dms-start.log`. On a QEMU live-ISO login the bar was
  missing: `dms run` started from `hyprland.start` left no process and no trace, while the same command run
  later in the session started DMS normally. The log should show why it exits at startup.
- **Fixed the missing bar at first login** (found with that log). `dms run` sometimes exited at once with
  `FATAL extract embedded UI: chtimes .../danklinux-shell/.extract-*/...: no such file or directory`. The
  first-run wallpaper script started at the same moment and called `dms ipc` every 0.5s, and `dms ipc` unpacks
  the embedded UI itself when it isn't there yet. Two unpacks into `$XDG_RUNTIME_DIR/danklinux-shell/` at
  once made `dms run` fail. The script now waits until DMS is up before its first `dms ipc` call. Without DMS
  there was also no wallpaper and the terminal's transparency showed only black, so both are fixed with it.
  It hit the live ISO on any boot and an installed system only on its first login.
- Keybindings now follow the active keyboard layout: `resolve_binds_by_sym = true` in the `input` block. With `us,be`
  (or `be,us`), Hyprland used to read every bind as if the first layout were active, so after Alt+Shift you typed
  AZERTY but Super+letter binds stayed on their QWERTY key positions. Now Super+A is the A printed on the key in
  whichever layout is active. Workspace binds use `code:` keys (physical positions) and are unchanged. Tested on a
  QEMU install of kiro-hyprland-dms.
- Added the Variety wallpaper keybindings from kiro-hyprland: Alt+N / Alt+Right next, Alt+P / Alt+Left previous,
  Alt+T trash, Alt+F favorite, Alt+Up pause, Alt+Down resume, Alt+W selector. Variety's wallpapers now reach DMS
  (kiro-variety-config, same day), so the keys change the DMS wallpaper. Tested on the bare-metal box: all nine
  binds load and `variety --next` changes DMS's wallpaper.
- `hyprland.lua` now ends with an **appearance loader**: `pcall(require, "appearance")` loads `appearance.lua` from
  the same folder when it exists. The upcoming Kirotux Hyprland Premium app writes the user's look there (only the
  values they changed), so it never edits `hyprland.lua` itself. No file = this edition's own look, as before.
- **The keyboard layout now follows the installer.** `kb_layout` used to be hardcoded, so a user who picked German
  in Calamares still typed US/Belgian in Hyprland. `hyprland.lua` now reads `XKBLAYOUT` / `XKBVARIANT` from
  `/etc/vconsole.conf` (written by `kiro_final` from the installer's choice); without it (live ISO) the old value stays.
  Kirotux Hyprland Premium can still override it per user in `appearance.lua`.
- **Ctrl+Alt+H opens Kirotux Hyprland Premium** (theme, icons, cursor, font, window look, wallpaper, keyboard,
  presets). The key used to start `hyprland-tweak-tool`, which no ISO ships any more. This edition is used with and
  without the app: where it isn't installed, the key shows a notification "Get Kirotux Hyprland Premium … Comes with
  the KIROTUX ISOs." instead of doing nothing (only on the key press, never by itself).
- `import-gsettings.sh` (runs at every login) now keeps a **Light** choice: it went `prefer-dark` unconditionally, so
  choosing Light in the app was undone at the next login. It also copies the cursor size into gsettings.
- **Default apps follow Kirotux Hyprland Premium.** Right after the `local term/files/browser/editor` lines, before
  any key is bound, `hyprland.lua` reads `kirotux_apps.lua` (written by the app) and uses the terminal, file manager,
  browser and editor picked there. Without the file nothing changes.
- **Super+F1 opens the browser variable, Super+F2 the editor variable** (they were fixed to `firefox` / `code`), so
  they follow the chosen apps too. Ctrl+Alt+F stays Firefox, like every Ctrl+Alt+letter key.
- **The Qt style variables now come from this config**, not from `/etc/environment`: the Wayland ISOs keep only
  `EDITOR` there from now on (`GTK_THEME` and `BROWSER` caused trouble: transparent GTK 4 windows, a browser default
  that couldn't be changed). `QT_STYLE_OVERRIDE=kvantum` is set with `hl.env`, next to `QT_QPA_PLATFORMTHEME`.

### Technical Details
- The autostart `sh -c` first writes a timestamp and `WAYLAND_DISPLAY` to the log, then `exec dms run >>"$log" 2>&1`.
  The VirtualBox `LIBGL_ALWAYS_SOFTWARE` switch is unchanged.
- `firstrun-wallpaper.sh` polls `pgrep -u "$(id -u)" -x qs` every 0.5s, up to 60s, before its loop. `qs` only
  starts after `dms run` has finished unpacking, so the first `dms ipc` call finds the UI already in place.
  If `qs` never appears, the script exits without writing the stamp, so it tries again at the next login.
- Proven on the live ISO: with the unpacked UI folder moved aside, one `dms ipc call wallpaper get` created its
  own `.extract-*` folder.
- The Variety block sits between the media keys and Screenshots, in `hyprland.lua` and `hyprland-hq-dualscreen.lua`;
  no existing plain-Alt bind was taken. `keybindings.txt` gets section 6b, as in kiro-hyprland.
- Proven on a QEMU kiro-hyprland-dms install (Hyprland 0.56.2): `package.path` starts with the config folder, a
  second `hl.config` merges, every reload re-reads the file, a missing file is silent, and a broken one is reported
  while the rest of the config still loads (`pcall`). The loader must stay the last lines so the user's choices win.
- `installer_keyboard(fallback)` (Lua `io`) above `hl.config`; `kb_layout = kb_layout`, `kb_variant = kb_variant`.
  Checked against `XKBLAYOUT=be`, quoted multi-layout values with variants, an empty value and a missing file.
  On the QEMU dms install (installer: Belgian) Hyprland went from `us,be` to `be`, no config errors. Fallback here: `us,be`.
- `import-gsettings.sh`: `color-scheme` follows `gtk-application-prefer-dark-theme` in `gtk-4.0/settings.ini`
  (`false`/`0` = light, anything else or no file = dark, as before); `gtk-cursor-theme-size` → `cursor-size`.
  Both new reads are `|| true`-guarded for the script's `set -euo pipefail`. Tested on the QEMU dms install.
- Bind added after Ctrl+Alt+E (replacing the `hyprland-tweak-tool` line where it still existed): `sh -c 'command -v
  kirotux-hyprland-premium && exec kirotux-hyprland-premium; exec notify-send …'`. Tested on QEMU both ways (window
  opens; DMS shows the notification, text fits). `keybindings.txt` says it comes with the KIROTUX ISOs.
- `do local ok, apps = pcall(require, "kirotux_apps") ... end` after `local keybindings`; a missing file is silent.
  Tested on the QEMU dms install: Hyprland picked up `terminal = "alacritty", editor = "/usr/bin/subl"`, no errors.
- `hl.env("QT_STYLE_OVERRIDE", "kvantum")` after the `QT_QPA_PLATFORM` line. Tested on the QEMU dms install: a
  program started in the session gets both Qt variables from Hyprland; no config errors.

### Files Modified
- `etc/skel/.config/kiro-hyprland-dms/hyprland.lua`
- `etc/skel/.config/kiro-hyprland-dms/scripts/firstrun-wallpaper.sh`
- the dual-screen example config in `etc/skel/.config/kiro-hyprland-dms/`
- `etc/skel/.config/kiro-hyprland-dms/keybindings.txt`
- `etc/skel/.config/kiro-hyprland-dms/scripts/import-gsettings.sh`

## 2026.10.04

### What Changed
- Added the user-friendly line to the `keybindings.txt` header: it lists the default bindings, and users can edit
  it to match their own. This brings it in line with `kiro-hyprland` and `kiro-niri-dms` (2026.09.27), where a
  user had expected the file to update itself after changing a binding.
- Keybinding sweep after the DMS reference ISO was trimmed: Super+Shift+X now opens `archlinux-logout` (same as
  Super+X) instead of `kiro-powermenu`, which needed rofi and is no longer on the ISO. Super+E and Super+F2 open
  Sublime Text (`subl`) instead of VS Code. Ctrl+Alt+H (`hyprland-tweak-tool`, dropped from the ISO) is removed.
  App keys for apps the ISO doesn't ship (Brave, Chromium, Vivaldi, OBS, GIMP, Inkscape...) stay on purpose.
- btop is now transparent like the terminals. Ctrl+Alt+End and Ctrl+Shift+Escape start it as
  `alacritty --class btop`, and the opacity rule only matched the class `Alacritty`, so btop stayed fully solid.
  btop now has its own, more transparent rule: 0.80 focused / 0.75 unfocused (terminals stay at 0.90 / 0.85).
  Values picked by eye on a QEMU install with a bright wallpaper.
- The Kiro wallpaper now really shows on first login. `firstrun-wallpaper.sh` stamped itself done as soon as
  `dms ipc call wallpaper set` succeeded, but DMS's backend answers before its UI finishes the first launch,
  which then starts with an empty wallpaper, so users saw DMS's default background. The script now keeps setting
  the wallpaper until `dms ipc call wallpaper get` returns `bg/kiro.jpg` on 10 checks in a row (~5s stable), for
  up to ~90s, and only then writes the stamp. Tested on a QEMU install with DMS's first-launch marker removed:
  session start 18:22:33, Kiro wallpaper at 18:22:37, stamp at 18:22:42.
- DMS now shows its bar in VirtualBox. There, VirtualBox's GPU paths broke DMS's GPU rendering: on VBoxSVGA the
  bar was missing after login, and on VMSVGA + 3D Hyprland dropped the shell over invalid dmabuf modifiers. The
  autostart now runs DMS with `LIBGL_ALWAYS_SOFTWARE=1` (Mesa llvmpipe, OpenGL on the CPU) when
  `systemd-detect-virt` reports `oracle`; real hardware and QEMU keep GPU rendering. A first version used
  `QT_QUICK_BACKEND=software`, but Qt's software renderer left parts of the bar (launcher, workspaces) blank
  until hovered. Tested on a VirtualBox install (VBoxSVGA): complete bar after login without hovering, Kiro
  wallpaper set, and still set after skipping DMS's welcome window. Tested on QEMU: DMS starts normally.

### Technical Details
- The new line is a `#` comment, which both kiro-keybindings parsers skip. Bindings are unchanged. All 111
  `bind()` calls in `hyprland.lua` were checked against the file, and every one is documented.

### Files Modified
- `etc/skel/.config/kiro-hyprland-dms/keybindings.txt`
- `etc/skel/.config/kiro-hyprland-dms/hyprland.lua`
- `etc/skel/.config/kiro-hyprland-dms/scripts/firstrun-wallpaper.sh`

## 2026.10.03

### What Changed
- Docs now name `dms-shell` as the DMS dependency instead of `dms-shell-hyprland`. Arch `extra` folded the split package back
  into `dms-shell` (1.6.2-2) and no longer ships it; the PKGBUILD in `KIROTUX-PKG-BUILD/kiro-hyprland-dms` was fixed to match.

### Technical Details
- `extra/dms-shell` lists `dms-shell-hyprland` in `replaces=` but not in `provides=`, so pacman swaps it out on upgrade and any
  `depends` on the old name becomes unsatisfiable.

### Files Modified
- `README.md`
- `CLAUDE.md`

## 2026.09.05

### What Changed
- **Print now actually produces a screenshot you can find.** The Print / super+Print
  binds were never broken in the mechanical sense — the key arrived, the bind fired,
  slurp's overlay came up and grim ran — but the command was
  `grim -g "$(slurp)" - | wl-copy`, so the image went to the clipboard and nowhere
  else: no file, no notification, no visible result. Coming from chadwm, where Print
  writes a PNG into `~/Pictures` via scrot, that reads as a dead key. Both binds now
  call a new `scripts/screenshot.sh`, which saves a timestamped PNG in
  `~/Pictures/Screenshots`, still copies it to the clipboard, and raises a
  notification with a thumbnail and the path.

### Technical Details
- New `etc/skel/.config/kiro-hyprland-dms/scripts/screenshot.sh` — takes `region`
  (default, drag a rectangle with slurp) or `screen` (whole output). Writes
  `${XDG_PICTURES_DIR:-$HOME/Pictures}/Screenshots/<YYYY-MM-DD_HH-MM-SS>.png`, pipes
  it to `wl-copy`, then `notify-send -i "$shot"` so the toast carries a thumbnail.
- The grab is wrapped in DMS's `dms ipc call screenshot begin` / `end` handshake.
  That IPC pair is **not** a screenshot tool — the DMS source (`IpcHandler`,
  `target: "screenshot"`) only flips `PopoutManager.screenshotActive`, which pulls
  DMS's popouts off screen for the duration so a half-faded panel doesn't land in the
  shot. Only DMS's `niri` IPC target exposes real screenshot actions, which is why
  `kiro-niri-dms` can bind them directly and this edition cannot.
- The handshake is closed **before** `notify-send`, not in the trap alone: while
  `screenshotActive` is set, the suppressed popout layer swallows the very toast the
  fix exists to show. The `trap ... EXIT` remains as an idempotent safety net so a
  cancelled selection can't leave DMS with its popouts stuck hidden.
- `slurp` exits non-zero when the selection is cancelled (Esc / right-click), so
  `geometry=$(slurp) || exit 0` treats cancel as success — under `set -euo pipefail`
  it would otherwise abort as an error and write a stray zero-byte PNG.
- Note for future debugging: `hl.dsp.exec_cmd` (the keybind dispatcher) **does** run
  through a shell — pipes and `$( )` in binds are fine. Only `hl.exec_cmd` / `on_start`
  (autostart) execs argv directly and needs `sh -c`. The two are easy to conflate, and
  conflating them sends you looking for a quoting bug in the binds that isn't there.
- Verified on picard against the live session: config reloads clean, both binds
  register, `screen` mode writes a valid 1920x1080 PNG plus clipboard plus toast, and
  the cancel path exits cleanly leaving no file and DMS mode back OFF.

### Also today: moved to the shared helper
- The private `scripts/screenshot.sh` above is **deleted** again in the same day, in favour of a
  shared `/usr/bin/kiro-screenshot` now shipped by `kiro-wayland-dotfiles` — already a dependency of
  this package. A sweep found the identical clipboard-only bind in eleven more Wayland editions, so
  the logic belongs in one place rather than being fixed twelve times. The DMS `screenshot`
  `begin`/`end` handshake documented above lives on inside the shared helper, guarded by
  `command -v dms` so it is a no-op on the editions that don't run DMS.
- Both binds now call `kiro-screenshot region` / `kiro-screenshot screen`. Behaviour is unchanged.
- **Build `kiro-wayland-dotfiles` before this package**: it provides the binary these binds call.

### Files Modified
- `etc/skel/.config/kiro-hyprland-dms/hyprland.lua`
- the dual-screen example config in `etc/skel/.config/kiro-hyprland-dms/`
- `etc/skel/.config/kiro-hyprland-dms/scripts/screenshot.sh` (added, then removed for the shared helper)
- `etc/skel/.config/kiro-hyprland-dms/keybindings.txt`

## 2026.07.09

### What Changed
- **Fix broken variety tray icon on the DMS bar.** Forced `QT_QPA_PLATFORMTHEME=gtk3`
  in `hyprland.lua` so DMS's Qt6 Quickshell bar resolves SNI tray icons through the
  gsettings icon theme (Surfn). Previously the global `/etc/environment`
  `QT_QPA_PLATFORMTHEME=qt5ct` (a Qt5 plugin Qt6 can't load, no `qt6ct` installed)
  left Quickshell on the `hicolor` fallback, so app-specific tray names like
  `variety-indicator` — which live only in Surfn's `panel/` context — went blank and
  fell back to the default icon. DMS already exported `QT_QPA_PLATFORMTHEME_QT6=gtk3`,
  but Qt6 does not honour the versioned variable, so it was a no-op; the plain env now
  overrides the global for this session. Diagnosed on picard (verified with a PySide6
  probe: `qt5ct`→themeName `hicolor`, icon missing; `gtk3`→`Surfn`, icon resolves).

### What Changed (initial package)
- Initial config package: the **Hyprland + DankMaterialShell (DMS)** edition of
  the Kiro Wayland line. Sibling to `kiro-hyprland` (classic waybar stack) and
  `kiro-hyprland-noctalia` (noctalia-shell), on the same Hyprland compositor with
  DMS as the shell.

### Technical Details
- `etc/skel/.config/kiro-hyprland-dms/hyprland.lua` — Hyprland 0.55+ Lua config
  based on the classic `kiro-hyprland` edition, with the whole classic shell
  layer removed (no waybar / mako / swaybg / rofi / hypridle / hyprlock /
  nm-applet / polkit-gnome). The desktop is DMS: `dms run` starts it, shell
  functions route to `dms ipc call` (spotlight / control-center / settings /
  lock / clipboard / notifications / audio / mpris / brightness).
- Own config folder + session: `kiro-hyprland-dms-session` starts
  `uwsm start -- Hyprland --config ~/.config/kiro-hyprland-dms/hyprland.lua`;
  ships as "Kiro Hyprland Dms". A hide-upstream helper + pacman hook stamp
  `NoDisplay=true` on upstream `hyprland.desktop` / `hyprland-uwsm.desktop`.
- Wallpaper is drawn by DMS on its Quickshell background layer (namespace
  `quickshell`), which Hyprland renders behind windows natively — no swaybg and
  no niri-style backdrop rule. `hl.layer_rule` disables animations on that layer.
  First login branding via `scripts/firstrun-wallpaper.sh` (guarded, polls
  `dms ipc call wallpaper set`).
- Static Kiro focus border (Material default accent); DMS themes its own bar +
  GTK apps from the wallpaper via matugen at runtime — this edition does NOT use
  DMS's `dms setup` (`~/.config/hypr/` + `require("dms.*")`) path.

### Files Modified
- `etc/skel/.config/kiro-hyprland-dms/` (hyprland.lua, keybindings.txt, bg/kiro.jpg,
  scripts/import-gsettings.sh, scripts/firstrun-wallpaper.sh)
- `usr/bin/kiro-hyprland-dms-session`, `usr/bin/kiro-hyprland-dms-hide-upstream-session`
- `usr/share/wayland-sessions/kiro-hyprland-dms.desktop`
- `usr/share/libalpm/hooks/kiro-hyprland-dms-hide-upstream-session.hook`
- `README.md`, `CLAUDE.md`, `up.sh`, `setup.sh`, `.gitignore`, `kiro.jpg`
