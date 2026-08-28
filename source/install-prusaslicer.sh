#!/usr/bin/env bash
set -euo pipefail

flatpakref="${1:-/home/a/Downloads/com.prusa3d.PrusaSlicer.flatpakref}"

if [[ ! -f "$flatpakref" ]]; then
    printf 'Flatpak reference file not found: %s\n' "$flatpakref" >&2
    printf 'Usage: %s [/path/to/com.prusa3d.PrusaSlicer.flatpakref]\n' "$0" >&2
    exit 1
fi

sudo apt-get update
sudo apt-get install -y flatpak gnome-software-plugin-flatpak
sudo flatpak remote-add --if-not-exists flathub https://dl.flathub.org/repo/flathub.flatpakrepo
flatpak install --user "$flatpakref"

printf '\nPrusaSlicer installation complete. Launch it with:\n'
printf '  flatpak run com.prusa3d.PrusaSlicer\n'
