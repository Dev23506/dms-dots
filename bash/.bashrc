# .bashrc

# Source global definitions
if [ -f /etc/bashrc ]; then
    . /etc/bashrc
fi

# User specific environment
if ! [[ "$PATH" =~ "$HOME/.local/bin:$HOME/bin:" ]]; then
    PATH="$HOME/.local/bin:$HOME/bin:$PATH"
fi
export PATH

# Uncomment the following line if you don't like systemctl's auto-paging feature:
# export SYSTEMD_PAGER=

# User specific aliases and functions
if [ -d ~/.bashrc.d ]; then
    for rc in ~/.bashrc.d/*; do
        if [ -f "$rc" ]; then
            . "$rc"
        fi
    done
fi
unset rc


alias ff='fastfetch'
alias ffegg='fastfetch --logo ~/.config/fastfetch/egg.txt'
alias ffgats='fastfetch --logo ~/.config/fastfetch/gats.txt'
alias ffsky='fastfetch --logo ~/.config/fastfetch/sky.txt'
alias deathfetch='fastfetch --logo ~/.config/fastfetch/L.txt'
alias lfetch='fastfetch --logo ~/.config/fastfetch/death.txt'
alias ffomori='fastfetch --logo ~/.config/fastfetch/omori.txt'
