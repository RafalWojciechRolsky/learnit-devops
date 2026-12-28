# Mapa mojej powłoki

Data: 2026-12-28. Powłoka: bash.

| Polecenie | Poziom hierarchii | Ścieżka | Pakiet |
|---|---|---|---|
| `echo` | wbudowane powłoki, `command -v` daje `echo`, `which` daje `/usr/bin/echo` | `echo`, `/usr/bin/echo` | `coreutils-from-uutils` dla pliku |
| `grep` | alias `grep --color=auto`, `command -v` daje alias, `which` daje `/usr/bin/grep` | alias, `/usr/bin/grep` | `grep` |
| `ls` | alias `ls --color=auto`, `command -v` daje alias, `which` daje `/usr/bin/ls` | alias, `/usr/bin/ls` | `coreutils-from-uutils` |
| `type` | wbudowane powłoki, `command -v` daje `type`, `which` nic nie zwraca | `type` | nie dotyczy |
| `bash` | plik w `$PATH`, `command -v` i `which` dają `/usr/bin/bash` | `/usr/bin/bash`, także `/bin/bash` | `bash` |

## Wnioski

- `type -a` pokazuje wszystkie trafienia w kolejności: alias, funkcja, wbudowane, plik w `$PATH`.
- `command -v` mówi, co uruchomi się teraz.
- `which` zna tylko `$PATH`, więc dla aliasów i wbudowanych daje mylny albo pusty wynik.
- `grep` i `ls` są aliasowane w domyślnym `~/.bashrc` Ubuntu. Dlatego `which` wskazał pliki, a powłoka uruchomiłaby aliasy.
- `echo` i `type` są wbudowane i nie mają pakietu. Plik `/usr/bin/echo` należy do `coreutils-from-uutils`.
