#!/bin/bash

# Install Yaru purple icons for GTK apps (runs once per machine), then apply
# them through the theme-set hook, which also keeps them after every
# theme change.
# pkexec, not sudo: chezmoi may run this without a terminal for the password.
cmd=(pacman -S --noconfirm --needed yaru-icon-theme)
omarchy-shell -q omarchy.polkit expect "${cmd[*]}" "chezmoi needs to install Yaru purple icons"
pkexec "${cmd[@]}" || exit 1

bash "$HOME/.config/omarchy/hooks/theme-set.d/purple-icons.hook"
