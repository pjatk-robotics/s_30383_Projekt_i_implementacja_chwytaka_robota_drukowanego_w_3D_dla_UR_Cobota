= Przypadki użycia

W rozdziale przedstawiono interakcje operatora z robotem UR Cobot i chwytakiem. W opisanym stanowisku operator steruje robotem z klawiatury, a chwytak jest obsługiwany przez program Python komunikujący się z modułem Bluetooth.

== UC-01: Ręczne przenoszenie kostki i budowanie wieży

*Aktor główny:* Operator stanowiska.

*Warunek początkowy:* Robot i chwytak są uruchomione, stanowisko jest wolne od przeszkód, a pojedyncza kostka znajduje się w wyznaczonym miejscu pobrania. Kostka jest sześcianem o nominalnym boku 58 mm.

*Scenariusz podstawowy:*
1. Operator uruchamia program sterujący i upewnia się, że robot oraz chwytak są gotowe do pracy.
2. Za pomocą klawiatury operator ustawia robota nad kostką w miejscu pobrania.
3. Operator otwiera chwytak, opuszcza go do pozycji chwytu i zamyka palce na kostce.
4. Operator steruje robotem z klawiatury, przenosi kostkę nad miejsce odkładania i ustawia ją na podłożu albo na wcześniej odłożonej kostce.
5. Operator otwiera chwytak i odsuwa go od kostki.
6. Jeżeli wieża nie ma jeszcze trzech elementów, operator umieszcza następną kostkę w tym samym miejscu pobrania i powtarza kroki 2--5.
7. Po odłożeniu trzeciej kostki operator kończy cykl.

*Rezultat:* Trzy kostki tworzą wieżę o nominalnej wysokości 174 mm, mierzonej od podłoża do górnej powierzchni. Położenie każdej kolejnej warstwy operator kontroluje podczas sterowania robotem.

*Ograniczenia:* Stanowisko nie wykorzystuje czujnika do wykrywania kostki ani pomiaru wysokości stosu. Wymiary 58 mm są wartością nominalną, dlatego dokładność zależy od poprawnego ustawienia robota, wymiarów rzeczywistych kostek i kontroli operatora.

== UC-02: Zapis pozycji roboczych

*Aktor główny:* Operator.

*Warunek początkowy:* Robot jest połączony, a operator może bezpiecznie ustawić TCP w wymaganej pozycji.

*Scenariusz podstawowy:*
1. Operator ustawia chwytak w bazowej pozycji pobrania, w której ma być uchwycona kostka.
2. Operator naciska klawisz `P`; aktualna pozycja TCP zostaje zapisana jako pozycja pobrania.
3. Operator ustawia TCP w bazowej pozycji odłożenia pierwszej kostki.
4. Operator naciska klawisz `O`; aktualna pozycja TCP zostaje zapisana jako pozycja odłożenia.
5. Program zapisuje pozycje w pliku `positions.json`.

*Rezultat:* Pozycje bazowe są dostępne po ponownym uruchomieniu programu.

== UC-03: Zdalne sterowanie chwytakiem przez Bluetooth

*Aktor główny:* Operator.

*Warunek początkowy:* Chwytak jest zasilony, a moduł Bluetooth jest sparowany z komputerem sterującym.

*Scenariusz podstawowy:*
1. Program terminala wyszukuje port szeregowy Bluetooth i nawiązuje połączenie.
2. Program sterujący wysyła do chwytaka komendę otwarcia, zamknięcia albo ustawienia szerokości.
3. Moduł Bluetooth przekazuje komendę do mikrokontrolera.
4. Mikrokontroler ustawia serwomechanizm w zadanej pozycji.

*Rezultat:* Operator może sterować palcami chwytaka z poziomu programu.

== UC-04: Uruchomienie stanowiska

*Aktor główny:* Operator.

*Warunek początkowy:* Zasilanie robota i chwytaka jest dostępne, a chwytak jest zamontowany na robocie.

*Scenariusz podstawowy:*
1. Operator uruchamia program Python.
2. Program nawiązuje połączenie z robotem i uruchamia terminal komunikacji z chwytakiem.
3. Operator sprawdza gotowość systemu i wykonuje ostrożny ruch testowy z klawiatury.

*Rezultat:* Stanowisko jest gotowe do ręcznego przenoszenia kostek.

== UC-05: Wyłączenie stanowiska

*Aktor główny:* Operator.

*Warunek początkowy:* Przenoszenie kostek zakończone, robot zatrzymany w bezpiecznej pozycji, a chwytak nie trzyma detalu.

*Scenariusz podstawowy:*
1. Operator otwiera chwytak.
2. Operator kończy działanie programu.
3. Program zatrzymuje robota, wysyła komendę bezpiecznego otwarcia chwytaka i zamyka połączenia.

*Rezultat:* Robot i chwytak są zatrzymane, a stanowisko może zostać wyłączone.

== Tryb automatycznego układania

Program udostępnia także klawisz `1`, który uruchamia zaprogramowaną sekwencję trzech pobrań i odłożeń. W obecnej implementacji przyjmuje ona, że kostki oczekują w trzech pozycjach pobrania oddalonych od siebie o 58 mm wzdłuż skonfigurowanej osi. Nie zatrzymuje się po każdej kostce, aby operator mógł uzupełnić jedno, wspólne miejsce pobrania. Scenariusz z ręcznym podstawianiem kolejnych kostek opisany w UC-01 realizuje się zatem przez sterowanie klawiaturą.
