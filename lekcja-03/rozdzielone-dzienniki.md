# Rozdzielone dzienniki

Data: 2026-12-28. Powłoka: bash.

## Wariant 1: oba strumienie na ekran

`ls istnieje nieistnieje`

Na ekranie widać wynik i błąd razem. Trudno je rozróżnić, bo oba strumienie idą do terminala.

## Wariant 2: stdout do pliku, stderr na ekran

`ls istnieje nieistnieje > wyniki.txt`

Na ekranie: tylko błąd.
W pliku: `istnieje:` i `plik.txt`, 19 bajtów.
Dlaczego: `>` przekierowuje tylko stdout, stderr zostaje na ekranie.

## Wariant 3: stdout na ekran, stderr do pliku

`ls istnieje nieistnieje 2> bledy.txt`

Na ekranie: wynik.
W pliku: błąd, 59 bajtów.
Dlaczego: `2>` przekierowuje tylko stderr.

## Wariant 4: oba do jednego pliku

`ls istnieje nieistnieje > wszystko.txt 2>&1`

Na ekranie: nic.
W pliku: błąd i wynik, 78 bajtów, czyli 59 + 19.
Dlaczego: `2>&1` wysyła stderr tam, gdzie w tej chwili wskazuje stdout, czyli do pliku.

## Jak rozpoznać wariant

- `>` zmienia tylko stdout.
- `2>` zmienia tylko stderr.
- `2>&1` kopiuje cel stdout dla stderr.
- Kolejność ma znaczenie. `> plik 2>&1` daje oba w pliku. `2>&1 > plik` zostawia błąd na ekranie, bo `2>&1` kopiuje stary cel stdout, czyli terminal.
- Trzy pliki mają różną zawartość i różne rozmiary: 19 B, 59 B i 78 B.
