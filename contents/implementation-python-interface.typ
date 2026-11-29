= Implementacja oprogramowania --- interfejs Python

== Architektura

Program `main.py` koordynuje sterowanie robotem UR Cobot i chwytakiem. Z klawiatury operator steruje ruchem robota, a komendy otwarcia, zamknięcia i ustawienia szerokości chwytaka są przekazywane przez `gripper_terminal.py` do mikrokontrolera za pośrednictwem Bluetooth SPP.

Komunikacja z robotem wykorzystuje URScript do wykonywania ruchów oraz RTDE do odczytu aktualnej pozycji TCP. Pozycje robocze zapisane klawiszami `P` i `O` są przechowywane w pliku `positions.json`.

== Sterowanie z klawiatury

#table(
 columns: (auto, 1fr),
 align: (left, left),
 [*Klawisze*], [*Działanie*],
 [`W` / `S`, `A` / `D`, `Q` / `E`, `R` / `F`, `T` / `G`, `Y` / `H`], [Ręczne sterowanie sześcioma stawami robota],
 [`J`], [Chwyt kostki z aktualnie ustawioną szerokością],
 [`K`], [Otwarcie palców],
 [`L`], [Powrót chwytaka do pozycji zerowej],
 [`U` / `I`], [Zmniejszenie / zwiększenie zadanej szerokości chwytu],
 [`P`], [Zapis aktualnej pozycji TCP jako bazowej pozycji pobrania],
 [`O`], [Zapis aktualnej pozycji TCP jako bazowej pozycji odłożenia],
 [`1`], [Uruchomienie zaprogramowanej sekwencji budowania wieży],
 [Spacja], [Zatrzymanie automatyzacji],
 [`Esc`], [Zatrzymanie robota i zakończenie programu],
)

W ręcznym scenariuszu operator przemieszcza jedną kostkę, otwiera i zamyka chwytak odpowiednimi klawiszami, a po odłożeniu kostki podstawia następną w to samo miejsce pobrania. Czynności powtarza do ułożenia trzech warstw. Wartość szerokości chwytu należy ustawić i zweryfikować na fizycznym stanowisku.

== Obliczenia położeń kostek

Przyjęty bok kostki wynosi 58 mm, czyli 0,058 m, ponieważ współrzędne robota są wyrażane w metrach. Dla automatycznej sekwencji kolejne pozycje pobrania są przesuwane wzdłuż skonfigurowanej osi o wielokrotność boku kostki. Pozycje kolejnych warstw wieży są wyznaczane przez dodanie do bazowej wysokości wartości 0 m, 0,058 m i 0,116 m. Nominalna wysokość trzech ułożonych warstw wynosi 0,174 m.

Obliczenia nie wykorzystują pomiaru z czujnika. Zakładają niezmienny wymiar kostki, prawidłowe ustawienie punktów TCP i brak przesunięcia wcześniej odłożonych elementów. Operator powinien obserwować proces i przerwać ruch, jeśli ułożenie odbiega od założeń.

== Ograniczenia trybu automatycznego

Klawisz `1` uruchamia trzy kolejne cykle pobrania i odłożenia. W tej sekwencji program zakłada, że trzy kostki są już ułożone w miejscu pobrania w odstępach równych 58 mm. Program nie oczekuje na ręczne uzupełnienie jednej pozycji pobrania pomiędzy cyklami. Jeżeli kostki są podawane pojedynczo w to samo miejsce, należy używać ręcznego sterowania z klawiatury opisanego w UC-01.

== Uruchomienie i połączenie z chwytakiem

Uruchomienie całego stanowiska:
```bash
python main.py
```

Program łączy się z robotem, uruchamia terminal chwytaka, a następnie oczekuje na polecenia z klawiatury. Terminal wykrywa port szeregowy Bluetooth i używa łącza SPP do komunikacji z mikrokontrolerem.

Sam terminal chwytaka można uruchomić oddzielnie w celu diagnostyki:
```bash
python gripper_terminal.py
```

Wymagane pakiety Python są wymienione w pliku `requirements.txt`.
