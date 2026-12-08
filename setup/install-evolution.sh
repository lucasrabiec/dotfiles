#!/bin/bash

yay -S --noconfirm --needed evolution evolution-ews

# Open email links in Evolution (Omarchy defaults them to the HEY web app)
xdg-mime default org.gnome.Evolution.desktop x-scheme-handler/mailto
