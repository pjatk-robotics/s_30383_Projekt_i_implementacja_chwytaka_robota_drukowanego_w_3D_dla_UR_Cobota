== Układ zasilania i~sterowania chwytaka

W~koszyku zamocowanym do bazy chwytaka umieszczono dwa ogniwa 18650. Połączono je szeregowo, uzyskując pakiet o~napięciu znamionowym 7,4~V. Serwomechanizm i~układ sterowania zasilono napięciem 5~V. Do obniżenia napięcia pakietu do tej wartości wykorzystano przetwornicę z~układem LM2596.

Do sterowania serwomechanizmem wykorzystano płytkę Nano SuperMini V3 z~mikrokontrolerem ATmega328P. Mikrokontroler jest taktowany zegarem o~częstotliwości 16~MHz i~ma 32~KB pamięci _flash_. Polecenia z~komputera odbiera za pośrednictwem modułu Bluetooth HC-05.

Do wyjścia przetwornicy podłączono wyprowadzenie `5V` płytki, moduł HC-05 oraz serwomechanizm MG996R. Wszystkie trzy urządzenia mają wspólną masę. Sposób ich połączenia przedstawiono na rysunku~#ref(<schemat-chwytaka>, supplement: none).

#figure(
  kind: image,
  caption: [Schemat połączeń elektrycznych chwytaka],
)[
  #image("schemat.pdf", width: 100%, alt: "Schemat połączeń elektrycznych chwytaka.")
  #align(center, text(size: 9pt)[Schemat z dokumentacji projektu.])
] <schemat-chwytaka>

== Oprogramowanie mikrokontrolera

=== Odbieranie poleceń i~sterowanie serwomechanizmem

Program zapisany w~pliku `arduino.ino` przelicza zadaną szerokość chwytu w~milimetrach na kąt obrotu wału serwomechanizmu. Do komunikacji z~modułem HC-05 na wyprowadzeniach D2 i~D3 wykorzystano bibliotekę `SoftwareSerial` @ArduinoSoftwareSerial. Sygnał sterujący serwomechanizmem na wyprowadzeniu D10 wytwarzany jest za pomocą biblioteki `PWMServo`. Przyporządkowanie sygnałów do wyprowadzeń płytki zestawiono w~tabeli~#ref(<tab-wyprowadzenia>, supplement: none).

#figure(
  kind: table,
  caption: [Połączenia z płytką Nano SuperMini V3],
)[
  #table(
    columns: (auto, auto, 1fr),
    align: (left, center, left),
    [*Sygnał*], [*Wyprowadzenie*], [*Funkcja*],
    [Odbiór (RX)], [D2], [Odbiór poleceń z wyjścia TXD modułu HC-05],
    [Nadawanie (TX)], [D3], [Przesyłanie odpowiedzi do wejścia RXD modułu HC-05],
    [Stan łącza], [D4], [Sygnał `STATE` modułu HC-05],
    [Sterowanie napędem], [D10], [Przekazywanie sygnału do serwomechanizmu],
    [Dioda LED], [D13], [Sygnalizacja wykonywania procedury zmiany kąta],
  )
  #align(center, text(size: 9pt)[Opracowanie własne.])
] <tab-wyprowadzenia>

Po włączeniu zasilania funkcja `setup()` uruchamia sprzętowy i~programowy port szeregowy. Dla obu portów ustawiono szybkość transmisji 9600~bodów. Początkowa nastawa kąta wynosi 45° i~odpowiada zamknięciu chwytaka. W~pamięci mikrokontrolera zapisywana jest wówczas szerokość 52~mm.

#block(breakable: false)[
W~pętli głównej program najpierw sprawdza, czy z~modułu HC-05 nadeszły dane. W~razie ich braku sprawdza port sprzętowy. Polecenie odczytywane jest do znaku końca wiersza~`\n`. Funkcja `obsluzKomende()` rozpoznaje polecenie i~wywołuje odpowiednią procedurę. Program wysyła odpowiedź przez oba porty.
]

W~tabeli~#ref(<tab-polecenia>, supplement: none) zestawiono polecenia obsługiwane przez program. Szerokość chwytu można podać w~chwili zamykania palców lub ustalić ją wcześniej. W~drugim przypadku polecenie `WIDTH` pozwala zmienić nastawę, gdy chwytak jest jeszcze otwarty.

#figure(
  kind: table,
  caption: [Polecenia programu mikrokontrolera],
)[
  #table(
    columns: (auto, 1fr, 2fr),
    align: (left, left, left),
    [*Polecenie*], [*Argument*], [*Działanie*],
    [`ZERO`], [brak], [Ustawia kąt otwarcia na 120°.],
    [`WIDTH`], [szerokość w mm], [Zapamiętuje szerokość bez zmiany położenia serwomechanizmu.],
    [`GRAB`], [opcjonalna szerokość w mm], [Wyznacza i ustawia kąt dla podanej lub wcześniej zapamiętanej szerokości.],
    [`RELEASE`], [brak], [Zwiększa nastawę o 40°, najwyżej do 120°.],
    [`STATUS`], [brak], [Zwraca zapamiętaną nastawę kąta i szerokość chwytu.],
  )
  #align(center, text(size: 9pt)[Opracowanie własne.])
] <tab-polecenia>

=== Wyznaczanie kąta serwomechanizmu

#import "zmiany.typ": zmiana
#zmiana[Po odebraniu polecenia `GRAB` mikrokontroler wyznacza kąt serwomechanizmu na podstawie pięciu punktów kalibracji z~tabeli~#ref(<tab-punkty-kalibracji>, supplement: none). W~programie średnie rozstawy palców zapisano w~tablicy `ZMIERZONE_SZEROKOSCI`, a~odpowiadające im nastawy kąta w~tablicy `KATY_DLA_SZEROKOSCI`. Elementy o~tym samym indeksie tworzą jeden punkt kalibracji.]

Dla zadanej szerokości $w$ pomiędzy skrajnymi punktami kalibracji funkcja `szerokoscNaKat()` oblicza kąt metodą interpolacji liniowej. W~tym celu wyszukuje dwa sąsiednie punkty $(w_(i-1), alpha_(i-1))$ i $(w_i, alpha_i)$, dla których $w_(i-1) < w <= w_i$. Kąt odpowiadający zadanej szerokości obliczany jest ze wzoru

$ alpha(w) = alpha_(i-1) + (w - w_(i-1)) / (w_i - w_(i-1)) dot (alpha_i - alpha_(i-1)). $

Dla szerokości mniejszej lub równej 52,00~mm funkcja zwraca bezpośrednio 45°, a~dla szerokości większej lub równej 71,94~mm zwraca 120°. Z~tego względu dla największej nastawy dostępnej w~aplikacji (`GRAB 72`) przyjmowany jest kąt 120°. Oba warunki sprawdzane są przed rozpoczęciem pętli wyszukującej przedział interpolacji, co przedstawiono w~listingu~#ref(<kod-interpolacja>, supplement: none).

#figure(
  kind: raw,
  supplement: [Listing],
  caption: [Wyznaczanie kąta w funkcji `szerokoscNaKat()`],
)[
  #block(width: 100%, breakable: false, fill: rgb("#f4f5f6"), inset: 6pt)[
    #set align(left)
    #set par(justify: false, leading: 0.45em)
    ```cpp
    int szerokoscNaKat(float szerokoscMm) {
      if (szerokoscMm <= ZMIERZONE_SZEROKOSCI[0]) {
        return KATY_DLA_SZEROKOSCI[0];
      }

      int ostatniPunkt = LICZBA_PUNKTOW_KALIBRACJI - 1;
      if (szerokoscMm >= ZMIERZONE_SZEROKOSCI[ostatniPunkt]) {
        return KATY_DLA_SZEROKOSCI[ostatniPunkt];
      }

      for (int i = 1; i < LICZBA_PUNKTOW_KALIBRACJI; i++) {
        if (szerokoscMm <= ZMIERZONE_SZEROKOSCI[i]) {
          float udzial =
              (szerokoscMm - ZMIERZONE_SZEROKOSCI[i - 1]) /
              (ZMIERZONE_SZEROKOSCI[i] -
               ZMIERZONE_SZEROKOSCI[i - 1]);
          float kat = KATY_DLA_SZEROKOSCI[i - 1] +
                      udzial * (KATY_DLA_SZEROKOSCI[i] -
                                KATY_DLA_SZEROKOSCI[i - 1]);
          return round(kat);
        }
      }

      return KATY_DLA_SZEROKOSCI[ostatniPunkt];
    }
    ```
  ]
] <kod-interpolacja>

Wartość zmiennej `udzial` określa względne położenie zadanej szerokości w~wybranym przedziale. Przykładowo dla polecenia `GRAB 55` program wybiera rozstawy 52,00~mm i~57,42~mm, którym odpowiadają kąty 45° i~66°. Po podstawieniu tych wartości do wzoru otrzymuje się około 56,62°. Funkcja `round()` zaokrągla wynik do pełnych stopni, wobec czego do funkcji `ustawKat()` przekazywana jest wartość 57°.

=== Zmiana położenia palców

Od bieżącej nastawy do wyznaczonego kąta program przechodzi stopniowo. Funkcja `ustawKat()` zmienia kąt o~1° w~każdym kroku, po czym odczekuje 10~ms. W~tym czasie świeci dioda podłączona do wyprowadzenia D13. Dioda gaśnie po wykonaniu funkcji.

Przy otwieraniu palców program zachowuje ostatnią nastawę szerokości chwytu. Jeżeli po poleceniu `GRAB 55` wysłano `ZERO`, w~odpowiedzi na `STATUS` pojawią się wartości `angle=120` i `width=55.0`. Kolejne polecenie `GRAB` bez argumentu spowoduje ponowne zamknięcie palców dla nastawy 55~mm. Obie wartości zwracane przez `STATUS` pochodzą z~pamięci programu. Chwytak nie ma czujników rozstawu palców ani siły chwytu.

Sygnał `STATE` modułu HC-05 doprowadzono do wyprowadzenia D4, jednak program nie odczytuje jego stanu. Nie sprawdza również czasu, jaki upłynął od ostatniego polecenia. Po utracie łączności z~komputerem palce nie otwierają się automatycznie. Polecenia `ZERO` i~`RELEASE` służą do sterowania chwytakiem i~nie pełnią funkcji bezpieczeństwa.
