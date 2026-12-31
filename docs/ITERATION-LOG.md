# Dotfiles: iteration log

"Not recorded" means the history gives no reason.

| Date | What was tried | Result | Decision and why | Source |
| --- | --- | --- | --- | --- |
| November 21, 2025 | First version of the setup: Stow layout, Ghostty, Neovim, qutebrowser, zellij, aerc, sketchybar | Working, with stow fixes the same day | Retro "mainframe" look | `f2dcd8c` to `9dc0091` |
| November 22, 2025 | Typst with live preview, browser setups | Added | Not recorded | `3eda019`, `46496f6` |
| November 23, 2025 | AeroSpace, Neovim and Taskwarrior updates; LazyVim replaced with kickstart | Kickstart kept, LazyVim kept as a backup folder | Not recorded | `127dc15`, `be50cb5` |
| November 25, 2025 | Theme change and Typst additions | Gruvbox Hard | Not recorded | `4aa81bd`, `a871c23` |
| November 21, 2026 | Snapshot of work in progress | Saved | Before a laptop repair | `db35f34` |
| December 7, 2026 | Browser cookies, history and mail accounts removed from the repository | Now ignored by git | Personal data | `602caff` |
| December 8, 2026 | Stow layout fixed, configs made portable; zoxide, fzf and `ll` set up | Applied | Portability | `84b2459`, `ff51e50` |
| December 10, 2026 | Brewfile for the whole setup; `elinks` package changed to `felinks` | Added | One-step install | `0abe959` |
| December 17, 2026 | Windows configs, styled as an early-90s IBM PC | Merged, PR #1; in use on the PC | The PC gets the same toolkit as the Mac | `8666922` |
| December 31, 2026 | Overview, this log and a screenshot added | Documentation only | You asked for documentation of every project | branch `docs/overview-dec31` |

## Every commit

| Date | Commit | Message |
| --- | --- | --- |
| 2025-11-21 | `f2dcd8c` | Initial commit: The Mainframe Setup |
| 2025-11-21 | `38588d7` | readme |
| 2025-11-21 | `9dc0091` | stow issues and readme updates |
| 2025-11-21 | `9609af0` | Restored Ghostty config and fixed themes |
| 2025-11-21 | `ed544fc` | docs: revamp README with mainframe aesthetic and installation guide |
| 2025-11-21 | `521690c` | feat: add qutebrowser config |
| 2025-11-21 | `4283f2f` | added zellij multiplexer |
| 2025-11-21 | `2872151` | aerc and sketchybar |
| 2025-11-21 | `41c7f97` | nvim file structure |
| 2025-11-22 | `3eda019` | browser setups |
| 2025-11-22 | `46496f6` | Add full Typst integration with live preview and LSP |
| 2025-11-22 | `62fa8f8` | docs: update system documentation for new subsystems |
| 2025-11-23 | `127dc15` |  extensive updates to aerospace, nvim, and taskrc |
| 2025-11-23 | `207de29` | Refactor LSP configuration and update plugins |
| 2025-11-23 | `9fa2b68` | Update README.md |
| 2025-11-23 | `be50cb5` | switched nvim config from lazyvim to kickstart |
| 2025-11-23 | `d85e0af` | Merge branch 'main' of github.com:jennarbates/dotfiles |
| 2025-11-25 | `4aa81bd` | added typst |
| 2025-11-25 | `a871c23` | theme change - Gruvbox Hard |
| 2026-12-07 | `602caff` | Remove browser cookies, history and mail accounts |
| 2026-12-08 | `84b2459` | Fix stow layout and make configs portable |
| 2026-12-08 | `ff51e50` | zsh: set up zoxide, fzf keybindings and eza ll alias |
| 2026-12-10 | `0abe959` | Add Brewfile for the full setup; elinks -> felinks |
| 2026-12-17 | `8666922` | Add Windows configs: the IBM PC / DOS edition |
| 2026-12-17 | `bbf883e` | Merge pull request #1 from jennarbates/windows-configs |
