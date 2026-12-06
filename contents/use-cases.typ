= Przypadki użycia

W rozdziale przedstawiono interakcje operatora z robotem UR Cobot i chwytakiem. Kod programu przewiduje sterowanie robotem z klawiatury i komunikację szeregową chwytaka przez Bluetooth. Według informacji autora stanowiska zastosowano moduł SPP-C, opisywany jako zamiennik HC-05/HC-06.

== UC-01: Ręczne przenoszenie kostki i budowanie wieży

*Aktor główny:* Operator stanowiska.

*Warunek początkowy:* Robot i chwytak są uruchomione, stanowisko jest wolne od przeszkód, a detal znajduje się w wyznaczonym miejscu pobrania. W scenariuszu demonstracyjnym jest to kostka sześcienna o nominalnym boku 58 mm; kostka pokazuje działanie robota i nie stanowi jedynego przedmiotu, do którego przeznaczono chwytak. Program przyjmuje nastawy szerokości 52--72 mm; przydatność chwytaka do konkretnego detalu zależy także od jego geometrii i stabilności.

*Scenariusz podstawowy:*
1. Operator uruchamia program sterujący i upewnia się, że robot oraz chwytak są gotowe do pracy.
2. Za pomocą klawiatury operator ustawia robota nad kostką w miejscu pobrania.
3. Operator otwiera chwytak, opuszcza go do pozycji chwytu i zamyka palce na kostce.
4. Operator steruje robotem z klawiatury, przenosi kostkę nad miejsce odkładania i ustawia ją na podłożu albo na wcześniej odłożonej kostce.
5. Operator otwiera chwytak i odsuwa go od kostki.
6. Jeżeli wieża nie ma jeszcze trzech elementów, operator umieszcza następną kostkę w tym samym miejscu pobrania i powtarza kroki 2--5.
7. Po odłożeniu trzeciej kostki operator kończy cykl.

*Rezultat oczekiwany:* W demonstracji po trzech cyklach trzy kostki powinny tworzyć wieżę o nominalnej wysokości 174 mm (3 × 58 mm), o ile ich rzeczywiste wymiary odpowiadają wartości nominalnej. Kostki służą do pokazania przykładowego zadania robota. Stabilność i dokładność ułożenia nie zostały potwierdzone samym opisem przypadku użycia.

*Ograniczenia:* Stanowisko nie wykorzystuje czujnika do wykrywania detalu ani pomiaru wysokości stosu. Wymiar 58 mm jest wartością nominalną kostek demonstracyjnych, dlatego dokładność zależy od poprawnego ustawienia robota, rzeczywistych wymiarów kostek i kontroli operatora. Inne przedmioty mogą wymagać odrębnego doboru szerokości i potwierdzenia chwytu.

== UC-02: Zapis pozycji roboczych

*Aktor główny:* Operator.

*Warunek początkowy:* Robot jest połączony, a operator może ustawić TCP w wymaganej pozycji zgodnie z procedurą stanowiska.

*Scenariusz podstawowy:*
1. Operator ustawia chwytak w bazowej pozycji pobrania, w której ma być uchwycona kostka.
2. Operator naciska klawisz `P`; aktualna pozycja TCP zostaje zapisana jako pozycja pobrania.
3. Operator ustawia TCP w bazowej pozycji odłożenia pierwszej kostki.
4. Operator naciska klawisz `O`; aktualna pozycja TCP zostaje zapisana jako pozycja odłożenia.
5. Program zapisuje pozycje w pliku `positions.json`.

*Rezultat:* Pozycje bazowe są dostępne po ponownym uruchomieniu programu.

== UC-03: Zdalne sterowanie chwytakiem przez Bluetooth

*Aktor główny:* Operator.

*Warunek początkowy:* Chwytak jest zasilony, a moduł SPP-C jest sparowany z komputerem sterującym.

*Scenariusz podstawowy:*
1. Program terminala wyszukuje port szeregowy Bluetooth i nawiązuje połączenie.
2. Program sterujący wysyła do chwytaka komendę otwarcia, zamknięcia albo ustawienia szerokości.
3. Moduł Bluetooth przekazuje komendę do mikrokontrolera.
4. Firmware interpretuje komendę i ustawia lub zmienia pozycję serwomechanizmu.

*Rezultat:* Operator może wysyłać komendy sterujące z terminala. Raport `STATUS` zawiera zapamiętany kąt i zadaną szerokość; firmware nie raportuje pomiaru rzeczywistego rozstawu ani stanu połączenia Bluetooth.

== UC-04: Uruchomienie stanowiska

*Aktor główny:* Operator.

*Warunek początkowy:* Zasilanie robota i chwytaka jest dostępne, a chwytak jest zamontowany na robocie.

*Scenariusz podstawowy:*
1. Operator uruchamia program Python.
2. Program nawiązuje połączenie z robotem i uruchamia terminal komunikacji z chwytakiem.
3. Operator sprawdza połączenie z robotem i uruchomienie terminala chwytaka, a następnie weryfikuje ruch zgodnie z procedurą stanowiska.

*Rezultat:* Program oczekuje na polecenia. Gotowość mechaniczna chwytaka i bezpieczeństwo ruchu wymagają odrębnego sprawdzenia przez operatora.

== UC-05: Wyłączenie stanowiska

*Aktor główny:* Operator.

*Warunek początkowy:* Przenoszenie kostek zakończone, robot zatrzymany w bezpiecznej pozycji, a chwytak nie trzyma detalu.

*Scenariusz podstawowy:*
1. Operator otwiera chwytak.
2. Operator kończy działanie programu.
3. Program zatrzymuje sterowanie ruchem, wysyła komendę `ZERO` do chwytaka i zamyka połączenia.

*Rezultat:* Program wysyła polecenie przejścia do zaprogramowanego kąta otwarcia i kończy połączenia. Nie należy traktować tego polecenia jako funkcji bezpieczeństwa ani jako potwierdzenia, że chwytak osiągnął pozycję.

== Tryb automatycznego układania

Program udostępnia klawisz `1`, który domyślnie uruchamia trzy kolejne cykle pobrania i odłożenia. Pozycje pobrania są przesuwane o wielokrotność 58 mm w skonfigurowanej osi i kierunku; pozycje odłożenia są przesuwane w osi Z. Sekwencja nie czeka na ręczne uzupełnienie jednej wspólnej pozycji pobrania. Dla pojedynczej kostki podawanej za każdym razem w to samo miejsce należy użyć sterowania ręcznego.
