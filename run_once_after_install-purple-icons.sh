#!/bin/bash

# Install Yaru purple icons for GTK apps (runs once per machine), then apply
# them through the theme-set hook, which also keeps them after every
# theme change.
yay -S --noconfirm --needed yaru-icon-theme

bash "$HOME/.config/omarchy/hooks/theme-set.d/purple-icons.hook"
