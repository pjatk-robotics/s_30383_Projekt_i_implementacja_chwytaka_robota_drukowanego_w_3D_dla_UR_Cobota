= Implementacja oprogramowania --- interfejs Python

== Architektura

Program `main.py` koordynuje sterowanie robotem i chwytakiem. Sterowanie ręczne przekazuje prędkości stawów robota; komendy chwytaka są przekazywane przez `gripper_terminal.py` do mikrokontrolera przez port szeregowy Bluetooth.

Warstwa `cobot/ur.py` wysyła polecenia ruchu robota i odczytuje pozycję TCP. Pozycje zapisane klawiszami `P` i `O` są przechowywane w `positions.json`.

W konfiguracji programu wpisano model `UR7e`, ale repozytorium nie potwierdza modelu fizycznie użytego robota ani wersji PolyScope. Z tego powodu praca nie podaje parametrów obciążenia narzędzia ani ustawień TCP jako zweryfikowanych danych stanowiska.

== Sterowanie z klawiatury

#table(
 columns: (auto, 1fr),
 align: (left, left),
 [*Klawisze*], [*Działanie*],
 [`W` / `S`, `A` / `D`, `Q` / `E`, `R` / `F`, `T` / `G`, `Y` / `H`], [Ręczne sterowanie sześcioma stawami robota],
 [`J`], [Wysłanie `GRAB` z aktualną szerokością],
 [`K`], [Wysłanie `RELEASE`],
 [`L`], [Wysłanie `ZERO` (kąt 137°)],
 [`U` / `I`], [Zmniejszenie / zwiększenie zadanej szerokości chwytu],
 [`P`], [Zapis aktualnej pozycji TCP jako bazowej pozycji pobrania],
 [`O`], [Zapis aktualnej pozycji TCP jako bazowej pozycji odłożenia],
 [`1`], [Uruchomienie zaprogramowanej sekwencji budowania wieży],
 [Spacja], [Zatrzymanie automatyzacji],
 [`Esc`], [Zatrzymanie robota i zakończenie programu],
)

W ręcznym scenariuszu operator pobiera pojedynczą kostkę, przenosi ją sterując robotem z klawiatury, a po odłożeniu podstawia następną w to samo miejsce pobrania. Program przyjmuje nastawy szerokości 52--72 mm; dokładność rzeczywistego rozstawu należy ocenić na podstawie pomiarów. Kostki są demonstracyjne; przy innych obiektach operator powinien ocenić ich kształt i stabilność chwytu.

== Obliczenia położeń kostek

Kostki o nominalnym boku 58 mm są detalami demonstracyjnymi, a nie jedynym przedmiotem przeznaczonym do chwytania. W konfiguracji programu wymiar 58 mm zapisano jako 0,058 m. W demonstracyjnej sekwencji kolejne pozycje pobrania są przesuwane wzdłuż skonfigurowanej osi i kierunku o wielokrotność tej wartości. Pozycje odkładania są przesuwane w osi Z o 0 m, 0,058 m i 0,116 m; nominalna wysokość trzech warstw wynosi 0,174 m.

Wyliczenie pozycji nie wykorzystuje czujnika kostki ani stosu. Zakłada nominalny wymiar kostki, poprawnie zapisane pozycje TCP i brak przesunięcia wcześniej odłożonych elementów. Są to założenia sekwencji, a nie potwierdzone parametry rzeczywistego stanowiska.

== Ograniczenia trybu automatycznego

Klawisz `1` domyślnie uruchamia trzy cykle. Sekwencja oczekuje kostek w kolejnych pozycjach pobrania oddalonych o 58 mm; nie zatrzymuje się w celu uzupełnienia jednej wspólnej pozycji. Dla podawania pojedynczej kostki w to samo miejsce należy użyć sterowania ręcznego opisanego w UC-01.

== Uruchomienie i połączenie z chwytakiem

Uruchomienie całego stanowiska:
```bash
python main.py
```

Program nawiązuje połączenie z robotem, uruchamia terminal chwytaka i oczekuje na polecenia z klawiatury. Terminal wyszukuje port szeregowy na podstawie opisu portu, a przy jednym dostępnym porcie używa go jako domyślnego.

Sam terminal chwytaka można uruchomić oddzielnie w celu diagnostyki:
```bash
python gripper_terminal.py
```

Wymagane pakiety Python są wymienione w pliku `requirements.txt`.
