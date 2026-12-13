# Dotfiles

Personal Linux configuration, managed as [GNU Stow](https://www.gnu.org/software/stow/) packages. A package mirrors the path at which it will be linked: user configuration lives below `$HOME`; system configuration lives below `/`.

## Contents

| Package | Destination | Purpose |
| --- | --- | --- |
| `alacritty`, `kitty` | `~/.config/` | Terminal emulators |
| `bash`, `fish`, `starship`, `system` | `$HOME` and `~/.config/` | Shells, prompt, aliases, and MIME defaults |
| `btop`, `htop` | `~/.config/` | System monitors |
| `git` | `$HOME/.gitconfig` | Git identity and defaults |
| `hypr`, `waybar` | `~/.config/` | Hyprland, idle/lock, and status bar |
| `mpd`, `ytfzf` | `~/.config/` | Music and terminal media tools |
| `keyd`, `ly` | `/etc/` | Keyboard remapping and display manager |
| `myshorts` | — | Personal reference notes; never deployed |

The configuration is written for an Arch/Wayland/Hyprland desktop. It is not a general-purpose installer: install the applications you intend to use through your distribution's package manager first.

## Install user configuration

1. Install GNU Stow.
2. Clone this repository anywhere you can write to it.
3. From the repository root, preview the links, then apply them:

```bash
stow --target "$HOME" --no --verbose=2 fish hypr waybar
./setup.sh
```

`setup.sh` stows every user-level package into `$HOME` and uses `--restow`, so links for a package are reconciled when its layout changes. It does not overwrite an existing real file; Stow reports the conflict instead. Back up or move a conflicting file yourself before rerunning the command.

To deploy or remove one package manually:

```bash
stow --target "$HOME" fish
stow --target "$HOME" --delete fish
```

## Install system configuration

`keyd` and `ly` target `/etc` and are deliberately excluded from `setup.sh`. Review their files, then deploy them from the repository root:

```bash
sudo stow --target / --restow keyd ly
```

If Stow reports a conflict, inspect the destination first. Remove only an old symlink that points to this repository; do not blindly delete a real system configuration file.

## Reference notes

The [`myshorts`](myshorts/) directory is a maintained quick-reference library:

| Note | Use it for |
| --- | --- |
| [Hyprland Cheat Sheet](myshorts/Hyprland%20Cheat%20Sheet.md) | The bindings defined in this repository |
| [Terminal and file operations](myshorts/dir_file_per.md) | Safe everyday shell work |
| [Terminal shortcuts](myshorts/My%20shorts.txt) | Bash/Readline editing and history |
| [Browser and PDF shortcuts](myshorts/My_Shorts.txt) | Vimium and Sioyek defaults |
| [Lazygit](myshorts/lazygit.md) | A reliable Git workflow in Lazygit |
| [Git commits](myshorts/commit.md) | Commit messages for this repository |
| [Vim tutor](myshorts/vimtutor.md) | Vim foundations and practice |
| [Neovim roadmap](myshorts/neovim_mastery_roadmap.md) | A practical learning path |
| [Terminal tools](myshorts/Ultimate%20Terminal%20Tools.md) | Launching the configured CLI tools |

## Maintaining the repository

- Put a user-level file in a package using its path relative to `$HOME`; for example, `foo/.config/foo/config.toml` links to `~/.config/foo/config.toml`.
- Put a system file below its absolute target path; for example, `keyd/etc/keyd/default.conf` links to `/etc/keyd/default.conf` when Stow's target is `/`.
- Preview a package with `stow --no --verbose=2 --target "$HOME" package` before applying it.
- Keep machine-local secrets out of the repository. `fish` intentionally loads `secrets.fish` only when it already exists locally.
- When keybindings change, update the Hyprland cheat sheet in the same change. The configuration remains the source of truth.
