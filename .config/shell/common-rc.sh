### This file is meant to have common configuration across all POSIX shells. It gets sourced early in the main RC file but after the theme file.

# yazi wrapper which allows using 'q' to change to current working directory when exiting
# (use 'Q' to stay in directory where yazi was launched)
yazi() {
	set -- "$@" --cwd-file "$(mktemp -t yazi-cwd.XXXXXX)"
	command yazi "$@"
	shift $(($# - 1))
	set -- "$(
		command cat <"$1"
		printf .
		command rm -f -- "$1"
	)"
	set -- "${1%.}"
	if [ "$1" != "$PWD" ] && [ -d "$1" ]; then cd -- "$1" || true; fi
}
alias y='yazi'

# flags to always include with common commands
alias ls='ls -haN --color=auto --hyperlink=auto --group-directories-first' # only -a flag is POSIX
alias grep='grep --color=auto'                                             # not POSIX
alias egrep='egrep --color=auto'
alias fgrep='fgrep --color=auto'
alias cp='cp -iv' # -v is not POSIX
alias mv='mv -iv' # -v is not POSIX
alias rm='rm -Iv' # -I is not POSIX but the regular -i option will drive you insane
alias ln='ln -iv' # not POSIX
alias mkdir='mkdir -p'
alias tree='tree -a -I .git -I .venv -I node_modules -I target'
alias eza='eza -agX --icons --hyperlink --group-directories-first -I .git -I .venv -I node_modules -I target'
alias bc='bc -lq' # -q is not POSIX

# set up nohup so it can deal with an argument that is an alias name - from POSIX 'alias' page examples
alias nohup="nohup "

# FD, remember to never use the ubuntu version because it's out of date and is called 'fdfind'
command -v fd >/dev/null && {
	alias fd='fd --hyperlink=auto --hidden --exclude .git'
	export FZF_DEFAULT_COMMAND='fd --hidden --exclude .git'
	export FZF_ALT_C_COMMAND='fd --hidden --exclude .git --type d'
	export FZF_CTRL_T_COMMAND='fd --hidden --exclude .git --type f'
}

# FZF
export FZF_CTRL_R_OPTS="--bind 'ctrl-y:execute-silent(echo -n {2..} | xclip -selection clipboard)+abort' --color header:italic --header 'Press CTRL-Y to copy command into clipboard'"
export FZF_ALT_C_OPTS="--preview 'eza --color=always --hyperlink -agl --icons --group-directories-first {}'"
# TODO get kitty preview working, even https://github.com/junegunn/fzf/blob/master/bin/fzf-preview.sh does not seem to work for me
#export FZF_CTRL_T_OPTS="--walker-skip .git,node_modules,target,.venv --preview 'case \$(file --mime-type -b {}) in inode/directory) eza --color=always -agl --icons --group-directories-first {} ;; image/*) kitty icat --clear --transfer-mode=memory --stdin=no --place=\${FZF_PREVIEW_COLUMNS}x\${FZF_PREVIEW_LINES}@0x0 {} | sed '\$d' | sed \$'\$s/\$/\\e[m/' ;; *) bat -n --color=always {} ;; esac' --bind 'ctrl-/:change-preview-window(down|hidden|)'"
export FZF_CTRL_T_OPTS="--preview 'case \$(file --mime-type -b {}) in *) bat -n --color=always {} ;; esac' --bind 'ctrl-/:change-preview-window(down|hidden|)' --header 'CTRL-/ changes preview window position'"

# less
export LESS="-iMR --use-color"
#export LESSOPEN="| /usr/bin/highlight -O ansi %s 2>/dev/null"
#export LESSOPEN="| /usr/bin/lesspipe %s"
#export LESSCLOSE="| /usr/bin/lesspipe %s %s"

# colored man pages
# there are a few different options, and it's not clear which is best
if command -v nvim >/dev/null; then
	# WARNING: if nvim is installed via snap, this won't work
	export MANPAGER='nvim +Man! '
elif command -v bat >/dev/null; then
	# this should probably be the best option in the long term, but still seems to have issues
	export MANROFFOPT='-c'
	export MANPAGER="sh -c 'col -bx | bat -l man -p'"
else
	# old way of doing colored man pages, sometimes better than using bat; see https://unix.stackexchange.com/questions/119/colors-in-man-pages
	export MANPAGER="less -s -M -Dd+g -Du+b"
	export MANPAGER="less -s -M +Gg"
	export LESS_TERMCAP_mb=$'\e[1;31m'     # begin bold
	export LESS_TERMCAP_md=$'\e[1;34m'     # begin blink
	export LESS_TERMCAP_so=$'\e[01;45;37m' # begin reverse video
	export LESS_TERMCAP_us=$'\e[01;36m'    # begin underline
	export LESS_TERMCAP_me=$'\e[0m'        # reset bold/blink
	export LESS_TERMCAP_se=$'\e[0m'        # reset reverse video
	export LESS_TERMCAP_ue=$'\e[0m'        # reset underline
	export GROFF_NO_SGR=1
fi

# LazyGit multiple config files
export LG_CONFIG_FILE="${XDG_CONFIG_HOME}/lazygit/config.yml,${XDG_CONFIG_HOME}/lazygit/theme.yml"

# kubecolor
command -v kubecolor >/dev/null && {
	alias kubectl='kubecolor'
	alias oc='env KUBECTL_COMMAND=oc kubecolor'
}

# clipcat
if command -v clipcat-menu >/dev/null 2>&1; then
	alias clipedit=' clipcat-menu --finder=fzf edit'
	alias clipdel=' clipcat-menu --finder=fzf remove'
fi

# directory simplification
alias ..='cd ..'
alias ...='cd ../../'
alias ....='cd ../../../'
alias .....='cd ../../../../'
alias ......='cd ../../../../../'
alias .......='cd ../../../../../../'

# $HOME cleanup
alias nvidia-settings='nvidia-settings --config="$XDG_CONFIG_HOME"/nvidia/settings'

# configure kitty extensions
[ "$TERM" = "xterm-kitty" ] && {
	# Make sure kitty can still ssh
	alias ssh="kitten ssh"
	# note that rg only gives hyperlinks for the numbers but allows hyperlinks in the rest of the line, kitty forces the whole line to link to the file
	alias rg="rg --hyperlink-format=kitty"
}

### CUSTOM ALIASES ###

alias dotfiles='git --git-dir ~/.dotfiles-git --work-tree ~'

# yt-dlp dependencies needed: python, ffmpeg, ffprobe, python-mutagen
alias yt-video='yt-dlp -f bestvideo+bestaudio --embed-chapters --embed-metadata --embed-thumbnail --embed-subs --sub-langs "en.*"'
alias yt-music='yt-dlp -f bestaudio -x --embed-thumbnail --embed-metadata --audio-format mp3 --audio-quality 0 -o "%(album_artist)s/%(album)s/%(playlist_index)s_%(title)s.%(ext)s" --parse-metadata "%(album_artist,channel,creator,artist|Unknown)s:%(album_artist)s"'
alias yt-meta='yt-dlp --embed-metadata --skip-download --write-thumbnail'

[ -f "${XDG_CONFIG_HOME}/shell/common-rc.private.sh" ] && . "${XDG_CONFIG_HOME}/shell/common-rc.private.sh"
