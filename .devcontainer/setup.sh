#!/usr/bin/env bash
set -euo pipefail

sudo apt-get update
sudo apt-get install -y \
  software-properties-common \
  xfce4 \
  xfce4-goodies \
  dbus-x11 \
  x11vnc \
  xvfb \
  novnc \
  websockify

sudo add-apt-repository -y universe
sudo apt-get update

if ! sudo apt-get install -y dolphin-emu; then
  echo "Dolphin is not available in the Ubuntu package repositories for this image."
  echo "Install a compatible Dolphin build manually before starting the desktop."
fi

mkdir -p ~/.dolphin-emu
chmod +x .devcontainer/start-desktop.sh
