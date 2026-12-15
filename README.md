# Wii Emulator Codespace

This repository provides a GitHub Codespaces environment for the Linux desktop version of **Dolphin Emulator**. The desktop is served through a browser using noVNC.

> This repository does not include Wii system software or game files. You must only use software you own and are authorized to use. Do not add encrypted ROMs or copyrighted BIOS dumps to this repository.

## Launch

1. Open this repository in a GitHub Codespace.
2. Wait for the dev container setup to finish.
3. Run:

   ```bash
   bash .devcontainer/start-desktop.sh
   ```

4. Open the forwarded **6080** port in your browser.
5. Use the desktop to start **Dolphin Emulator**.

The public noVNC port is suitable for temporary use only. Codespaces port visibility may expose the desktop to viewers, so keep the port private and do not store personal files in the Codespace.

## Controls

- Keyboard and mouse are forwarded through noVNC.
- Dolphin's controller configuration is available from **Options > Controller Settings**.
- Browser clipboard integration and keyboard behavior may differ from a native desktop.

## Local ROM storage

Place legally obtained games outside the repository, such as in `~/Downloads`, or mount private storage through Codespaces. Avoid committing games or encryption keys to Git.

## Included configuration

- Ubuntu 24.04 development container
- XFCE desktop
- Xvfb virtual display
- noVNC and websockify
- Dolphin Emulator installed through Ubuntu packages when available

## Rebuild

From the Codespaces command palette, run **Codespaces: Rebuild Container** after changing files under `.devcontainer/`.
