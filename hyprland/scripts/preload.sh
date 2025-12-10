#!/bin/sh
# File: ~/.config/hyprland/scripts/preload.sh
# Purpose: Preload D-Bus services and Flatpak runtimes to eliminate first-launch delays

# Start portals in the background
/usr/lib/xdg-desktop-portal-hyprland &
/usr/lib/xdg-desktop-portal-gtk &

# Preload all installed Flatpak Freedesktop Platform & SDK runtimes dynamically
flatpak list --runtime --columns=application,branch | grep '^org.freedesktop.Platform' | while read runtime branch; do
    # Use /usr/bin/sh inside Flatpak sandbox
    flatpak run --command=/usr/bin/sh "${runtime}//${branch}" -c 'exit 0' &
done

