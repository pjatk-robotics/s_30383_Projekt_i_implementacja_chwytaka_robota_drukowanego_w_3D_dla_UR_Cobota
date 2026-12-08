= Implementacja oprogramowania --- firmware chwytaka

== Architektura

Firmware w `arduino/arduino.ino` steruje serwomechanizmem i interpretuje tekstowe komendy zakończone znakiem nowej linii. Kod używa biblioteki `SoftwareSerial` do komunikacji szeregowej przez piny cyfrowe @ArduinoSoftwareSerial oraz dołącza `PWMServo.h` do sterowania serwomechanizmem. W tej wersji firmware przypisano komunikację do pinów 2 i 3, sygnał serwa do pinu 10, a diodę LED do pinu 13. Zgodnie z informacją autora stanowiska zastosowano mikrokontroler ATmega328P o masie 7 g, przetwornicę LM2596 o masie 12 g, serwomechanizm MG-996R o masie 55 g i moduł Bluetooth SPP-C o masie 3 g. Masa wydrukowanego chwytaka wynosi 330 g, natomiast masa kompletnego układu z akumulatorami wynosi 420 g. Według przekazanych danych moduł obsługuje Bluetooth 3.0 BR oraz Bluetooth 4.0 BLE.

== Konfiguracja i protokół

#table(
  columns: (auto, auto, auto),
  align: (center, center, left),
  [*Funkcja*], [*Pin*], [*Opis w firmware*],
  [Sygnał serwa], [10], [Wyjście sterujące serwomechanizmem],
  [SoftwareSerial RX], [2], [Odbiór komend],
  [SoftwareSerial TX], [3], [Wysyłanie odpowiedzi],
  [Dioda LED], [13], [Włączana podczas procedury zmiany kąta],
)

Każda komenda jest tekstem zakończonym `\n`. Dostępne komendy:

#table(
  columns: (auto, auto, 1fr),
  align: (left, left, left),
  [*Komenda*], [*Argument*], [*Działanie w kodzie*],
  [`ZERO`], [brak], [Ustawia maksymalny kąt otwarcia 120° (odczyt: 72 mm)],
  [`GRAB`], [opcjonalna szerokość w mm], [Ustawia kąt wyliczony z podanej albo zapamiętanej szerokości],
  [`WIDTH`], [szerokość w mm], [Zapamiętuje szerokość; nie porusza serwem],
  [`RELEASE`], [brak], [Zwiększa kąt o 40°, nie przekraczając 120°],
  [`STATUS`], [brak], [Zwraca zapamiętany kąt i szerokość],
)

Komenda `GRAB` przyjmuje zadaną szerokość i interpoluje kąt serwa pomiędzy średnimi rozstawami z pięciu pomiarów: 52,00 mm → 45°, 57,42 mm → 66°, 62,92 mm → 86°, 67,04 mm → 101° oraz 71,94 mm → 120°. Kąty odpowiadają nastawom serwa dla komend 52, 57, 62, 67 i 72 mm. Firmware nie mierzy rzeczywistego rozstawu; w serii pomiarowej punkt `GRAB 57` miał rozstęp 1,0 mm, więc wymaga dodatkowej kontroli.

$
"kąt(szerokość)" = "interpolacja liniowa pomiędzy sąsiednimi punktami kalibracji"
$

Firmware zaokrągla wynik do całkowitej wartości kąta i ogranicza go do zakresu 45°--120°. Odpowiedź `GRAB` podaje zadaną szerokość i kąt serwa, a nie pomiar rzeczywistego rozstawu. Dokładność nastaw pośrednich, powtarzalność, siłę chwytu i utrzymanie detalu należy ocenić w próbach.

== Ograniczenia i sygnalizacja

Firmware nie monitoruje pinu `STATE`, nie raportuje stanu połączenia Bluetooth i nie implementuje timeoutu ani automatycznego powrotu do pozycji otwartej przy utracie komunikacji. `STATUS` zwraca wartość zapamiętaną przez program, a nie pomiar rzeczywistej pozycji palców.

Dioda na pinie 13 jest włączana na czas funkcji ustawiającej kąt serwa i wygaszana po jej zakończeniu. Nie sygnalizuje połączenia, gotowości ani błędu. Polecenia `ZERO` i `RELEASE` również nie są funkcjami bezpieczeństwa i nie potwierdzają fizycznego osiągnięcia zadanej pozycji.

== Przepływ danych

```
Program Python
      │ tekstowe komendy przez port szeregowy Bluetooth
      ▼
SoftwareSerial (piny 2 i 3)
      │
Firmware Arduino ── sygnał sterujący (pin 10) ── Serwomechanizm
      │
      └── dioda LED (pin 13; zmiana kąta)
```

Kod źródłowy w repozytorium zawiera inicjalizację sprzętu w `setup()`, obsługę komend w `obsluzKomende()` oraz przeliczenie szerokości w `szerokoscNaKat()`. Przed użyciem należy sprawdzić, czy przypisania pinów i wartości kalibracyjne odpowiadają zmontowanemu urządzeniu.
