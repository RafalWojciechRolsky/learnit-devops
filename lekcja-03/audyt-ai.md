# Audyt polecenia od asystenta AI

Data: 2026-12-28.

## Polecenie zaproponowane przez model

```bash
find ~ -type f -exec du -h {} + | sort -rh | head -10
```

## Tabela audytu

| Opcja | Co twierdzi model | Co mówi man | Werdykt |
|---|---|---|---|
| `-type f` | wybiera tylko pliki, bez katalogów | `man find`: `f` oznacza regular file | potwierdzona |
| `-exec ... +` | uruchamia `du` dla wielu plików naraz | `man find`: argumenty są dokładane na końcu, wywołań jest znacznie mniej niż plików | potwierdzona |
| `du -h` | pokazuje rozmiar pliku w czytelnej formie | `man du`: rozmiar w formacie czytelnym, ale to disk usage, nie rozmiar pozorny. Do rozmiaru pozornego służy `--apparent-size` | znaczy co innego, niż zakłada model |
| `sort -h` | sortuje rozmiary czytelnie dla człowieka | `man sort`: human numeric sort, np. `1M > 100k` | potwierdzona, rozszerzenie GNU |
| `sort -r` | sortuje malejąco | `man sort`: reverse | potwierdzona |
| `head -10` | bierze pierwsze dziesięć linii | `man head` i `head --help` opisują `-n 10`. Składnia `-10` działa, ale nie jest opisana | przestarzała i nieprzenośna, użyj `-n 10` |

## Uruchomienie w piaskownicy

Pliki testowe: `maly.bin` 1M, `sredni.bin` 2M, `duzy.bin` 3M oraz `sparse.bin` 100M jako plik rzadki.

```bash
find ~/piaskownica/audyt-ai -type f -exec du -h {} + | sort -rh | head -10
```

Wynik:

```text
3.0M    duzy.bin
2.0M    sredni.bin
1.0M    maly.bin
0       sparse.bin
```

## Najważniejszy finding

`du -h` pokazuje zajęte bloki, nie rozmiar pliku. Plik rzadki `sparse.bin` ma 100M rozmiaru pozornego, ale `du -h` pokazuje 0:

```bash
du -h ~/piaskownica/audyt-ai/sparse.bin
du -h --apparent-size ~/piaskownica/audyt-ai/sparse.bin
```

Wynik: `0` oraz `100M`. Polecenie modelu pominęłoby ten plik w rankingu największych, mimo że jest największy.

## Ocena bezpieczeństwa

Polecenie tylko czyta: `find`, `du`, `sort`, `head` nic nie zapisują i nic nie usuwają. Jest bezpieczne poza piaskownicą, ale na całym katalogu domowym może być wolne i wypisywać błędy dostępu. `du` może też mylić rozmiar plików rzadkich. Lepszy wariant to `find ... -printf '%s %p\n' | sort -nr | head -n 10`, ewentualnie z `numfmt` do formatowania rozmiaru.
