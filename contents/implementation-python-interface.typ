#pagebreak(weak: true)
== Aplikacja sterująca robotem UR7e i~chwytakiem

=== Połączenie komputera z~robotem i~chwytakiem

Aby podnieść kostkę, robot musi najpierw ustawić chwytak w~miejscu pobrania. Dopiero wtedy można zamknąć palce i~unieść ramię. Do powiązania ruchów robota z~pracą chwytaka napisano w~języku Python aplikację wykorzystującą autorską bibliotekę `cobot`.

Komputer łączy się ze sterownikiem robota UR7e przez sieć Ethernet, a~z mikrokontrolerem chwytaka przez łącze Bluetooth. Oba połączenia wykorzystywane są przy sterowaniu ręcznym oraz podczas automatycznego układania kostek. Na rysunku~#ref(<sterowanie-stanowiskiem>, supplement: none) przedstawiono sposób przekazywania poleceń między modułami biblioteki a~urządzeniami.

#figure(
  kind: image,
  caption: [Połączenia między modułami biblioteki `cobot`, robotem i chwytakiem],
)[
  #let element(body) = block(
    width: 100%, inset: 5pt, stroke: 0.6pt, radius: 2pt,
    align(center, body),
  )
  #set text(size: 10pt)
  #grid(
    columns: (1fr, 1fr), column-gutter: 5mm, row-gutter: 3pt,
    align: center + horizon,
    grid.cell(colspan: 2, element[Obsługa stanowiska (`station.py`) \
      Sterowanie ręczne (`manual.py`) i sekwencja automatyczna (`automation.py`)]),
    [↕], [↓],
    element[Obsługa robota (`ur.py`)], element[Obsługa chwytaka (`gripper.py`)],
    [↓ Polecenia URScript], [↓ Polecenia tekstowe],
    [↑ Pozycja TCP przez RTDE], element[Terminal (`terminal.py`)],
    element[Sterownik robota UR7e], [↕ Łącze Bluetooth],
    [], element[Moduł HC-05],
    [], [↕ Transmisja szeregowa],
    [], element[Mikrokontroler ATmega328P],
    [], [↓ Sygnał sterujący (D10)],
    [], element[Serwomechanizm MG996R],
  )
  #align(center, text(size: 9pt)[Opracowanie własne.])
] <sterowanie-stanowiskiem>

Do uruchomienia aplikacji przygotowano dwa skrypty. W~skrypcie `main.py` podano model robota i~parametry połączenia oraz przyjęto, że kostki będą pobierane kolejno z~rzędu. Skrypt `main_stack.py` umożliwia pobieranie kostek ze stosu przez zmianę osi i~zwrotu przesunięcia kolejnych punktów pobrania.

W~obu przypadkach funkcja `run_station()` z~modułu `station.py` nawiązuje połączenie z~robotem, uruchamia terminal chwytaka i~rozpoczyna obsługę klawiatury.

=== Komunikacja z~chwytakiem

Do sprawdzenia działania chwytaka bez uruchamiania programu obsługującego robota można wykorzystać sam terminal. Po sparowaniu modułu HC-05 z~komputerem terminal wyszukuje port szeregowy na podstawie jego nazwy, opisu i~nazwy producenta. Jeżeli żaden z~opisów nie odpowiada szukanym nazwom, a~na komputerze dostępny jest tylko jeden port, program wybiera ten port. Do obsługi portu w~module `terminal.py` wykorzystano bibliotekę `pyserial`.

Podczas pracy całego stanowiska klasa `GripperTerminal` z~modułu `gripper.py` uruchamia skrypt `gripper_terminal.py` jako osobny proces. Polecenia wysyłane na standardowe wejście procesu mają taką samą postać jak polecenia wpisywane w~terminalu.

Początkowa nastawa szerokości chwytu w~aplikacji wynosi 52~mm. Operator może ją zmieniać w~zakresie od 52 do 72~mm. Przed przekazaniem polecenia `WIDTH` lub `GRAB` z~argumentem do terminala program sprawdza, czy podana wartość mieści się w~tym zakresie (listing~#ref(<kod-zakres>, supplement: none)).

#figure(
  kind: raw,
  supplement: [Listing],
  caption: [Sprawdzanie zakresu nastaw w module `gripper.py`],
)[
  #block(width: 100%, breakable: false, fill: rgb("#f4f5f6"), inset: 6pt)[
    #set align(left)
    #set par(justify: false, leading: 0.45em)
    ```python
    @staticmethod
    def _validate_width(width):
        width = float(width)
        if not GRIPPER_MIN_WIDTH <= width <= GRIPPER_MAX_WIDTH:
            raise ValueError(
                f"Szerokość chwytaka musi być w zakresie "
                f"{GRIPPER_MIN_WIDTH:g}-{GRIPPER_MAX_WIDTH:g} mm."
            )
        return width
    ```
  ]
] <kod-zakres>

Jeżeli szerokość jest mniejsza od `GRIPPER_MIN_WIDTH` lub większa od `GRIPPER_MAX_WIDTH`, program zgłasza wyjątek `ValueError`. Polecenie nie trafia wówczas do terminala.

Przy bezpośrednim wpisywaniu poleceń terminal sprawdza, czy po `WIDTH` podano liczbę. W~przypadku `GRAB` można pominąć argument i~wykorzystać szerokość zapamiętaną przez mikrokontroler. Odpowiedzi odbierane są w~osobnym wątku i~wyświetlane w~oknie terminala. Program sterujący ruchem robota nie odczytuje tych odpowiedzi.

=== Sterowanie ręczne

Do sterowania ramieniem robota i~chwytakiem wykorzystano klawiaturę. Każdemu z~sześciu przegubów robota przypisano parę klawiszy. Naciśnięcie pierwszego z~nich powoduje obrót przegubu w~kierunku dodatnim, a~drugiego w~kierunku ujemnym. Przypisanie klawiszy przedstawiono w~tabeli~#ref(<tab-klawiatura>, supplement: none).

#figure(
  kind: table,
  caption: [Funkcje klawiszy w aplikacji sterującej stanowiskiem],
)[
  #table(
    columns: (2fr, 3fr),
    align: (left, left),
    [*Klawisze*], [*Działanie*],
    [`W` i `S`, `A` i `D`, `Q` i `E`, `R` i `F`, `T` i `G`, `Y` i `H`], [Sterowanie kolejno przegubami od 1 do 6],
    [`U` i `I`], [Zmniejszenie lub zwiększenie nastawy o~1~mm i~wysłanie `WIDTH`],
    [`J`], [Wysłanie `GRAB` z aktualną nastawą],
    [`K`], [Zwolnienie chwytu poleceniem `RELEASE`],
    [`L`], [Pełne otwarcie poleceniem `ZERO`],
    [`P` i `O`], [Zapis pozycji bazowych pobrania i~odłożenia],
    [`1`], [Rozpoczęcie sekwencji automatycznej],
    [Spacja], [Podczas sekwencji żądanie jej przerwania. Poza sekwencją ręczne prowadzenie robota przy wciśniętym klawiszu],
    [`Esc`], [Przerwanie sekwencji, jeżeli trwa, i zakończenie pracy aplikacji],
  )
  #align(center, text(size: 9pt)[Opracowanie własne.])
] <tab-klawiatura>

Do wykrywania naciśnięć i~zwolnień klawiszy zastosowano bibliotekę `pynput`. Na podstawie zbioru wciśniętych klawiszy klasa `KeyboardController` z~modułu `manual.py` wyznacza prędkości kątowe poszczególnych przegubów. Jeżeli co najmniej jedna z~sześciu prędkości jest różna od zera, program przesyła do sterownika robota polecenie `speedj` z~obliczonym wektorem prędkości.

#block(breakable: false)[
Przy ustawianiu chwytaka w~miejscu pobrania lub odłożenia przedmiotu można także prowadzić ramię robota ręką. Po naciśnięciu spacji program wstrzymuje wysyłanie prędkości przegubów i~wywołuje `freedrive_mode()`. Zwolnienie klawisza powoduje wywołanie `end_freedrive_mode()` i~powrót do sterowania z~klawiatury.
]

=== Odczyt i~zapis pozycji roboczych

Aby robot mógł powrócić do pozycji, w~której operator ustawił chwytak, potrzebne są współrzędne punktu TCP i~orientacja narzędzia. Do odczytu tych wielkości wykorzystano interfejs wymiany danych w~czasie rzeczywistym (ang. _Real-Time Data Exchange_, RTDE). W~module `ur.py` polecenia ruchu w~języku URScript przesyłane są przez port 30002, natomiast dane o~pozycji narzędzia odbierane są przez port 30004.

Przy każdym wywołaniu metody `get_actual_tcp_pose()` program nawiązuje połączenie ze sterownikiem, uzgadnia drugą wersję protokołu RTDE i~wybiera pole `actual_TCP_pose`. W~odpowiedzi otrzymuje identyfikator zestawu danych. Sposób odczytania pozycji z~pakietu oznaczonego literą `U` przedstawiono w~listingu~#ref(<kod-rtde>, supplement: none).

#figure(
  kind: raw,
  supplement: [Listing],
  caption: [Odczyt położenia i orientacji narzędzia z pakietu RTDE],
)[
  #block(width: 100%, breakable: false, fill: rgb("#f4f5f6"), inset: 6pt)[
    #set align(left)
    #set par(justify: false, leading: 0.45em)
    ```python
    if packet_type == b"U":
        if not payload or payload[0] != recipe_id:
            continue
        values = struct.unpack(">6d", payload[1:49])
        return Pose(*values)
    ```
  ]
] <kod-rtde>

Pierwszy bajt danych zawiera identyfikator zestawu. Jeżeli jest on zgodny z~otrzymanym wcześniej identyfikatorem, z~kolejnych 48 bajtów odczytywanych jest sześć liczb zmiennoprzecinkowych podwójnej precyzji. Pierwsze trzy określają współrzędne punktu TCP w~metrach, a~pozostałe są składowymi wektora obrotu wyrażonego w~radianach.

Odczytaną w~ten sposób pozycję można zapisać jako pozycję pobrania pierwszej kostki (`pickup_base`) lub jej odłożenia (`dropoff_base`). W~tym celu w~klasie `PositionStore` wykorzystano plik `positions.json`. Przy zmianie jednej pozycji druga pozostaje zachowana. Obie są dostępne po ponownym uruchomieniu programu.

=== Wyznaczanie punktów pobrania i~odłożenia

Przy układaniu kostek jedna na drugiej miejsce odłożenia każdej kolejnej kostki znajduje się o~długość jej krawędzi wyżej niż poprzednie. Zamiast zapisywać pozycję robota dla każdej kostki, można zatem obliczyć ją na podstawie pozycji odłożenia pierwszej kostki. W~podobny sposób wyznaczane są pozycje pobrania.

Obliczenia te wykonuje metoda `run()` klasy `TowerBuilder` z~modułu `automation.py`. Numerację cykli rozpoczęto od zera, dlatego w~pierwszym cyklu pozycje pobrania i~odłożenia pokrywają się z~pozycjami bazowymi (listing~#ref(<kod-punkty>, supplement: none)).

#figure(
  kind: raw,
  supplement: [Listing],
  caption: [Wyznaczanie pozycji pobrania i odłożenia w metodzie `TowerBuilder.run()`],
)[
  #block(width: 100%, breakable: false, fill: rgb("#f4f5f6"), inset: 6pt)[
    #set align(left)
    #set par(justify: false, leading: 0.45em)
    ```python
    for index in range(self.block_count):
        self._check_stop()
        pickup_target = self._offset(
            pickup,
            **{
                self.pickup_axis:
                    self.block_size * index * self.pickup_direction
            },
        )
        place_target = self._offset(
            dropoff,
            z=self.block_size * index,
        )
    ```
  ]
] <kod-punkty>

#block(breakable: false)[
Dla kostek o~nominalnej długości krawędzi 58~mm przyjęto `block_size` równy 0,058~m. W~celu wyznaczenia kolejnego punktu pobrania metoda `_offset()` zmienia współrzędną wskazaną przez `pickup_axis`. Znak przesunięcia zależy od wartości `pickup_direction`. Dla punktu odłożenia zwiększana jest zawsze współrzędna Z. Orientacja narzędzia w~każdym z~tych punktów pozostaje taka sama jak w~odpowiedniej pozycji bazowej.
]

W~tabeli~#ref(<tab-przesuniecia>, supplement: none) przedstawiono przesunięcia dla obu sposobów pobierania kostek. W~przypadku kostek ustawionych w~rzędzie kolejne punkty pobrania są przesunięte wzdłuż osi X. Przy pobieraniu ze stosu pierwsza kostka znajduje się na jego szczycie i~z każdym cyklem wysokość pobrania maleje.

#figure(
  kind: table,
  caption: [Przesunięcia punktu TCP względem pozycji bazowych],
)[
  #table(
    columns: (1.7fr, 1fr, 1fr, 1fr),
    align: (left, center, center, center),
    [*Operacja i oś*], [*Cykl 1*], [*Cykl 2*], [*Cykl 3*],
    [Pobranie z rzędu (X)], [0 mm], [+58 mm], [+116 mm],
    [Pobranie ze stosu (Z)], [0 mm], [−58 mm], [−116 mm],
    [Odłożenie (Z)], [0 mm], [+58 mm], [+116 mm],
  )
  #align(center, text(size: 9pt)[Opracowanie własne.])
] <tab-przesuniecia>

W~obu przypadkach punkt odłożenia trzeciej kostki znajduje się 116~mm nad punktem odłożenia pierwszej. Wysokość stosu trzech kostek wynosi nominalnie 174~mm.

=== Przebieg cyklu i~kontrola pozycji robota

Do każdego z~wyznaczonych punktów robot zbliża się od góry. W~tym celu nad punktem pobrania i~nad punktem odłożenia wyznaczono po jednym punkcie podejścia, zwiększając współrzędną Z~o 0,10~m. W~module `station.py` przyjęto prędkość zadaną 0,05~m/s oraz przyspieszenie zadane 0,20~m/s². Na jeden cykl przypada sześć ruchów liniowych robota i~trzy polecenia wysłane do chwytaka (listing~#ref(<kod-cykl>, supplement: none)).

#figure(
  kind: raw,
  supplement: [Listing],
  caption: [Ruchy robota i polecenia chwytaka podczas przenoszenia jednej kostki],
)[
  #block(width: 100%, breakable: false, fill: rgb("#f4f5f6"), inset: 6pt)[
    #set align(left)
    #set par(justify: false, leading: 0.45em)
    ```python
    self._move(pickup_approach)
    self.gripper.release()
    self._wait_for_gripper()
    self._move(pickup_target)
    self.gripper.grab(self.grip_width)
    self._wait_for_gripper()
    self._move(pickup_approach)
    self._move(place_approach)
    self._move(place_target)
    self.gripper.release()
    self._wait_for_gripper()
    self._move(place_approach)
    ```
  ]
] <kod-cykl>

Po ustawieniu robota nad kostką program wysyła polecenie `RELEASE`. Stopień otwarcia palców zależy od poprzedniego położenia orczyka, ponieważ nastawa kąta zwiększa się najwyżej o~40°. Następnie chwytak opuszczany jest do punktu pobrania. Polecenie `GRAB` przekazuje mikrokontrolerowi szerokość chwytu ustaloną przy tworzeniu obiektu `TowerBuilder`.

Po zamknięciu palców robot podnosi chwytak do punktu podejścia, przenosi go nad miejsce odłożenia i~opuszcza. Ponowne wysłanie `RELEASE` powoduje zwolnienie chwytu. Ostatnim ruchem w~cyklu jest uniesienie chwytaka nad odłożoną kostkę.

Po każdym z~trzech poleceń metoda `_wait_for_gripper()` odmierza jedną sekundę, o~ile operator nie przerwie sekwencji. W~przypadku ruchu ramienia czas oczekiwania zależy od odległości między punktami i~zadanej prędkości. Po wysłaniu polecenia `movel` metoda `_move()` odczekuje obliczony czas, co najmniej 0,1~s, po czym odczytuje pozycję narzędzia ze sterownika.

Chwytak może znaleźć się w~zadanym punkcie i~nadal być obrócony względem przedmiotu. Z~tego względu program sprawdza jednocześnie położenie punktu TCP oraz orientację narzędzia. Oba warunki przedstawiono w~listingu~#ref(<kod-pozycja>, supplement: none).

#figure(
  kind: raw,
  supplement: [Listing],
  caption: [Sprawdzanie, czy narzędzie osiągnęło zadaną pozycję],
)[
  #block(width: 100%, breakable: false, fill: rgb("#f4f5f6"), inset: 6pt)[
    #set align(left)
    #set par(justify: false, leading: 0.45em)
    ```python
    @staticmethod
    def _is_pose_reached(actual_pose, target_pose):
        linear_error = math.sqrt(
            (actual_pose.x - target_pose.x) ** 2
            + (actual_pose.y - target_pose.y) ** 2
            + (actual_pose.z - target_pose.z) ** 2
        )
        return (
            linear_error <= POSITION_REACHED_TOLERANCE
            and TowerBuilder._orientation_distance(
                actual_pose, target_pose
            ) <= ORIENTATION_REACHED_TOLERANCE
        )
    ```
  ]
] <kod-pozycja>

Program oblicza odległość euklidesową między bieżącym a~zadanym położeniem punktu TCP. Obie orientacje narzędzia przedstawia za pomocą kwaternionów i~wyznacza kąt najkrótszego obrotu między nimi. Program przechodzi do następnej czynności, gdy odległość nie przekracza 10~mm, a~kąt 0,05~rad. Wartości te określają dopuszczalne w~programie odchylenia od pozycji docelowej. Dokładność pozycjonowania robota można ocenić w~odrębnym pomiarze.

Od chwili zakończenia wstępnego oczekiwania program ma 5~s na sprawdzenie obu warunków. Jeżeli po upływie tego czasu odczytana pozycja nadal wykracza poza przyjęte granice, program wysyła polecenie zatrzymania ruchu liniowego i~zgłasza błąd.
