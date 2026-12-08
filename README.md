# hyprland-rice

Backup of a Hyprland desktop setup built on Ubuntu 24.04 (hybrid Intel/NVIDIA Optimus laptop), installed via [JaKooLit/Ubuntu-Hyprland](https://github.com/JaKooLit/Ubuntu-Hyprland) and then customized. Saved here so the setup can be restored later without redoing all the manual fixes.

## Layout

- `config/` — the live, in-use configs copied from `~/.config/` at backup time:
  - `hypr/` — Hyprland itself (hyprland.conf, hypridle.conf, hyprlock, keybinds, animations, wallust theming, UserConfigs/UserScripts overrides, etc.)
  - `waybar/`, `rofi/`, `wofi/`, `swaync/`, `wlogout/` — bar, launcher, notifications, logout menu
  - `kitty/`, `ghostty/`, `wezterm/` — terminal emulators
  - `wallust/` — colorscheme generation from wallpaper
  - `ags/`, `qt5ct/`, `qt6ct/`, `Kvantum/`, `btop/`, `cava/`, `fastfetch/`, `autostart/`
  - `starship.toml`, `mimeapps.list`
- `home/` — shell dotfiles from `~`: `.zshrc`, `.bashrc`, `.zprofile`, `.profile`
- `old-arch-template/` — an earlier, unrelated Arch Linux + GNU Stow dotfiles template that was downloaded for reference but never actually applied on this machine. Kept here only as reference inspiration, not as the active setup.

## How this was installed originally

1. Base install via JaKooLit's `Ubuntu-Hyprland` installer script (`24.04` branch), which also pulled in AGS v1, zsh + oh-my-zsh, and the full KooL dotfiles.
2. Known fixes applied on top of the installer's output (this Hyprland build removed/renamed some legacy config options without notice):
   - `hypr/configs/Keybinds.conf`: `togglesplit` dispatcher changed to `layoutmsg, togglesplit`.
   - `hypr/configs/SystemSettings.conf`: `dwindle:pseudotile` and `misc:vfr` removed (no longer valid options) — commented out.
   - AGS v1 build failure fixed by pinning global npm `typescript` to `5.3.3` (newer TypeScript breaks AGS's `tsconfig.json`).
3. `hypridle.conf` tuned for laptop-style auto screen-off (5 min) and suspend (10 min).
4. Wallpaper swapped and re-themed via `wallust` + `~/.config/hypr/scripts/WallustSwww.sh`.

## Restoring on a fresh Ubuntu 24.04 install

1. Run the JaKooLit installer first to get the base packages/scripts (AGS, hypridle, wallust, etc.):
   `git clone --depth=1 https://github.com/JaKooLit/Ubuntu-Hyprland.git ~/Ubuntu-Hyprland && cd ~/Ubuntu-Hyprland && ./install.sh`
2. Copy this repo's `config/*` into `~/.config/` and `home/.*` into `~`, overwriting the installer's defaults.
3. Re-apply the fixes noted above if the Hyprland version has drifted further (check `hyprctl configerrors`).
4. If using AGS v1, pin `typescript` globally: `npm install --global typescript@5.3.3`.
