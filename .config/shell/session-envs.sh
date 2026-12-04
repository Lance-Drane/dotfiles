# set up environment variables for the entire login session
# used for both "display managers" and login shells

### XDG directories, making sure they are defined but not differentiating from the standard: https://specifications.freedesktop.org/basedir-spec/latest/
export XDG_CONFIG_HOME="${HOME}/.config"
export XDG_DATA_HOME="${HOME}/.local/share"
export XDG_CACHE_HOME="${HOME}/.cache"
export XDG_STATE_HOME="${HOME}/.local/state"
export XDG_BIN_HOME="${HOME}/.local/bin"
export XDG_DOWNLOAD_DIR="${HOME}/Downloads"
export XDG_DOCUMENTS_DIR="${HOME}/Documents"
export XDG_MUSIC_DIR="${HOME}/Music"
export XDG_PICTURES_DIR="${HOME}/Pictures"
export XDG_VIDEOS_DIR="${HOME}/Videos"
export XDG_TEMPLATES_DIR="${HOME}/Templates"
export XDG_PUBLICSHARE_DIR="${HOME}/Public"
# this is probably set by the init system (always set by systemd), but just double-check; don't set it again if it was already set
if [ -z "$XDG_RUNTIME_DIR" ]; then
	_dotfiles_uid=$(id -u)
	export XDG_RUNTIME_DIR="/run/user/${_dotfiles_uid}"
fi
# this can be set by Regolith, Gnome, and Snap
[ -z "$XDG_DATA_DIRS" ] && export XDG_DATA_DIRS="/usr/local/share:/usr/share"
# this can be set by Regolith
[ -z "$XDG_CONFIG_DIRS" ] && export XDG_CONFIG_DIRS="/etc/xdg"
#[ -z "$XDG_BIN_DIRS" ] && export XDG_BIN_DIRS="/usr/local/bin:/usr/bin"
#[ -z "$XDG_LIB_DIRS" ] && export XDG_LIB_DIRS="/usr/local/lib:/usr/lib"

# Force apps to use XDG dirs instead of ${HOME}, list of programs at https://github.com/b3nj5m1n/xdg-ninja
export PARALLEL_HOME="${XDG_CONFIG_HOME}/parallel"
export RIPGREP_CONFIG_PATH="${XDG_CONFIG_HOME}/ripgrep/config"
export WGETRC="${XDG_CONFIG_HOME}/wget/wgetrc"
export LESSHISTFILE="${XDG_STATE_HOME}/lesshst" # this can be removed once all my computers use Less version >= 598
export FFMPEG_DATADIR="${XDG_CONFIG_HOME}/ffmpeg"
export XCOMPOSEFILE="${XDG_CONFIG_HOME}/xkb/Compose"
# ZSH - note that this does not handle zprofile, only zshrc; also note that using this with zshenv is probably a bad idea
export ZDOTDIR="${XDG_CONFIG_HOME}/zsh"
# Starship
export STARSHIP_CONFIG="${XDG_CONFIG_HOME}/starship/starship.toml"
# Kubecolor
export KUBECOLOR_CONFIG="${XDG_CONFIG_HOME}/kubecolor/config.yaml"
# Ansible
export ANSIBLE_HOME="${XDG_DATA_HOME}/ansible"
# AWS
export AWS_SHARED_CREDENTIALS_FILE="${XDG_CONFIG_HOME}/aws/credentials"
export AWS_CONFIG_FILE="${XDG_CONFIG_HOME}/aws/config"
# Docker
export DOCKER_CONFIG="${XDG_CONFIG_HOME}/docker"
export MACHINE_STORAGE_PATH="${XDG_DATA_HOME}/docker-machine"
# Kubernetes
export MINIKUBE_HOME="${XDG_DATA_HOME}/minikube"
# Wine
export WINEPREFIX="${XDG_DATA_HOME}/wine"
# Golang
export GOPATH="${XDG_DATA_HOME}/go"
export GOMODCACHE="${XDG_CACHE_HOME}/go/mod"
export PATH="${GOPATH}/bin:${PATH}"
# Rust
export CARGO_HOME="${XDG_DATA_HOME}/cargo"
export RUSTUP_HOME="${XDG_DATA_HOME}/rustup"
export PATH="${CARGO_HOME}/bin:${PATH}" # for binaries with "cargo install"
# C++
export CONAN_USER_HOME="${XDG_CONFIG_HOME}/conan"
# Julia
export JULIA_DEPOT_PATH="${XDG_DATA_HOME}/julia:$JULIA_DEPOT_PATH"
export JULIAUP_DEPOT_PATH="${XDG_DATA_HOME}/julia"
export JULIA_HISTORY="${XDG_STATE_HOME}/julia/repl_history.jl"
# Python
export PYTHONSTARTUP="${XDG_CONFIG_HOME}/python/pythonrc"
export PYTHON_HISTORY="${XDG_STATE_HOME}/python/python_history"
export RUFF_CACHE_DIR="${XDG_CACHE_HOME}/ruff"
export MYPY_CACHE_DIR="${XDG_CACHE_HOME}/mypy"
# Pixi
export PIXI_HOME="${XDG_DATA_HOME}/pixi"
export PATH="${PIXI_HOME}/bin:${PATH}"
# Java
export GRADLE_USER_HOME="${XDG_DATA_HOME}/gradle"
# DotNet
export DOTNET_CLI_HOME="${XDG_DATA_HOME}/dotnet"
# NodeJS
export NPM_CONFIG_CACHE="${XDG_CACHE_HOME}/npm"
export NPM_CONFIG_INIT_MODULE="${XDG_CONFIG_HOME}/npm/config/npm-init.js"
export NPM_CONFIG_TMP="${XDG_RUNTIME_DIR}/npm"
export NPM_CONFIG_USERCONFIG="${XDG_CONFIG_HOME}/npm/npmrc"
export NODE_REPL_HISTORY="${XDG_STATE_HOME}/node_repl_history"
export PNPM_HOME="${XDG_DATA_HOME}/pnpm"
export PATH="${PNPM_HOME}/bin:${PATH}"
# Ruby
export BUNDLE_USER_CONFIG="${XDG_CONFIG_HOME}/bundle"
export BUNDLE_USER_CACHE="${XDG_CACHE_HOME}/bundle"
export BUNDLE_USER_PLUGIN="${XDG_DATA_HOME}/bundle"
export RBENV_ROOT="${XDG_DATA_HOME}/rbenv"
export GEM_HOME="${XDG_DATA_HOME}/gems"
export GEM_PATH="${GEM_HOME}"
export PATH="${GEM_HOME}/bin:${PATH}"
# SQLite
export SQLITE_HISTORY="${XDG_STATE_HOME}/sqlite/history"
# Postgres
export PSQL_HISTORY="${XDG_STATE_HOME}/psql/history"
# MySQL
export MYSQL_HISTFILE="${XDG_STATE_HOME}/mysql/history"
# Cuda
export CUDA_CACHE_PATH="${XDG_CACHE_HOME}/nv"
# Codex
export CODEX_HOME="${XDG_CONFIG_HOME}/codex"
# Github CoPilot - https://docs.github.com/en/copilot/reference/copilot-cli-reference/cli-config-dir-reference#changing-the-location-of-the-configuration-directory
export COPILOT_HOME="${XDG_CONFIG_HOME}/copilot"
# Claude
export CLAUDE_CONFIG_DIR="${XDG_CONFIG_HOME}/claude"

# miscellaneous
export _JAVA_AWT_WM_NONREPARENTING=1 # fix some Java applications in DWM

# add user scripts to PATH
export PATH="${HOME}/bin:${XDG_BIN_HOME}:${PATH}"

# standard applications
export VISUAL="nvim"      # posix
export EDITOR="${VISUAL}" # posix
export SUDO_EDITOR="${EDITOR}"
export PAGER="less"     # posix
export TERMINAL="kitty" # used by xdg-open and some other programs
#export BROWSER="firefox" # used by xdg-open and some development tools i.e. vite
#export MAILAPP="$BROWSER" # used by my personal xdg-open script

# dynamic system detection (TODO - probably doesn't work on BSDs)
if [ -e "/sys/class/power_supply/BAT0" ]; then
	export IS_LAPTOP='1'
fi

# wallpapers, usually symlinks to the real files so the env variable doesn't need to be changed
export WALLPAPER_DESKTOP="${XDG_PICTURES_DIR}/wallpapers/wallpaper.jpg"
export WALLPAPER_LOCKSCREEN="${XDG_PICTURES_DIR}/wallpapers/wallpaper-lock.png"

# private env variables we don't want to commit to version control
[ -f "${XDG_CONFIG_HOME}/shell/session-envs.private.sh" ] && . "${XDG_CONFIG_HOME}/shell/session-envs.private.sh"
