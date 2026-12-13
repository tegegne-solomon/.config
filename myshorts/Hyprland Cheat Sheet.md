# Hyprland Reference

This sheet mirrors `hypr/.config/hypr/hyprland.lua`. It assumes `SUPER` is the main modifier and the configured Dvorak/QWERTY layout toggle is enabled with `SUPER + Space`.

## Launch and session

| Shortcut | Action |
| --- | --- |
| `SUPER + Return` | Open Kitty |
| `SUPER + Shift + Return` | Open Kitty running Btop |
| `SUPER + R` | Open Rofi's application launcher |
| `SUPER + B` | Open Firefox |
| `SUPER + P` | Open VS Code (`code`) |
| `SUPER + C` | Close the focused window |
| `SUPER + Shift + M` | Exit Hyprland |
| `SUPER + W` | Dismiss notifications |
| `SUPER + V` | Choose and paste from Cliphist history |
| `SUPER + Ctrl + E` | Open Thunar |
| `SUPER + Ctrl + P` | Open Pavucontrol |

## Workspaces

| Workspace | Shortcut | Default destination |
| --- | --- | --- |
| 1 | `SUPER + A` | VS Code |
| 2 | `SUPER + O` | Firefox and Chromium-family browsers |
| 3 | `SUPER + E` | Kitty |
| 4 | `SUPER + U` | Thunar, Xpad, and Files |
| 5 | `SUPER + I` | VLC |

Use `SUPER + Shift + A/O/E/U/I` to send the focused window to workspaces 1–5 respectively. Browser placement is silent, so a newly opened browser does not steal focus.

## Windows and master layout

| Shortcut | Action |
| --- | --- |
| `SUPER + L/R/U/D` | Focus left/right/up/down |
| `SUPER + Shift + L/R/U/D` | Move the focused window left/right/up/down |
| `SUPER + Alt + Left/Right` | Swap with the neighbour on that side |
| `SUPER + M` | Swap the focused window with the master |
| `SUPER + J/K` | Focus next/previous stack window |
| `SUPER + F` | Toggle fullscreen |
| `SUPER + Shift + F` | Toggle floating |
| `SUPER + Shift + P` | Toggle pseudo-tile |
| `SUPER + Left drag` | Move a window |
| `SUPER + Right drag` | Resize a window |

The layout is `master`; new windows join the stack by default. There are no configured bindings for adding or removing masters.

## Resize, special workspaces, and capture

| Shortcut | Action |
| --- | --- |
| `SUPER + Ctrl + H/L` | Decrease/increase width by 50 px |
| `SUPER + Ctrl + K/J` | Decrease/increase height by 50 px |
| `SUPER + S` | Toggle the `notes` special workspace |
| `SUPER + Shift + R` | Toggle the `read` special workspace |
| `Print` | Save a full-screen capture in `~/Pictures/screenshots/` and copy it |
| `SUPER + Print` | Select an area, save it there, and copy it |
| `SUPER + Shift + Print` | Select an area and annotate it in Swappy (temporary file) |

## Power and media

| Shortcut | Action |
| --- | --- |
| `SUPER + Shift + D/B` | Set brightness to 5% / 50% |
| `SUPER + Shift + S` | Suspend |
| `SUPER + Shift + L` | Lock with Hyprlock |
| Volume keys | Raise, lower, or mute PipeWire's default output |
| Brightness keys | Adjust display brightness by 5% |
| Media play/next/previous/stop | Control the active Playerctl player |

If a binding stops working, consult `hyprland.lua` first and then run `hyprctl binds` to see the active compositor bindings.
