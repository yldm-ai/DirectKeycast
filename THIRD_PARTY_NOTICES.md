# Third-party notices

DirectKeycast is released under the GNU General Public License v3.0 (see [LICENSE](LICENSE)). It acknowledges the following projects.

## KeyCastOW

- Upstream: https://github.com/brookhong/KeyCastOW
- Author: brookhong and contributors
- License: MIT License (as stated in the upstream README)
- Use: DirectKeycast is an independent rewrite inspired by KeyCastOW's keystroke overlay, tray workflow and hotkeys. KeyCastOW's code is not bundled. The upstream repository declares the MIT License in its README without a separate license file or copyright line; credit belongs to brookhong and the KeyCastOW contributors.

## msimeui

- Upstream: https://github.com/metasequoiaime/msimeui (git submodule at `third_party/msimeui`)
- Use: Win32 + Direct2D / DirectWrite GUI library with TSF text input, statically linked for the settings window, controls and SVG rendering.
- License: GNU General Public License v3.0, the same as DirectKeycast. Developed by the DirectKeycast author; the repository is archived and its code now lives in `ui/` of [MSIME-Windows](https://github.com/metasequoiaime/MSIME-Windows).

## Material Symbols

- Upstream: https://github.com/google/material-design-icons
- Author: Google
- License: Apache License 2.0
- Use: the settings sidebar icons (appearance, overlay, hotkeys, about) in `src/svg_icons.cpp` are Material Symbols paths scaled to a 12-unit grid.

## System components

Windows, Win32, Direct2D, DirectWrite, WIC and the Segoe / Cascadia fonts installed with Windows belong to Microsoft. They are used from the system and are not redistributed.
