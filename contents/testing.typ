= Plan testowania i walidacji

== Zakres badań

Badania obejmują pomiary samego chwytaka, próby z wybranymi detalami oraz ocenę sekwencji robota. Program przyjmuje nastawy 52--72 mm. Operator wykonał po pięć pomiarów suwmiarką dla `ZERO` oraz komend `GRAB 52`, `GRAB 57`, `GRAB 62`, `GRAB 67` i `GRAB 72`. Firmware wykorzystuje średnie z serii `GRAB` jako punkty interpolacji. Dla `GRAB 57` rozstęp pięciu wyników wynosi 1,0 mm, głównie z powodu odczytu 58,0 mm; ten punkt warto ponownie zmierzyć. Data i warunki serii nie zostały podane. Kostka sześcienna o nominalnym boku 58 mm służy do demonstracji przykładowego zadania robota; wyniki dla tej kostki nie przesądzają o przydatności chwytaka do innych przedmiotów.

W tabeli testu 1 zapisano wyniki wykonanej serii pięciu pomiarów dla każdej nastawy. Pozostałe protokoły służą do zapisu dalszych prób; przed ich rozpoczęciem należy ustalić kryteria akceptacji i stosować tę samą procedurę pomiarową w kolejnych powtórzeniach.

== Test 1: Kalibracja rozstawu palców

=== Cel i procedura

Test porównuje nastawę chwytaka z rozstawem zmierzonym suwmiarką. Poniżej zapisano surowe wyniki pięciu powtórzeń dla każdej nastawy oraz średnią, odchylenie standardowe próby i rozstęp.

*Kalibracja firmware:* interpolacja kątów serwa dla średnich rozstawów `GRAB 52` → 52,00 mm (45°), `GRAB 57` → 57,42 mm (66°), `GRAB 62` → 62,92 mm (86°), `GRAB 67` → 67,04 mm (101°) i `GRAB 72` → 71,94 mm (120°).

1. Sprawdzić mocowanie, palce i swobodę ruchu. Wykonać próbę bez detalu, z możliwością przerwania ruchu zgodnie z procedurą stanowiska.
2. Uruchomić `python gripper_terminal.py` i potwierdzić użycie właściwego portu szeregowego.
3. Dla każdej wartości z tabeli wysłać komendę `GRAB` z zadaną szerokością i wykonać pięć cykli pomiarowych bez wkładania dłoni pomiędzy palce.
4. Po zatrzymaniu ruchu zmierzyć rozstaw suwmiarką. Zapisać każdy odczyt; obliczyć średnią, odchylenie standardowe próby i rozstęp.
5. Przerwać badanie w razie nietypowego oporu, dźwięku lub oznak kolizji.

=== Protokół pomiaru

#table(
  columns: (auto, 2fr, auto, auto, auto),
  align: (center, center, center, center, center),
  [*Nastawa*], [*Odczyty x1--x5 (mm)*], [*Średnia (mm)*], [*s (mm)*], [*Rozstęp (mm)*],
  [`ZERO`], [72; 71,8; 72; 72,2; 72], [72,00], [0,14], [0,40],
  [`GRAB 52`], [52; 52,2; 51,8; 52; 52], [52,00], [0,14], [0,40],
  [`GRAB 57`], [58; 57,5; 57; 57,2; 57,4], [57,42], [0,38], [1,00],
  [`GRAB 62`], [63; 63,1; 62,8; 63; 62,7], [62,92], [0,16], [0,40],
  [`GRAB 67`], [67; 67,1; 66,9; 67; 67,2], [67,04], [0,11], [0,30],
  [`GRAB 72`], [72; 71,8; 72; 72; 71,9], [71,94], [0,09], [0,20],
)

*Odczyty historyczne przed zmianą parametrów (bez dostępnego protokołu źródłowego):* `GRAB 52` → 55 mm, `GRAB 57` → 60 mm, `GRAB 62` → 65 mm, `GRAB 67` → 70,04 mm, `GRAB 72` i `ZERO` → 72,4 mm. Przy nastawie `GRAB 52` zapisano wcześniej możliwość wsunięcia obiektu 55,2 mm; nie jest to pomiar powtarzalności ani dokładności.

Odchylenie standardowe `s` obliczono jako odchylenie próby z mianownikiem `n−1`. Wyniki `GRAB 57` obejmują odczyt 58,0 mm i mają największy rozstęp; przed dalszym dostrajaniem tej części zakresu zalecane jest sprawdzenie pomiaru i wykonanie kolejnej serii.

*Przyrząd pomiarowy:* suwmiarka.\
*Data i warunki pomiaru:* ........................................................................

== Test 2: Powtarzalność rozstawu

=== Cel i procedura

Test określa, jak powtarzalnie chwytak osiąga zadany rozstaw przy wielokrotnym wydaniu tej samej komendy. Dla nastaw 52 i 62 mm wykonano po 10 pomiarów suwmiarką. Pozycja 72 mm nie była badana osobno, ponieważ odpowiada tej samej pozycji otwarcia co komenda `ZERO`.

Dla każdej nastawy podano wszystkie 10 odczytów, średnią arytmetyczną, odchylenie standardowe próby oraz rozstęp wyników (wartość maksymalna minus minimalna). Kryterium akceptacji nie zostało określone, dlatego wyniki mają charakter opisowy.

=== Protokół pomiarów

#table(
  columns: (auto, 1fr, auto, auto, auto),
  align: (center + horizon, center + horizon, center + horizon, center + horizon, center + horizon),
  inset: 6pt,
  [*Nastawa\ (mm)*], [*Odczyty x1--x10\ (mm)*], [*Średnia\ (mm)*], [*Odchylenie\ stand. (mm)*], [*Rozstęp\ (mm)*],
  [52], [53,1; 53,0; 53,2; 52,9; 53,0; 53,0; 53,1; 53,0; 52,8; 52,9], [53,00], [0,12], [0,40],
  [62], [62,3; 62,0; 62,1; 61,9; 62,0; 62,2; 62,0; 61,8; 62,0; 62,1], [62,04], [0,14], [0,50],
)

*Przyrząd pomiarowy:* suwmiarka o zakresie pomiarowym do 154 mm; jej rozdzielczość nie została ustalona.\
*Kryterium akceptacji:* nie określono.\
*Data i warunki pomiaru:* 7 grudnia 2026 r.; pomiar wykonano na biurku w typowych warunkach.

== Test 3: Masa chwytaka

=== Cel i procedura

Pomiar masy pozwala uwzględnić obciążenie narzędzia przy ocenie konfiguracji robota. Masa wydrukowanego chwytaka wynosi 330 g. Masa kompletnego układu z akumulatorami wynosi 420 g. Podano także masy elementów zasilania i sterowania: przetwornica LM2596 -- 12 g, mikrokontroler ATmega328P -- 7 g, serwomechanizm MG996R -- 55 g i moduł Bluetooth SPP-C -- 3 g.

=== Protokół pomiaru

#table(
  columns: (2fr, auto),
  align: (left, center),
  [*Konfiguracja lub element*], [*Masa (g)*],
  [Chwytak], [330],
  [Przetwornica LM2596], [12],
  [ATmega328P], [7],
  [Serwomechanizm MG996R], [55],
  [Moduł Bluetooth SPP-C], [3],
  [Komplet z akumulatorami], [420],
)

*Waga i rozdzielczość:* podano przez autora na podstawie wykonanych pomiarów; rozdzielczość wagi nie została jeszcze przekazana.\ 
*Uwzględnione elementy:* dla masy 420 g uwzględniono kompletny układ chwytaka z akumulatorami.\ 
*Data pomiaru:* ........................................................................

== Test 4: Utrzymanie detalu

=== Cel i procedura

Przeprowadzono próby przenoszenia kostki demonstracyjnej o nominalnym boku 58 mm oraz puszki o pojemności 500 ml i śliskiej powierzchni. Kryterium zaliczenia próby z kostką obejmowało zaciśnięcie chwytaka na detalu, przeniesienie go w inne miejsce i odłożenie. Dla puszki osobno sprawdzono przeniesienie w inne miejsce oraz utrzymanie chwytu podczas zmiany nachylenia chwytaka o 90°.

=== Protokół wyników

#table(
  columns: (1.3fr, auto, auto, auto, 2fr),
  align: (left, center, center, center, left),
  [*Obiekt / próba*], [*Nastawa (mm)*], [*Liczba prób*], [*Udane przeniesienia*], [*Wynik i uwagi*],
  [Kostka, przeniesienie i odłożenie], [55], [10], [10], [Wszystkie próby spełniły kryterium zaliczenia.],
  [Puszka 500 ml, przeniesienie], [55], [5], [5], [Wszystkie próby udane. Powierzchnia puszki śliska.],
  [Puszka 500 ml, zmiana nachylenia o 90°], [55], [5], [2], [Dwie próby udane, trzy nieudane podczas zmiany nachylenia chwytaka z zaciśniętą puszką.],
)

W próbach zmiany nachylenia chwytak obracał się z zaciśniętą puszką o 90°, tak aby palce zmieniały ustawienie względem puszki. Łącznie dla puszki uzyskano 7 udanych prób na 10; wszystkie trzy nieudane próby wystąpiły podczas zmiany nachylenia. Nie podano nastawy chwytaka dla prób z puszką ani informacji o jej wymiarach i masie.

== Test 5: Komunikacja szeregowa Bluetooth

Test komunikacji wykonano przez port COM3. Sekwencję `ZERO`, `STATUS`, `GRAB 57`, `STATUS`, `RELEASE`, `STATUS`, `ZERO`, `STATUS` powtórzono 20 razy. Za każdym razem terminal połączył się z COM3 i otrzymano taki sam przebieg odpowiedzi; nie zgłoszono utraty połączenia ani braku odpowiedzi.

=== Protokół wyników

#table(
  columns: (1.5fr, auto, auto, auto, 2fr),
  align: (left, center, center, center, left),
  [*Port*], [*Powtórzenia*], [*Komendy łącznie*], [*Rozłączenia*], [*Uwagi*],
  [COM3], [20], [160], [0 zgłoszonych], [Odpowiedzi otrzymano w każdym cyklu; czasów odpowiedzi nie mierzono.],
)

Wcześniejsza seria 20 powtórzeń została wykonana przed wgraniem zaktualizowanego szkicu i zwróciła m.in. odpowiedzi `OK ZERO -> 155`, `STATUS angle=120 width=72.0`, `OK GRAB target=57.0 angle=64` oraz `STATUS angle=64 width=57.0`. Po `RELEASE` terminal zgłaszał kąt 104, a `STATUS` potwierdzał `angle=104 width=57.0`; po kolejnym `ZERO` zgłaszano `angle=120`.

Po wgraniu nowego szkicu wykonano kontrolę na porcie COM3: `STATUS` zwrócił `angle=45 width=52.0`, `ZERO` zwrócił `OK ZERO -> 72 mm`, kolejny `STATUS` pokazał `angle=120 width=52.0`, a `GRAB 52` zwrócił `angle=45`. Odpowiedzi są zgodne z aktualnym szkicem i potwierdzają komunikację po jego wgraniu. Była to kontrola działania, nie pełna powtórka 20-cyklowej serii.

== Test 6: Zachowanie przy utracie komunikacji

Podczas odłączenia i ponownego połączenia modułu Bluetooth palce nie poruszały się, a po ponownym połączeniu można było nadal wysyłać komendy. Po wyjęciu akumulatorów nie zaobserwowano ruchu; po ich ponownym włożeniu chwytak za każdym razem przechodził do pozycji zamkniętej. Zachowanie po odłączeniu zasilania jest odrębne od utraty łączności Bluetooth. Firmware nie implementuje timeoutu ani automatycznego ruchu do pozycji otwartej przy utracie Bluetooth; polecenia chwytaka nie są funkcjami bezpieczeństwa.

== Test 7: Sekwencja automatyczna

Tryb automatyczny przyjmuje bazową pozycję pobrania i odłożenia oraz tworzy kolejne pozycje przez przesunięcia zapisane w kodzie: pobranie co 58 mm w skonfigurowanej osi i kierunku, a odłożenie co 58 mm w osi Z. Przed próbą zweryfikować zapisane pozycje i trajektorię bez detali, a następnie przeprowadzić serię z detalami zgodnie z procedurą stanowiska. Sekwencja nie wykrywa obecności kostki ani błędnego ułożenia.

Do protokołu wpisać konfigurację osi i kierunku pobrania, pozycje bazowe, liczbę cykli, wynik każdego cyklu oraz przerwania. Ocenę oprzeć na zapisach z fizycznych prób i nie wyciągać wniosków o stabilności stosu wyłącznie z testów automatycznych kodu.

== Opracowanie wyników

Wyniki należy przedstawić wraz z konfiguracją chwytaka, przyrządami, rozdzielczością pomiaru, liczbą powtórzeń i warunkami stanowiska. Dla serii pomiarów rozstawu podać średnią, odchylenie standardowe i rozstęp; dla prób chwytania zestawić liczbę udanych cykli z liczbą wszystkich prób. Oddzielić wartości zmierzone od kryteriów akceptacji i wniosków. Takie zestawienie pozwoli ocenić powtarzalność, przydatność dla badanych obiektów oraz ograniczenia wynikające z uzyskanych danych.
