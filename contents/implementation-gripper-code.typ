= Implementacja oprogramowania --- firmware chwytaka

== Architektura

Firmware w `arduino/arduino.ino` steruje serwomechanizmem i interpretuje tekstowe komendy zakończone znakiem nowej linii. Kod używa biblioteki `SoftwareSerial` do komunikacji szeregowej przez piny cyfrowe @ArduinoSoftwareSerial. W tej wersji firmware przypisano komunikację do pinów 2 i 3, sygnał serwa do pinu 10, a diodę LED do pinu 13.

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
  [`ZERO`], [brak], [Ustawia kąt 137°],
  [`GRAB`], [opcjonalna szerokość w mm], [Ustawia kąt wyliczony z podanej albo zapamiętanej szerokości],
  [`WIDTH`], [szerokość w mm], [Zapamiętuje szerokość; nie porusza serwem],
  [`RELEASE`], [brak], [Zwiększa kąt o 20°, nie przekraczając 137°],
  [`STATUS`], [brak], [Zwraca zapamiętany kąt, szerokość i programowy zakres kątów],
)

Komenda `GRAB` przyjmuje zadaną szerokość, a firmware odejmuje od niej empiryczną korektę 3 mm przed przeliczeniem nastawy serwa. Korekta wynika ze wstępnych pomiarów, w których dla nastaw 52--67 mm rozstaw był większy o około 3 mm. Następnie nastawa jest ograniczana do zakresu kalibracji mechanicznej 52--72 mm. Przy dolnym ograniczeniu korekta nie pozwala osiągnąć mniejszego rozstawu: w pomiarze przed korektą `GRAB 52` dawało 55 mm. Dokładność po zmianie oraz powtarzalność wymagają ponownego pomiaru; firmware nie mierzy rzeczywistego rozstawu. Zależność używana do przeliczenia skorygowanej nastawy na kąt ma postać:

$
"nastawa_serwa" = "szerokość" - 3
$

$
"kąt(nastawa_serwa)" = 70 + ("nastawa_serwa" - 52) times frac(137 - 70, 72 - 52)
$

Firmware zaokrągla wynik do całkowitej wartości kąta. Odpowiedź `GRAB` podaje zadaną szerokość i skorygowaną nastawę serwa (`servo_gap`), a nie pomiar rzeczywistego rozstawu. Dokładność nastaw pośrednich po korekcie, powtarzalność, siłę chwytu i utrzymanie detalu należy ocenić w próbach.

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
