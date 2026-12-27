# set theme per host

case "$(hostname)" in
  northblue)
    THEME=perona
    TERM_FONT_SIZE=16.0
    FONT_PANGO="Cozette 16"
    ;;
  thousandsunny)
    THEME=morioh
    TERM_FONT_SIZE=10.0
    FONT_PANGO="Cozette 11"
    ;;
  minimerry)
    THEME=luna ;;
  *)
      THEME=moonqueen
      ;;
esac

if [ -d "/data/data/com.termux/files/home" ]; then
    THEME=ulti
fi

export THEME
export TERM_FONT_SIZE
export FONT_PANGO

# env vars
source "$HOME/.config/themes/$THEME.sh"
# tty colors
source "$HOME/.config/themes/$THEME.conf"

export COLOR_ACCENT="$COLOR_CYAN"
export COLOR_BRIGHT_ACCENT="$COLOR_BRIGHT_CYAN"

# change background when ssh'd(!)
if [[ -n $SSH_CONNECTION ]]; then
  echo -ne "\033]11;$COLOR_BACKGROUND\007"
fi

trap 'echo -ne "\033]111\007"' EXIT
