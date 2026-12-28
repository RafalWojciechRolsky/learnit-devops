# Ustawienia historii: większy limit, dopisywanie i znaczniki czasu
HISTSIZE=10000
HISTFILESIZE=20000
HISTCONTROL=ignoredups:erasedups
HISTTIMEFORMAT="%F %T "
shopt -s histappend

# Znak zachęty: użytkownik@host:bieżący katalog
PS1='\u@\h:\w\$ '

# Aliasy i funkcje z katalogu dotfiles, jeśli plik istnieje
DOTFILES_DIR="${DOTFILES_DIR:-$HOME/dotfiles}"
if [ -f "$DOTFILES_DIR/bash_aliases" ]; then
  . "$DOTFILES_DIR/bash_aliases"
fi
