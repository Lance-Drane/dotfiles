# dotfiles

My personal dotfile repo. I don't accept issues/PRs but you're welcome to use these yourself, at your own risk.

WARNING: Don't regularly pull from this repo. I may squash all commits at random, to free up some space Git uses in tracking these files.

WARNING: If you use the git configuration, be sure to change the `[user]` section manually in `~/.config/git/config`, or run `git config --global user.name "<NAME>"; git config --global user.email "<EMAIL>"` .

Managed with the [Git bare repository](https://www.atlassian.com/git/tutorials/dotfiles) approach

## installation

1. Make sure that you have `git` and `curl` installed.
2. Run `curl -fsSL https://raw.githubusercontent.com/Lance-Drane/dotfiles/refs/heads/master/.local/share/dotfiles/install.sh | sh`
3. Install dependencies (work in progress, but all of them should be tracked in this repo)
4. Run `df-bootstrap` to sync miscellaneous utilities. This is meant to be run regularly but should not replace the package manager workflow.

NOTE: the script will overwrite files which already exist on your computer, and place them in `"$HOME/.dotfiles-backup"`

NOTE: if you're not me, you should almost certainly run `git remote remove origin` or `git remote set-url origin <YOUR_ORIGIN>`

## management

The idea is that you don't mess around with symlinks, copying files, templates, or otherwise generating files when editing configuration. You just use standard git commands everywhere, under the `dotfiles` alias. The repository structure is as close to the actual state of your filesystem as possible.

I generally like to keep local configuration entirely within `.private.` files which aren't version controlled, but can be included dynamically (i.e. `[ -f 'thing.private.sh' ] && . 'thing.private.sh'` for shell scripts, `pcall(require, "thing.private")` for things using Lua, `include` directives for domain-specific config files). The current list:

- `~/.config/shell/session-envs.private.sh` - machine-specific or private global environment variables
- `~/.config/shell/common-rc.private.sh` - machine-specific or private interactive shell configuration (this is POSIX). I haven't needed to care about ZSH-specific configuration yet
- `~/.config/oxwm/local.private.lua` - machine-specific or private OXWM config (currently unused)

For color themes, I usually like to have the main configuration files `include` an unchanging "theme" filename, which is symlinked to the real theme file. When I want to change the theme, I update the symlink and don't change the main configuration files. `df-theme-switch` is meant to handle changing the theme across all of these files (might also add a rofi/dmenu script which lists all the themes out, then on selection runs the `df-theme-switch` script), file templates + creating a new theme is a WIP.

I don't like keeping track of "state" files which can go out-of-sync; for example, it should be easy to freely change the theme of one application and not mess up anything else.

Any script inside `~/.local/share/dotfiles/` needs to be run manually, and is deliberately NOT placed anywhere in $PATH due to its infrequency and possible destructiveness.

This repo currently tries to make minimal assumptions about ANY configuration outside of `$HOME` (avoids configuring `/etc`). I might add some system configuration + a system configuration script in the future.

## Dependencies

The eventual plan is to track the exact packages for each distro somewhere in `~/.local/share/dotfiles/`

Dependencies should be managed through the distro's package manager as much as possible. On non-rolling release distros, Neovim and a few other packages are bleeding-edge so are managed manually.

A note about any Debian-derived distro: install `jq` through apt, then run the various `deb-install-*` scripts in `bin/` . This installs several packages which publish releases on Github. Try to avoid using Snaps/Flatpaks/AppImages as much as possible, unless the associated processes would be run in an extremely narrow sandbox and won't need to read/write any files outside of their install directory.

### X11-specific

I currently have some machines with older NVIDIA GPUs so need to keep this around. Will probably drop this if key applications (terminals, browsers, Steam) drop X11 support.

- `oxwm` - both the main window manager and the status bar. Using fork from [here](https://github.com/Lance-Drane/oxwm), upstream is [here](https://github.com/tonybanters/oxwm/) .
  - Building my fork from source requires version `0.17` of Zig.
  - May switch back to `dwm` and either `dwmblocks-async` or some DWM patch with the status patched in (if DWM includes the bar and window selection, it should also include the status)
  - TODO: mention the other X11 libraries required here. I know that Xinerama is needed for both oxwm and DWM
- `xss-lock` - listens for X11 screensaver events and login manager session lock events to execute the `wm-lockscreen` script
- `i3lock` - actual screen locker which is called from `wm-lockscreen`
- `xclip` - the clipboard
- `maim` - used for screenshots
- `xdotool` - used for scripting several X11 interactions
- `setxkbmap` (check for package names like `x11-xkb-utils`) - configures X11 keyboard
  - I remap caps lock to ESC for vim purposes (Shift + Caps still gives Caps behavior) and remap Right Alt to the Compose key
- `xset` (check for package names like `x11-xserver-utils`) - configures Xorg server
- `xwallpaper` - sets the wallpaper
- `xrandr` - monitor configuration
- `picom` - the compositor

### Wayland-specific

TODO - I plan on trying out MangoWM using [this configuration](https://github.com/DreamMaoMao/mango-config) as a starting point. Will be more incentivized to use this once Steam doesn't require XWayland.

### Both X11 and Wayland

TODO - some things here may end up being used only on X11, even if I know they have Wayland support

- `rofi` - application launcher, also used in several scripts for interactive input. (Some scripts use multi-select, make sure any other application launcher supports this. DMenu has a patch)
- `kitty` - the terminal. The package is horribly outdated on Debian, use the install instructions [here](https://sw.kovidgoyal.net/kitty/binary/#customizing-the-installation)
  - this gets exported in `$TERMINAL` in `.zsh_profile` (using `/usr/bin/login`) or `.profile` (used by several login managers like GDM). `$TERMINAL` is used by several other applications like xdg-term-exec or the Rofi terminal selector
  - updating NVIDIA drivers will sometimes break this until reboot, so a backup terminal which isn't GPU-accelerated makes sense
- `dunst` - notification display
- `notify-send` (usually in `libnotify`) - used to send notifications. Technically doesn't require X11/Wayland but would be quite pointless without it
- `clipcat` - clipboard manager (managed through `deb-install-deps` on Debian)
  - This might NOT work for Wayland but I haven't done research on it. My config requires Rofi, can use FZF through `clipcat-menu --finder=fzf` for TTY-only purposes but Tmux probably makes more sense there
- `xdg-open` - standard URI/file opener for Linux, BSD, and whatever else follows the Freedesktop spec
  - I have an override script but the main package should also be installed, because I do use it as a fallback and applications sometimes hardcode `/usr/bin/xdg-open`. I don't commit or manage `${XDG_CONFIG_HOME}/mimeapps.list` directly.
- `zathura` - for PDFs, PostScript, and DjVu files

### TTY

All of these tools should work in the TTY or a terminal emulator. Sometimes also used in some scripts.

- `git` - only thing which HAS to be installed prior to using these. Just use the package manager.

- `zsh` - the interactive shell
  - `starship` - the shell prompt.
  - I try to keep shell scripts POSIX and avoid `bash` but I do have some scripts which require it, albeit nothing which isn't part of the normal workflow.
  - I'd highly recommend using `dash` or some other lightweight shell as the `#!/bin/sh` symlink, some distros just make this Bash.
  - Also make sure there's a way to use `zsh-syntax-highlighting` and `zsh-autosuggestions`, package managers usually have these. I do not use a plugin manager.
- `less` - standard pager, many other applications need this
- `nvim` - the main editor and manpager. (NOTE: Debian-derived distros should install this via the `deb-install-tarballs` script. Do not use the Snap, random crap such as the manpager will break.)
  - I use `LazyVim` to manage most things automatically but not everything is. Run `LazyHealth` inside of a Neovim session to check for any other missing dependencies not mentioned here
  - I will eventually want to manage all of my development tools directly (via the package manager or my own scripts) instead of through `mason` . I prefer to be able to run any tools directly through the CLI/scripts if necessary.
- `curl` AND `wget` - I usually use `curl` in scripts but sometimes use `wget`
- `jq` - any POSIX script which calls a JSON API will use this (sometimes it's okay to write these scripts in Python)
- `python` - needed for a couple of my own scripts. Currently targeting `>=3.12`
- `ripgrep` - different `grep`, required by LazyVim (managed through `deb-install-deps` on Debian)
- `fd` - different `find`, required by LazyVim (managed through `deb-install-deps` on Debian)
- `fzf` - required by LazyVim (managed through `deb-install-deps` on Debian)
- `batcat` / `bat` - cat with coloration, paging, and styling; useful for some shell integrations (managed through `deb-install-deps` on Debian)
- `eza` - nicer `ls` / `tree`, useful for some shell integrations
- `delta` (sometimes called `git-delta`) - syntax highlighting for Git and ripgrep, needed for any kind of CLI git integrations to work with my configuration (managed through `deb-install-deps` on Debian)
- `lazygit` - a Git TUI, required by LazyVim but is also nice to run standalone

- `pipewire` / `pipewire-pulse` / `pipewire-alsa` / `wireplumber` - handle audio. Use `wpctl` for scripting.

- `mpd` - background music player.
- `mpc` - CLI control for `mpd`
- `mpd-mpris` - enable MPD to be controlled via MPRIS (useful for bulk MPRIS operations). NOTE: highly advised to enable USER systemd/dinit services for this and MPD, since there's a dependency chain between the two
- `rmpc` - frontend for configuring MPD playlists. This might also require `cava` (the visualizer) to be installed

- `mpv` - video player, play audio in the foreground
- `mpv-mpris` - enable MPV to be controlled by MPRIS (useful for bulk MPRIS operations).

- `playerctl` - used for scripting MPRIS operations
- `brightnessctl` - used for scripting some input/video configurations. Often requires your user to be in the `input` and `video` groups, TODO find a better way to manage this

- `imagemagick` - this is currently needed for the `wm-lockscreen` script

- `yazi` - file manager, not used very often except as an image previewer and (rarely) bulk file operations. (packages managed through `df-bootstrap`)
- `btop` - system monitor, not used very often unless I'm tracking a specific process. Most important system information goes in statusbar
- `tmux` - Only used for remote pair-programming sessions right now, but it's a good idea to have when directly logging in to servers.

### Fonts

- patched `0xProto Nerd Font` for the monospace font and icons. This is needed for LazyVim, yazi, the nerdfont selection script, and probably some other stuff I'm forgetting
- `Libertinus` for the default serif / sans-serif / math font
- `Noto Color Emoji` to ensure emojis display

## TODOs

- Add dotfiles which automatically work for `/usr/bin/login` (`.zprofile`, `.bash_profile`, and similar), and either also add dotfiles for `.profile` or whatever files login/session managers like GDM use, or just always assume `/usr/bin/login`
- don't use `mason` to manage binaries, install these in such a way that they can be used from the CLI too
- `df-bootstrap` script should manage updating everything except the actual package manager
- figure out a way to store some specific browser extension configuration, i.e. Stylus CSS rules
