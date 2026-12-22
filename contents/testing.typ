W~celu ustalenia, jaki rozstaw palców odpowiada poszczególnym nastawom kąta serwomechanizmu, zmierzono suwmiarką odległość między powierzchniami chwytnymi. Wszystkie pomiary wykonano z~naklejoną pianką EVA. W~odrębnych próbach oceniono utrzymanie kostki i~puszki napoju.

== Kalibracja chwytaka

Podczas kalibracji wykonano po pięć pomiarów dla polecenia `ZERO` i~dla pięciu nastaw polecenia `GRAB`. W~tabeli~#ref(<tab-kalibracja>, supplement: none) przedstawiono poszczególne odczyty oraz średnią arytmetyczną, odchylenie standardowe i~rozstęp dla każdej serii.

#figure(
  kind: table,
  caption: [Rozstaw palców przy kalibracji chwytaka],
)[
  #table(
    columns: (auto, 1fr, auto, auto, auto),
    align: (center, center, center, center, center),
    inset: 4pt,
    [*Polecenie*], [*Odczyty $x_1$–$x_5$ (mm)*], [*Średnia\ (mm)*], [*$s$\ (mm)*], [*Rozstęp\ (mm)*],
    [`ZERO`], [72; 71,8; 72; 72,2; 72], [72,00], [0,14], [0,40],
    [`GRAB 52`], [52; 52,2; 51,8; 52; 52], [52,00], [0,14], [0,40],
    [`GRAB 57`], [58; 57,5; 57; 57,2; 57,4], [57,42], [0,38], [1,00],
    [`GRAB 62`], [63; 63,1; 62,8; 63; 62,7], [62,92], [0,16], [0,40],
    [`GRAB 67`], [67; 67,1; 66,9; 67; 67,2], [67,04], [0,11], [0,30],
    [`GRAB 72`], [72; 71,8; 72; 72; 71,9], [71,94], [0,09], [0,20],
  )
  #align(center, text(size: 9pt)[Wyniki pomiarów własnych.])
] <tab-kalibracja>

Do obliczenia odchylenia standardowego próby $s$ wykorzystano wariancję z~mianownikiem $n-1$, gdzie $n$ oznacza liczbę pomiarów w~serii. Rozstęp obliczono jako różnicę między największym a~najmniejszym odczytem.

Największą różnicę między odczytami uzyskano dla polecenia `GRAB 57`. Rozstaw palców wynosił wówczas od 57,0 do 58,0~mm. W~pozostałych seriach rozstęp nie przekraczał 0,40~mm. Średnie z~pięciu serii pomiarów dla polecenia `GRAB` wykorzystano do interpolacji kąta serwomechanizmu. Wraz z~odpowiadającymi im kątami podano je w~tabeli~#ref(<tab-punkty-kalibracji>, supplement: none).

// Wcześniejsze odczyty bez protokołu źródłowego, zachowane poza analizą wyników.
// Przed zmianą parametrów GRAB 52 → 55 mm, GRAB 57 → 60 mm, GRAB 62 → 65 mm, GRAB 67 → 70,04 mm, GRAB 72 i ZERO → 72,4 mm. Przy GRAB 52 możliwe było wsunięcie obiektu 55,2 mm.

== Powtarzalność rozstawu palców

Dla nastaw 52 i~62~mm wykonano po 10 pomiarów, aby sprawdzić, jak bardzo różnią się kolejne odczyty rozstawu palców przy tej samej nastawie.

Badanie przeprowadzono 7 grudnia 2026 r. na biurku, używając suwmiarki o~zakresie pomiarowym do 154~mm. Wyniki zestawiono w~tabeli~#ref(<tab-powtarzalnosc>, supplement: none). Średnią, odchylenie standardowe i~rozstęp obliczono w~taki sam sposób jak podczas kalibracji.

#figure(
  kind: table,
  caption: [Powtarzalność rozstawu palców dla dwóch nastaw],
)[
  #table(
    columns: (auto, 1fr, auto, auto, auto),
    align: (center + horizon, center + horizon, center + horizon, center + horizon, center + horizon),
    inset: 4pt,
    [*Nastawa\ (mm)*], [*Odczyty $x_1$–$x_(10)$ (mm)*], [*Średnia\ (mm)*], [*$s$\ (mm)*], [*Rozstęp\ (mm)*],
    [52], [53,1; 53,0; 53,2; 52,9; 53,0; 53,0; 53,1; 53,0; 52,8; 52,9], [53,00], [0,12], [0,40],
    [62], [62,3; 62,0; 62,1; 61,9; 62,0; 62,2; 62,0; 61,8; 62,0; 62,1], [62,04], [0,14], [0,50],
  )
  #align(center, text(size: 9pt)[Wyniki pomiarów własnych.])
] <tab-powtarzalnosc>

Dla nastawy 52~mm średni rozstaw wyniósł 53,00~mm, a~rozstęp 0,40~mm. Dla 62~mm uzyskano odpowiednio 62,04~mm i~0,50~mm. Mimo podobnego rozrzutu pomiarów różnice między średnią a~nastawą wyniosły 1,00~mm i~0,04~mm. Powtarzalność opisuje rozrzut kolejnych odczytów, a~o zgodności z~nastawą informuje różnica między średnią a~wartością zadaną.

== Masa chwytaka

Przedmiot podnoszony przez robota stanowi tylko część obciążenia jego ramienia. Aby określić masę samego narzędzia, zważono chwytak bez akumulatorów i~po ich zamontowaniu. W~tabeli~#ref(<tab-masa>, supplement: none) podano również masy wybranych podzespołów.

#figure(
  kind: table,
  caption: [Masa chwytaka i wybranych podzespołów],
)[
  #table(
    columns: (2fr, auto),
    align: (left, center),
    [*Konfiguracja lub element*], [*Masa (g)*],
    [Chwytak], [330],
    [Przetwornica LM2596], [12],
    [ATmega328P], [7],
    [Serwomechanizm MG996R], [55],
    [Moduł Bluetooth HC-05], [3],
    [Komplet z akumulatorami], [420],
  )
  #align(center, text(size: 9pt)[Wyniki pomiarów własnych.])
] <tab-masa>

Masa chwytaka bez akumulatorów wyniosła 330~g, a~po ich zamontowaniu 420~g.

== Próby przenoszenia i~utrzymania przedmiotów

Do prób wykorzystano kostkę o~nominalnej długości krawędzi 58~mm oraz zamkniętą puszkę napoju o~pojemności 500~ml. Zmierzona masa puszki wynosiła 520~g. Podczas chwytania puszki jej boczna ścianka stykała się z~pianką antypoślizgową EVA o~grubości 1~mm naklejoną na palce.

W~próbach ruchowych dla obu przedmiotów zadano szerokość chwytu 55~mm. Za udaną uznawano próbę, w~której chwytak utrzymał przedmiot od chwili podniesienia do odłożenia w~wyznaczonym miejscu. W~przypadku puszki przeprowadzono również serię prób, w~których zmieniano nachylenie chwytaka o~90°. Wyniki przedstawiono w~tabeli~#ref(<tab-proby>, supplement: none).

#figure(
  kind: table,
  caption: [Wyniki prób ruchowych przy nastawie 55 mm],
)[
  #table(
    columns: (1fr, auto, auto),
    align: (left, center, center),
    [*Obiekt i rodzaj próby*], [*Liczba prób*], [*Próby udane*],
    [Kostka, przeniesienie i odłożenie], [10], [10],
    [Puszka, przeniesienie], [5], [5],
    [Puszka, zmiana nachylenia chwytaka o 90°], [5], [2],
  )
  #align(center, text(size: 9pt)[Wyniki prób własnych.])
] <tab-proby>

We wszystkich dziesięciu próbach kostkę przeniesiono i~odłożono w~wyznaczonym miejscu. Puszkę przeniesiono pięciokrotnie, za każdym razem z~powodzeniem. W~serii ze zmianą nachylenia chwytaka o~90° dwie próby zakończyły się powodzeniem. W~pozostałych trzech chwytak nie utrzymał puszki.

W~celu sprawdzenia, czy puszka przesunie się względem palców pod wpływem własnego ciężaru, przeprowadzono jedną próbę statyczną. Chwytak skierowano pionowo w~dół, około 20~cm nad ziemią. W~ciągu godziny nie zaobserwowano przemieszczenia puszki. W~tych warunkach chwytak utrzymał przedmiot o~masie przekraczającej 0,5~kg. Próba z~jednym obciążeniem nie pozwala określić maksymalnego udźwigu chwytaka.

#pagebreak(weak: true)
== Komunikacja z~chwytakiem przez łącze Bluetooth

Do sprawdzenia komunikacji między komputerem a~mikrokontrolerem chwytaka wykorzystano terminal połączony z~portem `COM3`. W~każdym cyklu wysyłano kolejno polecenia `ZERO`, `STATUS`, `GRAB 57`, `STATUS`, `RELEASE`, `STATUS`, `ZERO` i~`STATUS`. Po każdej zmianie nastawy za pomocą polecenia `STATUS` odczytywano zapamiętany kąt obrotu serwomechanizmu i~zadaną szerokość chwytu.

Sekwencję ośmiu poleceń powtórzono 20 razy. Wyniki próby przedstawiono w~tabeli~#ref(<tab-komunikacja>, supplement: none).

#figure(
  kind: table,
  caption: [Wyniki próby komunikacji z chwytakiem przez łącze Bluetooth],
)[
  #table(
    columns: (auto, 1fr, 1fr, 1.15fr),
    align: center + horizon,
    [*Port*], [*Liczba powtórzeń*], [*Liczba poleceń*], [*Zgłoszone rozłączenia*],
    [COM3], [20], [160], [0],
  )
  #align(center, text(size: 9pt)[Opracowanie własne na podstawie odpowiedzi w terminalu.])
] <tab-komunikacja>

W~każdym cyklu terminal nawiązał połączenie z~portem `COM3` i~odebrał ten sam zestaw odpowiedzi. Mikrokontroler odpowiedział na wszystkie 160 poleceń. Nie odnotowano przerwania połączenia. Czasu odpowiedzi nie mierzono.

Na przykładzie nastawy 52~mm sprawdzono również, jakie wartości zwraca mikrokontroler po otwarciu chwytaka i~ponownym zadaniu tej samej szerokości chwytu. W~tabeli~#ref(<tab-odpowiedzi>, supplement: none) zestawiono polecenia i~odczyty z~terminala.

#figure(
  kind: table,
  caption: [Odpowiedzi mikrokontrolera przy zadanej szerokości chwytu 52~mm],
)[
  #table(
    columns: (1fr, 2.45fr),
    align: left,
    table.header([*Polecenie*], [*Odczyt w terminalu*]),
    [`STATUS`], [`angle=45 width=52.0`],
    [`ZERO`], [`OK ZERO -> 72 mm`],
    [`STATUS`], [`angle=120 width=52.0`],
    [`GRAB 52`], [`angle=45`],
  )
  #align(center, text(size: 9pt)[Opracowanie własne na podstawie odczytów z~terminala.])
] <tab-odpowiedzi>

Po wysłaniu polecenia `ZERO` wartość kąta zwracana przez `STATUS` zmieniła się z~45° na 120°, a~zapamiętana szerokość chwytu pozostała równa 52~mm. W~odpowiedzi na polecenie `GRAB 52` mikrokontroler ponownie podał kąt 45°. Odczyty te dotyczą nastaw programu. Rzeczywisty rozstaw palców zmierzono suwmiarką podczas kalibracji.

== Zachowanie chwytaka po przerwaniu łączności i~zasilania

Sprawdzono również, jak zachowują się palce, gdy połączenie Bluetooth zostaje przerwane. Podczas rozłączania i~ponownego łączenia modułu palce pozostawały nieruchome. Po przywróceniu łączności można było nadal wysyłać polecenia do chwytaka.

Po wyjęciu akumulatorów również nie zaobserwowano ruchu palców. Różnica wystąpiła przy ponownym włączeniu zasilania. Po każdym włożeniu akumulatorów chwytak przechodził do położenia zamkniętego.

#block(breakable: false)[
== Plan badania automatycznego układania kostek

W~testach jednostkowych klasy `TowerBuilder` robota i~chwytak zastępują dwa obiekty programu. Pierwszy zapisuje kolejne pozycje docelowe, a~drugi rejestruje kolejność poleceń i~zadaną szerokość chwytu. Pozwala to porównać obliczone pozycje z~przesunięciami podanymi w~tabeli~#ref(<tab-przesuniecia>, supplement: none) dla kostek pobieranych z~rzędu i~ze stosu.

Do oceny ułożenia kostek po wykonaniu wszystkich trzech cykli zaplanowano próbę na stanowisku z~robotem UR7e. W~pierwszym etapie sprawdzone zostaną pozycje bazowe i~tor ruchu chwytaka bez kostek. W~drugim robot wykona sekwencję z~kostkami.

Dla każdej serii przewidziano zapisanie pozycji bazowych, osi i~kierunku przesunięcia punktu pobrania, liczby cykli, wyniku każdego z~nich oraz ewentualnych przerwań. Podczas wykonywania sekwencji obserwowane będzie pobranie i~odłożenie każdej kostki. Po odsunięciu chwytaka wszystkie trzy kostki powinny pozostać ułożone jedna na drugiej w~wyznaczonym miejscu.
]
