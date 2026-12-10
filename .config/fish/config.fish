#source /usr/share/cachyos-fish-config/cachyos-config.fish
source ~/.config/fish/theme1.fish

# overwrite greeting
# potentially disabling fastfetch
#function fish_greeting
#    # smth smth
#end
#

alias HL="start-hyprland"
alias KDE="dbus-run-session startplasma-wayland >/dev/null 2>&1"

alias upgrade="sudo pacman -Syu"
alias install="sudo pacman -S"
alias remove 'sudo pacman -Rns'

#cleanup yay
alias duyay="du -sh ~/.cache/yay /var/cache/pacman/pkg/"


#cleanup pacman
alias dupac="du -sh /var/cache/pacman/pkg/"

alias ff='fastfetch'


alias wsclass "hyprctl clients -j | jq '.[] | {class: .class, workspace: .workspace.name}'"


alias ls='eza --icons --group-directories-first'
alias ll='eza -lh --icons --git --group-directories-first'
alias la='eza -lah --icons --group-directories-first'
alias tree='eza --tree --icons'

## GITHUB
alias dotfiles='/usr/bin/git --git-dir="$HOME/.dotfiles/" --work-tree="$HOME"'
