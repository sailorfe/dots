# paths; also used for bashrc
source $HOME/.profile

export GPG_TTY=$(tty)

export HOSTNAME=$(hostname)

# xdg dirs
export XDG_CACHE_HOME=$HOME/.local/cache
export XDG_CONFIG_HOME=$HOME/.config
export XDG_DATA_HOME=$HOME/.local/share
export XDG_STATE_HOME=$HOME/.local/state

if [[ $(hostname) == "northblue" || $(hostname) == "thousandsunny" ]]; then
  export XDG_SESSION_TYPE=wayland
  export XDG_CURRENT_DESKTOP=sway
fi

export XDG_DOCUMENTS_DIR=$HOME/d
export XDG_DOWNLOAD_DIR=$HOME/m
export XDG_MUSIC_DIR=$HOME/m/mus
export XDG_PICTURES_DIR=$HOME/m/img
export XDG_VIDEOS_DIR=$HOME/m/vid
export GRIM_DEFAULT_DIR=$HOME/m/img/cap/grim

# default programs
export BROWSER=qutebrowser
export EDITOR="vim"
export VISUAL="vim"

# input
export XMODIFIERS=@im=fcitx
export QT_IM_MODULE=fcitx

# libraries
export GNUPGHOME=$XDG_DATA_HOME/gpg

if command -v cargo >/dev/null 2>&1; then
  export CARGO_HOME=$HOME/.local/lib/cargo
fi

export RUSTUP_HOME="$XDG_DATA_HOME/rustup"

if command -v rustup >/dev/null 2>&1; then
  export RUSTUP_HOME=$HOME/.local/lib/rustup
fi

if command -v go >/dev/null 2>&1; then
  export GOPATH=$HOME/.local/lib/go
fi

if command -v npm >/dev/null 2>&1; then
    export npm_config_cache="$XDG_CACHE_HOME/npm"
    export npm_config_userconfig="$XDG_CONFIG_HOME/npm/npmrc"
    export npm_config_init_module="$XDG_CONFIG_HOME/npm/config/npm-init.js"
fi
