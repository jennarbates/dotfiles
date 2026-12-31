# Dotfiles: overview

## What it is and why
Configuration files for a keyboard-driven terminal setup, in two versions: "The Mainframe" for macOS (Gruvbox Hard, IBM 3270 font) and "The IBM PC Edition" for Windows (amber or DOS palette, VGA font). The README describes the look as retro, with no mouse needed.

## Set up and run
The install steps are in the [README](../README.md): Homebrew, then GNU Stow on macOS; `winget import` and file copies on Windows. The macOS steps were not re-checked (no Mac here). On the Windows PC the installed PowerShell profile matched `windows/Microsoft.PowerShell_profile.ps1` on December 31, 2026.

## How the parts fit
Each top-level folder is one Stow package that mirrors paths under the home folder.

| Folder | Configures |
| --- | --- |
| `ghostty` | Terminal (macOS) |
| `aerospace` | Tiling window manager (macOS) |
| `zsh` | Shell: Homebrew, Starship, zoxide, fzf, `ll`, `y`, a `cmatrix` screensaver after 600 seconds; sources `~/.zsh_secrets` if present (not in the repository) |
| `starship` | Prompt (macOS) |
| `nvim` | Neovim, single `init.lua` |
| `nvim.lazyvim.bak` | The earlier LazyVim setup, kept as a backup |
| `yazi` | File manager, with the Gruvbox flavor |
| `zellij` | Terminal multiplexer |
| `aerc` | Email client (the accounts file is ignored by git) |
| `elinks`, `qutebrowser` | Browsers (cookies and history are ignored by git) |
| `taskrc` | Taskwarrior |
| `windows` | PowerShell profile, DOS prompt, Windows Terminal settings and the winget package list |
| `Brewfile` | Every Mac package in one file |

## Settings
Each tool's own file is the setting. `windows/starship.toml` has `home_symbol` set to this PC's user folder; change it on another account.

## Tests
None.

## Screenshots
![Windows Terminal in the amber DOS profile](screenshots/dos-amber-terminal.png)

*The Windows version on December 31, 2026: the "DOS (amber)" profile, a file list from `ll`, and the DOS-style prompt.*

Not captured: the macOS setup (Ghostty, AeroSpace and the other Mac-only tools), because there is no Mac here.

## Current state
The Windows configs are in use (pull request #1, December 2026). The macOS configs were last changed December 10, 2026.

## Open questions and things noticed
- The README's table still says the editor is LazyVim; `nvim/` was switched to a kickstart-style `init.lua` on November 23, 2025.
- Whether the Mac setup is still in daily use is not recorded.

## Next steps
None are recorded.
