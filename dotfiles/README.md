# Dotfiles

Wersjonowany zestaw dodatków do powłoki bash.

## Co jest w środku

- `bashrc-dodatki.sh` - ustawienia historii, znak zachęty i wczytanie aliasów.
- `bash_aliases` - aliasy i funkcje.

## Co ustawia `bashrc-dodatki.sh`

- `HISTSIZE=10000` i `HISTFILESIZE=20000` - większa historia w pamięci i w pliku.
- `HISTCONTROL=ignoredups:erasedups` - bez bezpośrednich powtórzeń i z usuwaniem duplikatów.
- `HISTTIMEFORMAT="%F %T "` - znaczniki czasu w `history`.
- `shopt -s histappend` - dopisywanie historii zamiast nadpisywania.
- `PS1` - prosty znak zachęty `użytkownik@host:katalog`.
- Warunkowe wczytanie `bash_aliases` z katalogu `DOTFILES_DIR`.

## Instalacja na nowej maszynie

1. Sklonuj repozytorium kursu.
2. Utwórz dowiązanie do katalogu `dotfiles`:

   ```bash
   ln -s ~/devops-kurs/dotfiles ~/dotfiles
   ```

   Dostosuj ścieżkę, jeśli repozytorium jest w innym miejscu.

3. Dopisz na końcu `~/.bashrc`:

   ```bash
   if [ -f "$HOME/dotfiles/bashrc-dodatki.sh" ]; then
     . "$HOME/dotfiles/bashrc-dodatki.sh"
   fi
   ```

4. Otwórz nowy terminal.

Jeśli katalog `dotfiles` zostanie usunięty, warunek `-f` nie pozwoli na błąd przy starcie.

## Test

```bash
type ll
type mkcd
history
```

`type` powinien pokazać aliasy i funkcje, a `history` wpisy z datą i godziną.
