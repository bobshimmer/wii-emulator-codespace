#!/usr/bin/env bash
set -euo pipefail

DISPLAY_NUM="${DISPLAY_NUM:-1}"
export DISPLAY=":${DISPLAY_NUM}"

if ! pgrep -f "Xvfb :${DISPLAY_NUM}" >/dev/null; then
  Xvfb "${DISPLAY}" -screen 0 1280x720x24 -nolisten tcp >/tmp/xvfb.log 2>&1 &
fi

if ! pgrep -f "startxfce4" >/dev/null; then
  startxfce4 >/tmp/xfce.log 2>&1 &
fi

if ! pgrep -f "x11vnc.*:${DISPLAY}" >/dev/null; then
  x11vnc -display "${DISPLAY}" -forever -shared -nopw -listen 0.0.0.0 -xkb -rfbport 5900 >/tmp/x11vnc.log 2>&1 &
fi

if ! pgrep -f "websockify.*6080" >/dev/null; then
  websockify --web=/usr/share/novnc 6080 localhost:5900 >/tmp/novnc.log 2>&1 &
fi

sleep 2
echo "Desktop is available on port 6080. Open it using Codespaces' Ports panel."

if command -v dolphin-emu >/dev/null; then
  dolphin-emu >/tmp/dolphin.log 2>&1 &
else
  echo "dolphin-emu is not installed. Run: sudo apt-get install dolphin-emu"
fi

wait
