= Plan testowania i walidacji

== Zakres badań

Badania obejmują pomiary samego chwytaka, próby z wybranymi detalami oraz ocenę sekwencji robota. Program przyjmuje nastawy 52--72 mm. W dokumencie zapisano wstępne odczyty przed korektą: dla `GRAB 52`--`GRAB 67` rozstaw był większy o około 3 mm, a przy `GRAB 52` wynosił 55 mm. Pomiary te wykonano suwmiarką. Na ich podstawie firmware odejmuje 3 mm od zadanej szerokości, ale dolne ograniczenie mechaniczne pozostaje aktywne. Repozytorium nie zawiera surowych zapisów ani daty tych pomiarów; należy je traktować jako niezweryfikowane odczyty wstępne autora, a skuteczność korekty potwierdzić ponowną serią. Kostka sześcienna o nominalnym boku 58 mm służy do demonstracji przykładowego zadania robota; wyniki dla tej kostki nie przesądzają o przydatności chwytaka do innych przedmiotów.

Poniższe protokoły zapewniają miejsce na zapisanie nastaw, odczytów, warunków oraz obserwacji z planowanej serii prób fizycznych. Przed rozpoczęciem serii należy ustalić kryteria akceptacji dla badanych parametrów i stosować tę samą procedurę pomiarową w kolejnych powtórzeniach.

== Test 1: Kalibracja rozstawu palców

=== Cel i procedura

Test porównuje zadaną szerokość z rozstawem zmierzonym w kilku punktach zakresu po wprowadzeniu korekty firmware. Zmierzony wcześniej zakres mechaniczny nastawy wynosił 52--72 mm; rzeczywisty rozstaw przy dolnej granicy był większy niż zadany.

*Korekta firmware:* −3 mm od zadanej szerokości, z ograniczeniem nastawy serwa do 52--72 mm. Korekta nie obniża mechanicznego minimum.

1. Sprawdzić mocowanie, palce i swobodę ruchu. Wykonać próbę bez detalu, z możliwością przerwania ruchu zgodnie z procedurą stanowiska.
2. Uruchomić `python gripper_terminal.py` i potwierdzić użycie właściwego portu szeregowego.
3. Dla każdej wartości z tabeli wysłać komendę `GRAB` z zadaną szerokością. Wykonać pomiary bez wkładania dłoni pomiędzy palce.
4. Po zatrzymaniu ruchu zmierzyć rozstaw suwmiarką. Zapisać odchylenie jako różnicę między rozstawem zmierzonym a zadanym.
5. Przerwać badanie w razie nietypowego oporu, dźwięku lub oznak kolizji.

=== Protokół pomiaru

#table(
  columns: (auto, auto, auto, 1fr),
  align: (center, center, center, left),
  [*Nastawa (mm)*], [*Rozstaw zmierzony (mm)*], [*Odchylenie (mm)*], [*Uwagi*],
  [52], [], [], [],
  [57], [], [], [],
  [62], [], [], [],
  [67], [], [], [],
  [72], [], [], [],
)

*Wstępne odczyty zapisane przed korektą (do porównania, bez dostępnego protokołu źródłowego):* `GRAB 52` → 55 mm, `GRAB 57` → 60 mm, `GRAB 62` → 65 mm, `GRAB 67` → 70,04 mm, `GRAB 72` i `ZERO` → 72,4 mm. Po wgraniu korekty wpisz do tabeli nowe odczyty. Przy nastawie `GRAB 52` zapisano również możliwość wsunięcia obiektu 55,2 mm; nie jest to pomiar powtarzalności ani dokładności.

*Przyrząd pomiarowy:* suwmiarka.\
*Data i warunki pomiaru:* ........................................................................

== Test 2: Powtarzalność rozstawu

=== Cel i procedura

Test określa, jak powtarzalnie chwytak osiąga zadany rozstaw przy wielokrotnym wydaniu tej samej komendy. Dla nastaw 52, 62 i 72 mm wykonać po 10 cykli. W każdym cyklu otworzyć chwytak komendą `ZERO`, zadać testowaną szerokość komendą `GRAB`, a po zakończeniu ruchu zmierzyć rozstaw. Używać tej samej metody pomiaru, tego samego przyrządu i jednakowego kierunku najazdu na nastawę.

Dla każdej nastawy zapisać wszystkie 10 odczytów, średnią arytmetyczną, odchylenie standardowe próby oraz rozstęp wyników (wartość maksymalna minus minimalna). Przed rozpoczęciem serii należy określić dopuszczalne odchylenie lub kryterium powtarzalności i wpisać je do protokołu.

=== Protokół pomiarów

#table(
  columns: (auto, 1.8fr, auto, auto, auto),
  align: (center, center, center, center, center),
  [*Nastawa (mm)*], [*Odczyty x1--x10 (mm)*], [*Średnia (mm)*], [*Odchylenie standardowe (mm)*], [*Rozstęp (mm)*],
  [52], [], [], [], [],
  [62], [], [], [], [],
  [72], [], [], [], [],
)

*Przyrząd pomiarowy:* suwmiarka.\
*Kryterium akceptacji:* ........................................................................\
*Data i warunki pomiaru:* ........................................................................

== Test 3: Masa chwytaka

=== Cel i procedura

Pomiar masy pozwala uwzględnić obciążenie narzędzia przy ocenie konfiguracji robota. Przed ważeniem określić, czy mierzony jest sam chwytak, czy komplet roboczy wraz z adapterem, elementami mocującymi i przewodami. Opisać wybraną konfigurację, użyć wagi o znanej rozdzielczości i wykonać trzy odczyty, za każdym razem zdejmując i ponownie układając zespół na wadze. Jeżeli masa będzie raportowana dla kompletnego narzędzia robota, uwzględnić elementy pozostające na narzędziu podczas pracy.

=== Protokół pomiaru

#table(
  columns: (1.5fr, auto, auto, auto, auto),
  align: (center, center, center, center, center),
  [*Konfiguracja ważona*], [*Pomiar 1 (g)*], [*Pomiar 2 (g)*], [*Pomiar 3 (g)*], [*Średnia (g)*],
  [Komplet chwytaka w konfiguracji roboczej], [], [], [], [],
)

*Waga i rozdzielczość:* ........................................................................\
*Uwzględnione elementy:* ........................................................................\
*Data pomiaru:* ........................................................................

== Test 4: Utrzymanie detalu

=== Cel i procedura

Ocenić utrzymanie kostki demonstracyjnej o nominalnym boku 58 mm podczas kontrolowanego podniesienia. Dla innych przedmiotów wykonać odrębne serie, zapisując ich wymiary, masę i sposób kontaktu z palcami. Próbę rozpocząć na małej wysokości. Przed serią ustalić liczbę cykli, warunki ruchu oraz kryterium zaliczenia.

=== Protokół wyników

#table(
  columns: (auto, auto, auto, auto, 1fr),
  align: (center, center, center, center, left),
  [*Obiekt*], [*Nastawa (mm)*], [*Liczba prób*], [*Udane chwyty*], [*Upuszczenia, uszkodzenia i uwagi*],
  [], [], [], [], [],
)

== Test 5: Komunikacja szeregowa Bluetooth

Sprawdzić, czy terminal przekazuje komendy do firmware i czy odpowiedzi są odbierane przez moduł SPP-C. Wysłać ustaloną sekwencję obejmującą `STATUS`, `GRAB 58` i `RELEASE`, powtórzyć ją uzgodnioną liczbę razy oraz zapisać brakujące i błędne odpowiedzi, rozłączenia i czasy odpowiedzi. Wynik opisać wraz z portem i warunkami połączenia.

=== Protokół wyników

#table(
  columns: (auto, auto, auto, auto, 1fr),
  align: (center, center, center, center, left),
  [*Liczba komend*], [*Brak odpowiedzi*], [*Błędne odpowiedzi*], [*Rozłączenia*], [*Uwagi / czasy*],
  [], [], [], [], [],
)

== Test 6: Zachowanie przy utracie komunikacji

Firmware nie implementuje timeoutu ani automatycznego ruchu do pozycji otwartej przy utracie Bluetooth. Ewentualną obserwację zachowania należy wykonać bez detalu, przy zabezpieczonym i nieruchomym stanowisku, zgodnie z procedurą laboratorium. W protokole zapisać warunki przerwania łączności i zaobserwowaną reakcję; nie interpretować polecenia otwarcia jako funkcji bezpieczeństwa.

== Test 7: Ręczne przenoszenie detalu

Zweryfikować ręczny cykl pobrania, transportu i odłożenia. Operator steruje robotem klawiaturą, a komendami chwytaka steruje osobno. Po każdym cyklu odnotować utrzymanie obiektu, poprawność odłożenia, ewentualną kolizję i widoczne uszkodzenia. Przy serii z kostkami kolejne sztuki są ręcznie ustawiane w tej samej pozycji pobrania.

=== Protokół wyników

#table(
  columns: (auto, auto, auto, 1fr),
  align: (center, center, center, left),
  [*Numer cyklu*], [*Wynik chwytu*], [*Wynik odłożenia*], [*Uwagi*],
  [], [], [], [],
)

== Test 8: Sekwencja automatyczna

Tryb automatyczny przyjmuje bazową pozycję pobrania i odłożenia oraz tworzy kolejne pozycje przez przesunięcia zapisane w kodzie: pobranie co 58 mm w skonfigurowanej osi i kierunku, a odłożenie co 58 mm w osi Z. Przed próbą zweryfikować zapisane pozycje i trajektorię bez detali, a następnie przeprowadzić serię z detalami zgodnie z procedurą stanowiska. Sekwencja nie wykrywa obecności kostki ani błędnego ułożenia.

Do protokołu wpisać konfigurację osi i kierunku pobrania, pozycje bazowe, liczbę cykli, wynik każdego cyklu oraz przerwania. Ocenę oprzeć na zapisach z fizycznych prób i nie wyciągać wniosków o stabilności stosu wyłącznie z testów automatycznych kodu.

== Opracowanie wyników

Wyniki należy przedstawić wraz z konfiguracją chwytaka, przyrządami, rozdzielczością pomiaru, liczbą powtórzeń i warunkami stanowiska. Dla serii pomiarów rozstawu podać średnią, odchylenie standardowe i rozstęp; dla prób chwytania zestawić liczbę udanych cykli z liczbą wszystkich prób. Oddzielić wartości zmierzone od kryteriów akceptacji i wniosków. Takie zestawienie pozwoli ocenić powtarzalność, przydatność dla badanych obiektów oraz ograniczenia wynikające z uzyskanych danych.
