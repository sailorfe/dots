# set theme per host

case "$(hostname)" in
  northblue)
    THEME=perona
    TERM_FONT_SIZE=18.0
    FONT_PANGO="Cozette 16"
    ;;
  thousandsunny)
    THEME=kamakura
    TERM_FONT_SIZE=11.0
    FONT_PANGO="Cozette 11"
    ;;
  minimerry)
    THEME=luna ;;
  *)
      THEME=moonqueen
      ;;
esac

if [[ "$THEME" == "perona" || "$THEME" == "ulti" ]]; then
    export COLOR_ACCENT="$COLOR_CYAN"
    export COLOR_BRIGHT_ACCENT="$COLOR_BRIGHT_CYAN"
else
    export COLOR_ACCENT="$COLOR_MAGENTA"
    export COLOR_BRIGHT_ACCENT="$COLOR_BRIGHT_MAGENTA"
fi

export THEME
export TERM_FONT_SIZE
export FONT_PANGO

# env vars
source "$HOME/.config/themes/$THEME.sh"
# tty colors
source "$HOME/.config/themes/$THEME.conf"

# change background when ssh'd(!)
if [[ -n $SSH_CONNECTION ]]; then
  echo -ne "\033]11;$COLOR_BACKGROUND\007"
fi

trap 'echo -ne "\033]111\007"' EXIT
