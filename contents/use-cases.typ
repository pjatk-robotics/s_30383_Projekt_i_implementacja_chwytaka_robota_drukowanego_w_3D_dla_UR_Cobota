#pagebreak(weak: true)
== Praca stanowiska przy układaniu kostek

W~trybie ręcznym operator może umieszczać kolejne kostki w~tym samym miejscu pobrania. W~trybie automatycznym wszystkie trzy kostki muszą być wcześniej ustawione w~rzędzie lub jedna na drugiej, zgodnie z~wybranym wariantem programu.

Po zamocowaniu chwytaka na robocie i~włączeniu zasilania obu urządzeń operator uruchamia aplikację. Przed rozpoczęciem przenoszenia sprawdza połączenie z~robotem, działanie terminala i~ruch palców. Upewnia się również, czy na drodze ramienia nie ma przeszkód.

W~trybie ręcznym operator ustala szerokość chwytu klawiszami `U` i `I`. Każda zmiana nastawy powoduje wysłanie polecenia `WIDTH` do mikrokontrolera. Po ustawieniu robota nad kostką operator otwiera chwytak, opuszcza go i~zamyka palce klawiszem `J`. Do chwytaka wysyłane jest wówczas polecenie `GRAB` z~wybraną szerokością. Pierwszą kostkę operator odkłada na podłożu, po czym otwiera chwytak i~odsuwa go od kostki. W~kolejnych dwóch cyklach układa kostki jedna na drugiej. O ich położeniu decydują wówczas rzeczywiste wymiary kostek i~sposób ustawienia chwytaka przez operatora. Przy zmianie przedmiotu może być potrzebne ponowne dobranie nastawy i~sprawdzenie chwytu.

Przygotowując stanowisko do pracy automatycznej, operator ustawia chwytak w~pozycji pobrania pierwszej kostki i~zapisuje ją klawiszem `P`. W~miejscu odłożenia pierwszej kostki zapisuje drugą pozycję klawiszem `O`. Po każdym zapisie program wyświetla współrzędne punktu TCP i~składowe wektora obrotu.

Po wybraniu szerokości chwytu operator uruchamia sekwencję klawiszem `1`. Program wstrzymuje sterowanie przegubami z~klawiatury i~w osobnym wątku odczytuje obie pozycje. Jeżeli którejś z~nich brakuje, wyświetla komunikat i~kończy pracę wątku przed rozpoczęciem ruchu. Po odczytaniu kompletu danych wykonuje dla każdej z~trzech kostek cykl przedstawiony w~listingu~#ref(<kod-cykl>, supplement: none).

Po naciśnięciu spacji w~trakcie sekwencji program ustawia znacznik przerwania i~wysyła do sterownika polecenie zatrzymania ruchu liniowego. Po zakończeniu lub przerwaniu sekwencji program przywraca sterowanie przegubami z~klawiatury.

Ułożenie stosu operator sprawdza po odsunięciu chwytaka od ostatniej kostki. Komunikat o~zakończeniu sekwencji informuje o~wykonaniu zaprogramowanych czynności. Na podstawie odczytów ze sterownika można ustalić pozycję narzędzia, ale nie można stwierdzić, czy kostka przesunęła się względem palców. Stanowisko nie ma czujnika obecności przedmiotu ani czujnika wysokości stosu.

Po zakończeniu przenoszenia, gdy robot jest zatrzymany w~bezpiecznej pozycji, a~między palcami nie ma już przedmiotu, operator otwiera chwytak i~kończy pracę aplikacji klawiszem `Esc`. Program zatrzymuje sterowanie ruchem, wysyła do chwytaka polecenie `ZERO` i~zamyka połączenia. Samo wysłanie polecenia nie daje informacji o~rzeczywistym położeniu palców.
