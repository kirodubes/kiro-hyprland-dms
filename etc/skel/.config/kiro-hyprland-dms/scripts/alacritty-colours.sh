#!/bin/sh
#####################################################################
# Author    : Erik Dubois
# Website   : https://kiroproject.be
#####################################################################
#   DO NOT JUST RUN THIS. EXAMINE AND JUDGE. RUN AT YOUR OWN RISK.
#
# Purpose:
#   At login, give a user without an Alacritty config a small one that
#   imports DMS's palette (~/.config/alacritty/dank-theme.toml), so the
#   terminals follow the wallpaper's colours.
# Why:
#   DMS's matugen rewrites dank-theme.toml on every wallpaper change, but
#   Alacritty only reads it when its config imports it, and this edition
#   starts without one. Alacritty watches imported files, so open
#   terminals recolour live. An existing alacritty.toml (yours or
#   kiro-dot-files') is never edited.
#####################################################################

config="$HOME/.config/alacritty/alacritty.toml"

# A one-line import that noctalia's apply.sh extended ("a"    "b", no comma) makes alacritty refuse the whole
# file; this edition wrote that one-line list before 2026-12-05, so put the comma back.
if [ -f "$config" ] && grep -q '^import = \[.*"[[:space:]][[:space:]]*"' "$config"; then
    sed -i 's/^\(import = \[.*"\)[[:space:]][[:space:]]*"/\1, "/' "$config"
fi

[ -e "$config" ] && exit 0
mkdir -p "${config%/*}"
cat > "$config" <<'EOF'
# Created at login by kiro-hyprland-dms: the terminal takes the wallpaper's colours from DMS,
# which rewrites dank-theme.toml on every wallpaper change. Add your own settings below.
[general]
import = [
    "~/.config/alacritty/dank-theme.toml",
]

# Room around the text: without it round window corners cut into the first letters.
[window]
padding = { x = 24, y = 20 }
EOF
