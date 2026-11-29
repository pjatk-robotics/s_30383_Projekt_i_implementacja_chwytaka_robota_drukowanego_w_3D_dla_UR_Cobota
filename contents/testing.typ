= Plan testowania i walidacji

== Zakres testów

Testy obejmują weryfikację:
+ Funkcjonalności sterowania chwytakiem (zakresy kątów, precyzja szerokości)
+ Stabilności komunikacji Bluetooth (utrata pakietów, timeout)
+ Niezawodności systemu (cykle powtarzalne bez błędów)
+ Wydajności (czas transferu, opóźnienie odpowiedzi)

== Test 1: Zakres i precyzja ruchu serwa

=== Cel
Weryfikacja kalibracji chwytaka w bezpiecznym zakresie rozstawu palców 51--70 mm. Nie testuje się pełnego elektrycznego zakresu 0°--180°, ponieważ mechaniczne ograniczenia orczyków i cięgien mogą doprowadzić do ich uszkodzenia.

=== Procedura
1. Sprawdzić mocowanie serwa, orczyków i cięgien. Usunąć twardy detal z chwytaka i upewnić się, że nic nie blokuje palców.
2. Do kalibracji uruchomić sam terminal `python gripper_terminal.py`; nie uruchamiać jednocześnie programu `main.py`, który korzysta z tego samego portu Bluetooth.
3. Rozpocząć od komendy `GRAB 60`. Następnie zmieniać zadaną szerokość krokami co 1 mm w stronę 70 mm, wrócić do 60 mm, a potem krokami co 1 mm sprawdzić kierunek do 51 mm.
4. Po każdej komendzie poczekać na zatrzymanie serwa i obserwować mechanizm. Zmierzyć rozstaw palców suwmiarką dopiero po zatrzymaniu, trzymając dłonie poza strefą ruchu.
5. Przerwać próbę natychmiast, jeśli pojawi się opór, trzask, nadmierne drgania lub uginanie elementów. Nie ponawiać ruchu w kierunku, w którym wystąpił problem; obniżyć odpowiedni limit mechaniczny. Nie wkładać suwmiarki ani palców pomiędzy poruszające się szczęki.
6. Zapisać zadaną szerokość, zmierzoną szerokość i obserwacje dla każdej pozycji pomiarowej.

=== Kryteria akceptacji
- Ruch pozostaje w zakresie 51--70 mm; nie wysyła się bezpośrednich poleceń ustawiających kąt poza zakresem mechanicznym.
- Brak trzasków, blokowania, nadmiernych drgań i widocznego uginania orczyków lub cięgien.
- Rzeczywisty rozstaw jest zgodny z wartością zadaną w granicach tolerancji ustalonej po kalibracji.
- Pozycja maksymalnego otwarcia nie przekracza 70 mm.

=== Wyniki (do uzupełnienia po testach)
```
Szerokość zadana (mm) | Szerokość zmierzona (mm) | Obserwacje | Status
----------------------|--------------------------|------------|--------
51                    | ?                        | ?          |
55                    | ?                        | ?          |
60                    | ?                        | ?          |
65                    | ?                        | ?          |
70                    | ?                        | ?          |
```

== Test 2: Dokładność chwytania

=== Cel
Weryfikacja, że chwytak może precyzyjnie uchwycić obiekty o różnych szerokościach bez upuszczenia.

=== Procedura
1. Przygotować obiekty testowe mieszczące się w bezpiecznym zakresie chwytaka, w tym kostkę o boku 58 mm.
2. Dla każdego obiektu:
   - Ustawić wartość chwytu mieszczącą się w zakresie 51--70 mm i wysłać komendę `GRAB [szerokość]`.
   - Sprawdzić chwyt przy małym uniesieniu, bez wkładania dłoni pod detal.
   - Zwiększać wysokość dopiero po potwierdzeniu stabilnego chwytu.
3. Powtórzyć próbę dla kostki 58 mm co najmniej 10 razy.

=== Kryteria akceptacji
- Wszystkie detale chwytnięte bez upuszczenia (80% sukcesów dla każdej szerokości)
- Brak uszkodzeń palców lub detalu
- Łatwe otwieranie palców komendą RELEASE

=== Wyniki (do uzupełnienia)
```
Szerokość (mm) | Chwycenia (10) | Udane (%) | Uwagi
----------------|---|---|---
      51        | ? |   |
      55        | ? |   |
      58        | ? |   |
      65        | ? |   |
      70        | ? |   |
```

== Test 3: Stabilność komunikacji Bluetooth

=== Cel
Weryfikacja, że połączenie Bluetooth jest niezawodne przez 100 cykli bez przerwań lub utraty danych.

=== Procedura
1. Uruchomić terminal Python (`gripper_terminal.py`)
2. Wysłać 100 komend w pętli:
   ```bash
   for i in {1..100}; do
     echo "GRAB 65" >> commands.txt
     echo "RELEASE" >> commands.txt
   done
   ```
3. Zaobserwować, czy wszystkie komendy zostały wykonane bez błędów
4. Zmierzyć czasy odpowiedzi dla każdej komendy

=== Kryteria akceptacji
- 100% niezawodność (brak timeoutów)
- Średni czas odpowiedzi $<250$ ms
- Brak rozłączeń w trakcie testu (pin STATE pozostaje LOW)

=== Wyniki (do uzupełnienia)
```
Test | Liczba komend | Błędy | Średni czas (ms) | Status
-----|---|---|---|---
  1  | 200 |  ? |  ? |
  2  | 200 |  ? |  ? |
  3  | 200 |  ? |  ? |
```

== Test 4: Czas przejścia i wydajność

=== Cel
Zmierzenie czasu wykonania typowych scenariuszy pick-and-place.

=== Procedura
1. Wykonać cykl: ZERO → GRAB 65 → (pauza 1s) → RELEASE
2. Zmierzyć całkowity czas od wysłania pierwszej komendy do potwierdzenia ostatniej
3. Powtórzyć 10 razy i obliczyć średnią

=== Kryteria akceptacji
- Cykl pick-and-place $<2$ sekund (bez pauzy)
- Konsystentność $<±100$ ms między cyklami

=== Wyniki (do uzupełnienia)
```
Cykl | Czas (s) | Notatki
-----|---|---
  1  |   ?   |
  2  |   ?   |
  3  |   ?   |
 ... |   ?   |
 10  |   ?   |
Średnia: ?
```

== Test 5: Bezpieczeństwo --- timeout połączenia

=== Cel
Weryfikacja, że w razie utraty połączenia Bluetooth chwytak powraca do bezpiecznej pozycji.

=== Procedura
1. Wysłać komendę `GRAB 65`
2. Czekać aż chwytak przyjmie pozycję
3. Fizycznie wyłączyć moduł Bluetooth (odłączyć zasilanie lub opuścić zasięg)
4. Zaobserwować, czy chwytak powraca do pozycji bezpiecznej (ZERO)
5. Ponownie sparować i wysłać RELEASE

=== Kryteria akceptacji
- Chwytak nie uszkadza się w wyniku braku zasilania
- Po przywróceniu połączenia system jest gotowy do nowych komend
- Dioda LED miga (brak połączenia)

=== Wyniki (do uzupełnienia)
```
Test | Wynik | Status
-----|---|---
Timeout 1 | Chwytak zwolnił (TAK/NIE) |
Timeout 2 | Możliwość reconnectu (TAK/NIE) |
```

== Test 6: Ręczne budowanie wieży z trzech kostek

=== Cel
Weryfikacja powtarzalnego przenoszenia kostek o nominalnym boku 58 mm i ręcznego ułożenia wieży z trzech elementów.

=== Procedura
1. Uruchomić program `main.py` i sprawdzić połączenie z robotem oraz chwytakiem.
2. Umieścić jedną kostkę w wyznaczonym miejscu pobrania.
3. Za pomocą klawiatury ustawić chwytak, pobrać kostkę, przenieść ją i odłożyć w miejscu budowania wieży.
4. Po każdym cyklu umieścić następną kostkę w tym samym miejscu pobrania.
5. Powtarzać cykl do uzyskania trzech warstw; obserwować stabilność chwytu i ułożenie każdej kostki.

=== Kryteria akceptacji
- Wszystkie trzy kostki przeniesione bez upuszczenia ani kolizji.
- Wieża pozostaje stabilna po odłożeniu trzeciej kostki.
- Nominalna wysokość wieży wynosi 174 mm; wynik pomiaru i odchylenia należy zapisać.
- Powtórzyć próbę co najmniej 10 razy i odnotować nieudane cykle.

== Raport końcowy

Po ukończeniu wszystkich testów należy:
1. Zebrać wyniki w tabeli porównawczej
2. Zidentyfikować wszelkie anomalie lub obszary do poprawy
3. Dokumentować wszelkie modyfikacje kodu, które były konieczne
4. Sformułować wnioski dotyczące przydatności rozwiązania do ręcznego i automatycznego procesu pick-and-place
