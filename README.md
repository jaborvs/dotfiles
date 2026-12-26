# Gruber Darker desktop

![Desktop screenshot](images/screenshot.png)

A minimal Sway desktop for Ubuntu 26.04 with the Gruber Darker palette and sharp corners, plus the tools I use every day around it.

## Palette

Every component uses the palette of [gruber-darker.nvim](https://github.com/blazkowolf/gruber-darker.nvim), so the terminal, the editor, the bar and the agent look the same.

| Element | Name in gruber-darker.nvim | Hex |
|---|---|---|
| Background | `bg` | `#181818` |
| Background (raised) | `bg+1` | `#282828` |
| Borders | `bg+2` | `#453d41` |
| Foreground | `fg` | `#e4e4e4` |
| Muted text | `niagara-1` | `#565f73` |
| Accent | `yellow` | `#ffdd33` |
| Alerts | `red` | `#f43841` |

## Components

| Role | Tool |
|---|---|
| Window manager | Sway (Wayland) |
| Bar | Waybar, with an event-driven volume module and a pomodoro timer |
| Launcher | rofi |
| Terminal | foot |
| Shell | zsh with Oh My Zsh and the minimal prompt, from [gruber-darker-minimal](https://github.com/jaborvs/gruber-darker-minimal): a fork of [subnixr/minimal](https://github.com/subnixr/minimal) with a yellow λ and Gruber grey paths |
| Notifications | mako, with snooze and live calendar reminders |
| Lock screen | swaylock-effects, built from source with a patch |
| Displays | kanshi |
| Editor | Neovim 0.12 with lazy.nvim |
| Audio | PipeWire and WirePlumber, with a filter chain for a Blue Snowball mic |
| 2FA | [totp](https://github.com/jaborvs/totp): codes from age files unlocked by a YubiKey. It has its own repo; the installer clones it next to this one and links `~/.local/bin/totp` to it. |
| YubiKey | `yk-unblock` re-enables the fingerprint after three failed reads by asking for the FIDO PIN once; `yk-unblock --status` shows the attempts left. |
| Coding agent | omp: config, theme, extensions and skills |
| Font | JetBrainsMono Nerd Font |
| Icons and GTK | Papirus icons, Yaru GTK theme (dark, brown accent) |

## Install

```bash
git clone --recurse-submodules https://github.com/jaborvs/dotfiles.git ~/Documents/personal/repositories/dotfiles
cd ~/Documents/personal/repositories/dotfiles
./install.sh
```

Run it as your normal user. It calls `sudo` where it needs to, and every step can be rerun safely. It asks what to do:

| Option | What it does |
|---|---|
| 1 | Install the dependencies |
| 2 | Deploy the dotfiles |
| 3 | Both; use this on a new machine |

The dependencies are apt packages, the Chrome, Tailscale, NodeSource and HashiCorp apt repos, a few snaps, swaylock-effects and Oh My Zsh. Neovim, LuaLS, StyLua, shfmt, tree-sitter, uv, omp and context-mode go to `~/.local`. Every download is pinned to a version and checked against its SHA-256. totp is cloned into `../totp` and installed with its own `install.sh --link`, which also brings age-plugin-fido2-hmac.

Deploying first fetches the theme submodules under `themes/`: [gruber-darker-foot](https://github.com/jaborvs/gruber-darker-foot), [gruber-darker-omp](https://github.com/jaborvs/gruber-darker-omp), [gruber-darker-sway](https://github.com/jaborvs/gruber-darker-sway), [gruber-darker-waybar](https://github.com/jaborvs/gruber-darker-waybar), [gruber-darker-mako](https://github.com/jaborvs/gruber-darker-mako), [gruber-darker-rofi](https://github.com/jaborvs/gruber-darker-rofi), [gruber-darker-swaylock](https://github.com/jaborvs/gruber-darker-swaylock), [gruber-darker-minimal](https://github.com/jaborvs/gruber-darker-minimal), [gruber-darker-paseo](https://github.com/jaborvs/gruber-darker-paseo) and [gruber-minimal-obsidian](https://github.com/jaborvs/gruber-minimal-obsidian), plus [obra/superpowers](https://github.com/obra/superpowers) under `vendor/`, whose skills omp loads from `~/.omp/agent/superpowers-skills`. Then it links everything under `home/` into `~` with [GNU Stow](https://www.gnu.org/software/stow/), file by file (`--no-folding`). The foot, omp, sway, Waybar, mako, rofi and swaylock themes are symlinks into the submodules, and so is the zsh theme, linked into `~/.oh-my-zsh/custom/themes/` once Oh My Zsh is installed. Files already in the way are moved to `~/.dotfiles-backup-<date>/` first. Then it copies the Obsidian theme into each vault under `~/Vaults/`, applies the GTK theme and enables the filter-chain user service.

## Layout

`home/` mirrors `$HOME`. The deployed files are symlinks into this repo, so editing a config in place edits the repo, and `git status` shows what changed. To track a new file, move it into `home/` at the same path and run `./install.sh` with option 2.

## Secrets and keys

Nothing secret lives in this repo. After a reinstall:

| What | How to get it back |
|---|---|
| SSH and commit signing key | It's an `ed25519-sk` resident key on the YubiKey, so there is nothing to back up. Plug in the key and run `cd ~/.ssh && ssh-keygen -K` (asks for the FIDO PIN) to recreate `id_ed25519_sk_rk_kaladin`. |
| OpenDev SSH key | `~/.ssh/id_ed25519_opendev` isn't backed up. Generate a new one and register it in Gerrit. |
| totp accounts | Restore `~/.local/share/totp/*.age` and `~/.config/totp/recipient` from a private backup. |

There's no ssh-agent: every connection and every signed commit asks for a fingerprint on the key.

OpenDev gets its own passphrase-protected key for now. `review.opendev.org` runs Gerrit 3.13, whose Apache MINA 2.16 rejects FIDO signatures that carry the user-verified flag, and this YubiKey always sets it. Drop the key once OpenDev runs Gerrit 3.14 or later.

## omp proxy

`~/bin/omp` sends omp's traffic through an HTTP proxy on a Tailscale node, which it finds at startup with `tailscale ip -4 dalinar`. If the proxy is unreachable, omp doesn't start. `OMP_DIRECT=1 omp` bypasses the proxy.

## License

MIT, see [LICENSE](LICENSE). Two parts are excluded:

- The humanizer skill in `home/.omp/agent/skills/humanizer` keeps its own MIT license, copyright Siqi Chen.
- The wallpaper `images/icarus.png` is built on an Icarus drawing by an unknown artist, which is not covered by this license. The Circle of Friends symbol in it is a trademark of Canonical Ltd.
