# Notatka o cudzysłowach

Data: 2026-12-28. Powłoka: bash.

## Przygotowanie

```bash
PLIKI="*.txt"
KATALOG="katalog ze spacja"
```

W katalogu są `a.txt`, `b.txt` i `katalog ze spacja/plik1.txt`.

## Para 1

Bez cudzysłowów: `echo $PLIKI`
Wynik: `a.txt b.txt`

Z cudzysłowami: `echo "$PLIKI"`
Wynik: `*.txt`

Dlaczego: bez cudzysłowów `*` rozwija się do pasujących nazw plików. W cudzysłowach gwiazdka zostaje zwykłym znakiem, a zmienna nadal się podstawia.

## Para 2

Bez cudzysłowów: `ls $KATALOG`
Wynik: trzy błędy, `ls` próbuje otworzyć `katalog`, `ze` i `spacja`.

Z cudzysłowami: `ls "$KATALOG"`
Wynik: `plik1.txt`

Dlaczego: bez cudzysłowów wartość ze spacjami dzieli się na trzy argumenty. W cudzysłowach `ls` dostaje jedną nazwę katalogu.

## Para 3

Bez cudzysłowów: `cd $KATALOG`
Wynik: `cd: too many arguments`

Z cudzysłowami: `cd "$KATALOG"`
Wynik: wejście do katalogu `katalog ze spacja`

Dlaczego: `cd` przyjmuje jeden argument. Bez cudzysłowów dostaje trzy słowa, w cudzysłowach jedno.

## Para 4

Bez cudzysłowów: `for f in $PLIKI; do echo "-> $f"; done`
Wynik: dwa obiegi, `-> a.txt` i `-> b.txt`

Z cudzysłowami: `for f in "$PLIKI"; do echo "-> $f"; done`
Wynik: jeden obieg, `-> *.txt`

Dlaczego: bez cudzysłowów gwiazdka rozwija się przed pętlą do dwóch nazw plików. W cudzysłowach pętla dostaje jeden tekst `*.txt`.

## Para 5

Bez cudzysłowów: `set -- $PLIKI; echo $#`
Wynik: `2`

Z cudzysłowami: `set -- "$PLIKI"; echo $#`
Wynik: `1`

Dlaczego: `set --` ustawia argumenty pozycyjne ze słów. Bez cudzysłowów są dwa słowa, w cudzysłowach jedno.

## Cichy zły wynik

Która para jest cichym złym wynikiem: para 1.

Wynik: `echo $PLIKI` wypisuje `a.txt b.txt` zamiast `*.txt`.

Dlaczego to groźniejsze niż komunikat błędu: nie ma błędu, więc skrypt działa dalej z inną wartością, niż zakładał. Może zapisać złą konfigurację albo przetworzyć nie te pliki. Błąd zatrzymuje i ostrzega, a cichy zły wynik nie.
