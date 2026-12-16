# just colors and grouping dirs first
alias grep='grep --color=auto'
alias fgrep='fgrep --color=auto'
alias egrep='egrep --color=auto'
alias ls='ls --color=auto --group-directories-first'
alias la='ls -A --color=auto --group-directories-first'
alias ll='ls -lahF --color=auto --group-directories-first'
alias l='ls -hF --color=auto --group-directories-first'
alias dir='dir --color=auto --group-directories-first'
alias vdir='vdir --color=auto --group-directories-first'

# tmux
alias tl="tmux list-sessions"
alias tmux="tmux -u"

# 4k
alias qtu="QT_AUTO_SCREEN_SCALE_FACTOR=0 QT_SCALE_FACTOR=1.5"

# transmission-remote
alias trem="transmission-remote -n transmission:transmission"
alias trel="watch -n 10 transmission-remote -n transmission:transmission -l"

# gtk themes
alias xournalpp="GTK_THEME=$THEME xournalpp"

# emacs on termux
if [ -d "/data/data/com.termux/files/home" ]; then
    alias emux=" emacsclient -s "$PREFIX/var/run/emacs10290/server" -t"
fi

# i hate discord
alias vesktop='vesktop --user-agent-os darwin --ozone-platform-hint=auto'
