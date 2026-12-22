# Raport z redakcji pracy inżynierskiej

**Projekt i implementacja chwytaka robota drukowanego w 3D dla UR Cobota**  
Radosław Kiełt · s30383 · 20 grudnia 2026 r.

Redakcja objęła streszczenia, rozdziały I–IV, podpisy, spisy i dokumenty dotyczące AI. Rozdział V pozostaje do napisania przez autora. Podstawą zmian były przywrócone źródła Typst. Do porównania wykorzystano wszystkie 49 stron wcześniejszego PDF-u, 63 strony pracy inżynierskiej s20424 i uwagi promotorki z poprzedniej wersji.

**Najważniejsze sprawy przed złożeniem** to samodzielna interpretacja różnic między seriami, opracowanie wniosków, potwierdzenie danych na stronach tytułowych i uzupełnienie osobistej części raportu AI. Ten raport redakcyjny pozostaje poza pracą i poza załącznikiem uczelnianym.

## 1. Pliki i kopia bezpieczeństwa

- [Praca po redakcji, 47 stron](<D:/Inżynier prace/output/pdf/Praca-po-redakcji.pdf>)
- [Raport użycia AI, dwie strony do osobnego wydruku](<D:/Inżynier prace/output/pdf/Raport-uzycia-AI.pdf>)
- [Kopia 106 plików sprzed redakcji](<D:/Inżynier prace/kopie/przed-redakcja-20261220-112556.zip>)
- [Kopia źródeł, raportu i składu PDF sprzed korekty według uwag autora](<D:/Inżynier prace/kopie/przed-uwagami-20261220-122612.zip>)

Archiwum utworzono pod nową nazwą i porównano sumy SHA-256 wszystkich plików. Do kompilacji wykorzystano osobny katalog `output/pdf`. Podczas ostatniej korekty plik `main.pdf` w katalogu głównym pozostał bez zmian. Zachowano dokumenty referencyjne, bibliografię, schemat, zdjęcia, model CAD, oprogramowanie, testy i pliki pozycji. W pliku `contents/conclusions.typ` pozostał pierwotny komentarz techniczny niewidoczny w druku.

| Zmieniony plik | Zakres pracy |
|---|---|
| `main.typ` | Metryka, streszczenia, kolejność słów kluczowych, włączenie części rozdziału III w odpowiednich miejscach, wydzielenie raportu AI |
| `pjatk-template.typ` | Data na stronach tytułowych, obsługa pustego pola recenzenta, miejsce oświadczenia, zapis nazw spisów, wcięcia akapitów, pozycje podpisów, pogrubienie etykiet rysunków i łączenie obiektów z podpisami |
| `contents/introduction.typ` | Wprowadzenie do problemu, cel i zakres |
| `contents/context.typ` | Przebieg wywodu teoretycznego i porównanie sposobów chwytania |
| `contents/content.typ` | Opis budowy i wykonania, fotografie, odwołania do rzutów i źródła ilustracji |
| `contents/functional-requirements.typ` | Założenia dotyczące rodzaju przedmiotów, obciążenia i sterowania, włączone do 3.1 |
| `contents/non-functional-requirements.typ` | Masa narzędzia z akumulatorami i obciążenie robota w 3.1.1 |
| `contents/implementation-gripper-code.typ` | Układ zasilania, komunikacja, przeliczenie szerokości na kąt i odpowiedzi programu |
| `contents/implementation-python-interface.typ` | Zależności między modułami, opis ręcznego i automatycznego sterowania, wprowadzenia do listingów |
| `contents/use-cases.typ` | Opis pracy kompletnego stanowiska w 3.5 |
| `contents/testing.typ` | Przebieg badań, zachowanie danych, prezentacja wyników, odczyty z terminala oraz plan próby automatycznej |
| `contents/ai-report.typ` | Osobny dokument do kompilacji, zakres pomocy, kontrola techniczna i miejsca na oświadczenia autora |

## 2. Ocena rozdziałów po drugiej korekcie

**Streszczenia, s. 7 i 9.** Oba streszczenia przedstawiają budowę chwytaka, sposób kalibracji, komunikację oraz funkcje aplikacji. Zgodnie z uwagą autora pominięto przykłady demonstracyjne. Wyniki prób z kostką i puszką zachowano w rozdziale IV. Każde streszczenie składa się z jednego akapitu. Tekst polski liczy 763 znaki ze spacjami, angielski 682. W obu wersjach uporządkowano alfabetycznie pięć haseł.

**I. Wstęp, s. 15.** Podobnie jak na s. 13 wzorca najpierw przedstawiono problem, następnie powód podjęcia pracy i dwa krótkie podrozdziały. Kostka i puszka ilustrują różnice w sposobie chwytania przedmiotów. Cel obejmuje wykonanie chwytaka i wspólne sterowanie nim oraz robotem. Sekwencja układania kostek stanowi przykład zastosowania aplikacji. Szczegóły pomiarów pozostały w rozdziale IV. Usunięto powtórzenie o zasadach AI, zachowując oświadczenie i załącznik.

**II. Podstawy teoretyczne i przegląd rozwiązań, s. 17–20.** Pięć głównych podrozdziałów obejmuje ruch i chwyt, druk 3D, napęd, sterowanie z zasilaniem oraz komunikację. W ramach 2.1 zestawiono sposoby chwytania i wyjaśniono siłę docisku oraz tarcie. Kolejne pojęcia pojawiają się w związku z pytaniami o budowę palców, przeniesienie ruchu i sposób zadania kąta. Cytowania towarzyszą twierdzeniom, do których się odnoszą. Dane katalogowe zachowują warunki zasilania. Przegląd pozostał krótszy niż we wzorcu, gdyż nie rozszerzano go o zagadnienia spoza projektu.

**III. Projekt i wykonanie chwytaka, s. 21–36.** Zachowano zdjęcia skrajnych położeń na początku rozdziału. W podrozdziale 3.1.2 na s. 24 doprecyzowano, że każdy palec wydrukowano z PLA jako jeden element. W podrozdziale 2.2 wyjaśniono, jak druk 3D pozwala uzyskać taki kształt. Osobno opisano oklejenie powierzchni styku pianką EVA. Opis łączy prowadzenie palców z ruchem orczyka oraz kalibracją. Nie dopisano przyczyn doboru gęstości wypełnienia. W opisie aplikacji każdy listing odpowiada określonej czynności, od sprawdzenia nastawy po kontrolę pozycji robota. Autorska biblioteka `cobot` jest odróżniona od bibliotek zewnętrznych. Tabele zachowują szczegóły poleceń, połączeń i obsługi klawiatury, dzięki czemu tekst nie powtarza całej instrukcji.

**IV. Badania i wyniki, s. 37–40.** Po krótkim wprowadzeniu każda seria ma nazwę odpowiadającą badanemu zjawisku. Cel i warunki poprzedzają tabelę, po której opisano wynik. Oddzielono powtarzalność od zgodności z nastawą, próbę ruchową od statycznej, kontrolę komunikacji od oceny ruchu i testy programu od planowanej próby fizycznej. W punkcie 4.5 połączono opis próby komunikacji z przykładem odczytów dla nastawy 52 mm. Nie dodano przyczyn niepowodzeń.

**V. Wnioski, s. 41.** Zachowano wyłącznie nagłówek. Nie ma jeszcze tekstu, którego styl, poprawność lub związek z celem można byłoby ocenić. Proponowany układ podano w punkcie 7 raportu.

## 3. Co stało się z przypadkami użycia i wymaganiami

Promotorka na s. 22 dokumentu z uwagami zasugerowała przeniesienie założeń do części projektowej, a kryteriów oceny do badań. W materiałach nie znaleziono wymogu zachowania kart przypadków użycia. Zrezygnowano z powtarzanych pól aktora, warunków i rezultatu. Zachowano treść wszystkich sześciu sytuacji.

| Poprzedni zapis | Miejsce i zachowany zakres |
|---|---|
| UC-01 | 3.4.3 i 3.5. Sterowanie z klawiatury, podawanie kolejnej kostki w tym samym miejscu i układanie trzech kostek |
| UC-02 | 3.4.4 i 3.5. Zapis dwóch pozycji, wyświetlenie współrzędnych i ponowne wykorzystanie danych |
| UC-03 | 3.3, 3.4.2 i 4.5. Parowanie, port szeregowy, obsługa poleceń i znaczenie odpowiedzi |
| UC-04 | 3.4.1 i 3.5. Uruchomienie aplikacji, sprawdzenie urządzeń i przestrzeni ruchu |
| UC-05 | 3.5. Odłożenie przedmiotu, zakończenie sterowania, wysłanie `ZERO` i zamknięcie połączeń |
| UC-06 | 3.4.5–3.4.6, 3.5 i 4.7. Pobieranie z rzędu albo stosu, kompletność pozycji, przerwanie i ocena ułożenia kostek |
| Dawne 3.6 | Założenia w 3.1, sposób sterowania w 3.3–3.5, zakres nastaw w 3.4.2, kryteria oceny w 4.1–4.7 i ryzyko zakleszczenia w 2.1.2 |

## 4. Przykłady redakcji

Przykłady pochodzą z wcześniejszej i nowej wersji pracy autora. Pominięto znaczniki składu i numery cytowań.

| Miejsce | Przed redakcją | Po redakcji |
|---|---|---|
| Wstęp | „Współpraca robota z przedmiotem wymaga narzędzia końcowego, którego geometria i sposób działania odpowiadają zadaniu.” | „Przy przenoszeniu przedmiotów za pomocą robota jednym z pierwszych problemów jest dobór chwytaka.” |
| Teoria zasilania | „Schemat powinien zatem pokazywać osobno źródło zasilania, przetwornicę, rozgałęzienie zasilania odbiorników, połączenia masy oraz przewód sygnałowy.” | „W układzie bez separacji galwanicznej wspólna masa obu urządzeń stanowi punkt odniesienia dla sygnału sterującego.” |
| Kąt serwomechanizmu | „W pętli funkcji `szerokoscNaKat()` zmienna `udzial` określa względne położenie zadanej szerokości w wybranym przedziale.” | „Wartość zmiennej `udzial` określa względne położenie zadanej szerokości w wybranym przedziale. Przykładowo dla polecenia `GRAB 55` program wybiera rozstawy 52,00 mm i 57,42 mm, którym odpowiadają kąty 45° i 66°.” |
| Planowanie ruchów | „Zapisanie dwóch pozycji bazowych pozwala wyznaczyć punkty kolejnych cykli na podstawie wymiaru kostki.” | „Przy układaniu kostek jedna na drugiej miejsce odłożenia każdej kolejnej kostki znajduje się o długość jej krawędzi wyżej niż poprzednie.” |
| Próby z puszką | „Podczas zmiany nachylenia chwytaka o 90° puszkę utrzymano w dwóch z pięciu prób.” | „W serii ze zmianą nachylenia chwytaka o 90° dwie próby zakończyły się powodzeniem. W pozostałych trzech chwytak nie utrzymał puszki.” |

## 5. Powtórzenia i przejścia

- Zakres 52–72 mm opisano przy sprawdzaniu nastawy w aplikacji. W kalibracji podano zmierzone rozstawy i wynikające z nich punkty interpolacji.
- Krawędź 58 mm jest potrzebna do obliczenia przesunięć i opisania badanej kostki. We wstępie wystarczy informacja o zależności pozycji od wymiaru kostki.
- Zamiast powtarzać opis Bluetooth, w teorii wyjaśniono przesyłanie danych, w projekcie powiązano moduł z mikrokontrolerem i terminalem, a w badaniach pokazano zarejestrowane odpowiedzi.
- Odczyt pozycji TCP prowadzi do zapisu punktów bazowych. Różnica wysokości kolejnych warstw uzasadnia sposób obliczania punktów odłożenia. Brak pomiaru rozstawu przez program uzasadnia użycie suwmiarki.
- Zastosowano czas przeszły przy wykonanych czynnościach i teraźniejszy przy działaniu układów. Plan badania pozostaje w czasie przyszłym. Nazwy poleceń i zarejestrowane komunikaty zachowują pisownię programu.

## 6. Sprawy wymagające wiedzy i oceny autora

### Pomiary i interpretacja

1. **Kalibracja i powtarzalność, tabele 7–8.** Dla nastawy 52 mm w dwóch badaniach podano średnie 52,00 i 53,00 mm. Dla 62 mm wynoszą one 62,92 i 62,04 mm. Warto ustalić datę kalibracji, wersję programu, kolejność pomiarów i sposób dojścia do każdej nastawy. Ocenę porównywalności serii pozostawiono autorowi. Obecność pianki w trakcie pomiarów została potwierdzona. Nie ma podstaw do korygowania wartości o jej grubość.
2. **Oznaczenia nastaw.** W tabeli 7 nazwy poleceń pochodzą z zapisu kalibracji. W tabeli 4 z kątem 66° powiązano zmierzoną średnią 57,42 mm. Trzeba ustalić, jak w chwili kalibracji zadawano kąty i jak nazwy serii mają się do późniejszego programu interpolującego. Dla serii `GRAB 57` zachowano odczyt 58 mm i rozstęp 1,00 mm. Wyjaśnienie tego odczytu wymaga zapisu przebiegu próby.
3. **Przyrządy i obiekty.** Źródła podają zakres suwmiarki do 154 mm. Nie ustalono jej rozdzielczości, modelu i rozdzielczości wagi, masy kostki ani wymiarów puszki. W tabeli 9 pozostawiono nazwę ATmega328P przy 7 g. Autor powinien sprawdzić, czy zważono sam układ czy płytkę z mikrokontrolerem.
4. **Próby z obciążeniem.** Do samodzielnej interpretacji pozostają trzy nieudane próby przy zmianie nachylenia o 90°. Obserwacje nie pozwalają przypisać im konkretnej przyczyny. Warto odszukać informację, w którym momencie doszło do utraty chwytu. Nastawy 55 mm z prób ruchowych nie przypisano próbie godzinnej. W tej ostatniej udokumentowano jeden przypadek z obciążeniem 520 g.
5. **Komunikacja, tabele 11 i 12.** Seria 20 cykli i 160 poleceń obejmowała nastawę 57 mm. Cztery odczyty dla 52 mm pochodzą z odrębnego sprawdzenia finalnego programu. Pełnej serii na tej wersji nie udokumentowano. W [kopii sprzed korekty 4.5](<D:/Inżynier prace/kopie/przed-korekta-4-5-20261220-130158.zip>) zachowano pełny zapis tabeli, w tym wcześniejsze `OK ZERO -> 155`, `STATUS angle=120 width=72.0`, `OK GRAB target=57.0 angle=64`, `STATUS angle=64 width=57.0`, po `RELEASE` kąt 104° i `angle=104 width=57.0`, a po ponownym otwarciu `angle=120`.
6. **Praca kompletnego stanowiska.** Materiały nie zawierają wyników fizycznej próby automatycznego zbudowania stosu trzech kostek. W 4.7 pozostaje plan. Testy jednostkowe programu wykorzystują obiekty zastępujące urządzenia. W tej redakcji nie uruchamiano robota i nie wykonywano nowych prób.

### Konstrukcja i literatura

- Przyjęte gęstości wypełnienia 60%, 80% i 100% są udokumentowane. Nie ustalono przesłanek wyboru tych konkretnych wartości, modelu drukarki, programu przygotowującego wydruk, profilu druku ani zmierzonych luzów prowadzenia. Brak zapisu odrębnej próby trwałości lub pomiarów odkształcenia. Występowanie uszkodzeń pozostało kryterium oceny.
- Materiały nie rozstrzygają wariantu płytki HC-05, poziomów logicznych, zabezpieczenia pakietu ogniw, wydajności prądowej konkretnej płytki przetwornicy przy obciążeniu ani konfiguracji obciążenia w sterowniku UR7e. Same dane katalogowe elementów nie potwierdzają wyników pomiaru gotowego stanowiska. Nie zadeklarowano zgodności stanowiska z normą bezpieczeństwa.
- W 2.2 warto rozważyć publikację dotyczącą bezpośrednio gęstości i wzoru wypełnienia PLA, jeśli autor zamierza uzasadniać ich wpływ na wytrzymałość. W 2.3 przy szerszym opisie przełożenia przyda się źródło z mechaniki mechanizmów. W 4.1–4.2 materiał z metrologii może pomóc przy ewentualnej ocenie niepewności. Nie dodano niepotwierdzonych pozycji do bibliografii.
- Dla 3.4.4 dostępne są [dokumentacja RTDE](https://docs.universal-robots.com/tutorials/communication-protocol-tutorials/rtde-guide.html) i [zestawienie interfejsów Universal Robots](https://www.universal-robots.com/articles/ur/interface-communication/overview-of-client-interfaces/). Parametry użyte przez aplikację porównano z kodem. Dla ATmega328P sprawdzono [kartę produktu Microchip](https://www.microchip.com/en-us/product/atmega328p). Bezpośredniego adresu PDF w bibliografii nie udało się otworzyć w narzędziu. Warto potwierdzić dostępność cytowanej wersji karty.
- Przy kontroli parametrów wykorzystano [arkusz MG996R](https://www.electronicoscaldas.com/datasheet/MG996R_Tower-Pro.pdf), [dokumentację LM2596](https://www.ti.com/lit/gpn/LM2596), [opis SPP](https://www.bluetooth.com/specifications/specs/serial-port-profile-1-2/) i [kartę UR7e](https://www.universal-robots.com/manuals/EN/DataSheets/UR7e_techsheet_pdf_online/UR7e_techsheet_en.pdf). Sprawdzono kompletność odwołań do wszystkich 18 pozycji. Kontrola nie obejmowała pełnej recenzji wszystkich publikacji naukowych.

## 7. Proponowany plan rozdziału V do samodzielnego opracowania

Podobnie jak na s. 61 wzorca można rozpocząć od kilku powiązanych akapitów, a następnie wydzielić trudności. Poniższe pytania służą przygotowaniu własnej interpretacji. Nie są gotowymi wnioskami.

| Kolejność | Pytanie do rozstrzygnięcia przez autora | Materiał |
|---|---|---|
| 1. Cel i wykonane prace | Które elementy celu z 1.1 zostały wykonane, które sprawdzono w działaniu, a które nadal czekają na próbę? | 1.1–1.2 oraz 3.1–3.5 |
| 2. Rozstaw palców | Co pokazuje rozrzut w obrębie serii, a co odchylenie średniej od nastawy? Czy obie serie można porównać przy dostępnej dokumentacji? | Tabele 4, 7 i 8 |
| 3. Utrzymanie przedmiotu | Jak odnieść założenie o masie powyżej 0,5 kg do próby statycznej, przenoszenia i zmiany nachylenia? Jakie ograniczenia wynikają z liczebności prób? | 3.1 oraz 4.3–4.4, tabele 9 i 10 |
| 4. Program i urządzenia | Co wynika z odpowiedzi mikrokontrolera, co z odczytu pozycji TCP, a co z bezpośredniej obserwacji? Które wyniki dotyczą wcześniejszego programu? | 3.3–3.5 oraz 4.5–4.7 |
| 5. Granice oceny i rozwój | Jakich własności nie mierzono? Który kolejny pomiar lub wariant próby pomógłby rozstrzygnąć najważniejszą wątpliwość? | Własna ocena ograniczeń i plan z 4.7 |

### Proponowane 5.1. Napotkane trudności

Do tego podrozdziału kwalifikują się wyłącznie zdarzenia, które autor rzeczywiście napotkał. Dla każdego można podać etap pracy, zauważony objaw, sposób sprawdzenia przyczyny, faktycznie podjęte działanie i jego udokumentowany rezultat. Przy braku potwierdzenia przyczyny wystarczy relacja z obserwacji.

Punktem wyjścia do przejrzenia notatek mogą być różnice między seriami pomiarowymi, zmiana nachylenia puszki oraz różne komunikaty terminala. Te zapisy nie przesądzają, że były to problemy konstrukcyjne lub że zostały rozwiązane. Jeżeli autor nie opisze przebiegu prac, lepiej pozostawić wyniki w rozdziale IV i nie tworzyć pustego podrozdziału 5.1.

## 8. Sprawy formalne i użycie AI

**Strony tytułowe.** Zachowano tytuł z projektu. Z uwagi promotorki na s. 1 poprzedniej wersji przyjęto luty 2027 jako miesiąc obrony i dopisano tytuł zawodowy mgr inż. W wersji angielskiej użyto MSc Eng. Brak danych recenzenta, więc pola są puste i nie wyświetlają tekstu zastępczego. Przed złożeniem trzeba potwierdzić tytuł pracy, datę, angielski zapis tytułu zawodowego i dane recenzenta. Data oświadczenia w szablonie nadal pochodzi z dnia kompilacji.

**Szablon.** Zgodnie z dyspozycją autora zachowano projektowy szablon Typst, krój EB Garamond 10 pkt, jego marginesy oraz cytowania numeryczne IEEE. [Ogólne wymogi wydawnicze PJATK](https://pja.edu.pl/wp-content/uploads/2024/06/Wymogi-wydawnicze-prac-dyplomowych.pdf) przewidują m.in. Times New Roman 12 pkt, interlinię 1,5, marginesy 2,5 cm, przypisy dolne i alfabetyczny układ bibliografii. Zastosowanie uczelnianego szablonu w wersji dostępnej w projekcie wymaga potwierdzenia z promotorką w zakresie tych różnic. Podpisy tabel i ilustracji przeniesiono nad obiekty, a źródła pod nie. Oba streszczenia mieszczą się w granicach wspólnych dla wymogów wydawniczych i procedury obrony.

**Załącznik AI.** Zgodnie z [procedurą dla studentów informatyki w Warszawie](https://pja.edu.pl/dla-studenta/) oświadczenie znajduje się w pracy, po obu stronach tytułowych i przewidzianych pustych odwrotach. Raport przygotowano do osobnego wydruku. Zachowano treść oświadczenia z szablonu. W załączniku ujęto dziewięć części odpowiadających [formularzowi uczelni](https://pja.edu.pl/wp-content/uploads/2026/09/Raport-uzycia-AI.pdf). Jest to wersja opracowana w Typst, bez podpisu.

[Wytyczne PJATK, § 12–15](https://gdansk.pja.edu.pl/wp-content/uploads/2026/04/Zarzadzenie-Rektora-PJATK-z-dnia-2026-04-01.pdf#page=5) rozdzielają wsparcie redakcyjne od samodzielnego opracowania zasadniczej treści. Opisano pracę z plikami, porównanie z wzorcem, redakcję, skład i kontrolę danych. Autor powinien samodzielnie sprawdzić zgodność raportu z całym przebiegiem prac, podać wersje wcześniej używanych narzędzi, opisać własny sposób weryfikacji, ocenić treść i podpisać dokumenty po potwierdzeniu prawdziwości oświadczeń. Kontrola techniczna wykonana przy redakcji nie zastępuje tej oceny.

## 9. Wynik kompilacji i kontroli

Typst 0.15.1 skompilował oba dokumenty bez błędów i ostrzeżeń. Praca ma 47 stron i zajmuje 21 455 474 bajtów. Osobny raport AI ma dwie strony. Sprawdzono podgląd wszystkich stron, w tym puste odwroty. Uporządkowano podziały stron przy opisie aplikacji, odpowiedziach terminala i planie próby. Rysunki CAD mają ciemne tło i drobne wymiary w oryginalnych grafikach. Główne wymiary podano również w tekście. Ewentualna poprawa czytelności wydruku wymagałaby jaśniejszych eksportów z programu CAD.

| Kontrola | Rezultat |
|---|---|
| Spis treści | 43 działające odsyłacze, prawidłowe początki rozdziałów na stronach 15, 17, 21, 37 i 41 |
| Spisy obiektów | 17 rysunków, 6 listingów i 12 tabel. Każdy odsyłacz prowadzi do strony z właściwym podpisem |
| Odwołania | Wszystkie 35 obiektów ma etykiety i odwołania w tekście. Zachowano wcześniejsze etykiety |
| Dane pomiarowe | Wszystkie 50 odczytów w ośmiu seriach zgodne z kopią. Ponowne obliczenie średnich, odchyleń standardowych próby i rozstępów dało zapisane wartości po zaokrągleniu |
| Pozostałe wyniki | Zachowano wiersze z masami i liczbami prób, przykład odpowiedzi dla 52 mm oraz warunki próby statycznej |
| Kod i ilustracje | Sześć listingów identycznych ze źródłami pracy sprzed redakcji. Sprawdzono zgodność z programami po pominięciu różnic w odstępach i łamaniu linii. Zestaw plików graficznych pozostał ten sam |
| Skład po uwagach autora | Pierwsze wiersze akapitów w obu streszczeniach i w tekście głównym mają wcięcie 15 pkt. Przy wszystkich 17 ilustracjach pogrubiono słowo „Rysunek”, numer i dwukropek. Opisy zachowały zwykły krój pisma. |
| Pliki | Od pierwszej kopii zmieniono 12 plików Typst. Korekta punktu 4.5 objęła `contents/testing.typ`, skład PDF pracy i ten raport. |

Do kompilacji użyto kroju z katalogu projektu. Poniższe polecenia należy wykonywać w głównym folderze projektu, gdy potrzebne będzie odtworzenie dokumentów po uzupełnieniach.

```powershell
typst compile --root . --font-path contents/assets/fonts main.typ output/pdf/Praca-po-redakcji.pdf
typst compile --root . --font-path contents/assets/fonts contents/ai-report.typ output/pdf/Raport-uzycia-AI.pdf
```

## 10. Porównanie z pracą s20424

Najbliższe wzorcowi są układ wstępu, rozpoczynanie części praktycznej od wyglądu i działania modelu, objaśnianie programu na przykładach oraz umieszczenie wyników blisko opisu prób. Podobnie jak w pracy wzorcowej opis wykonanych czynności przechodzi w wyjaśnienie zasady działania. Zrezygnowano z powtarzanych zapowiedzi kolejnych rozdziałów.

Różnice wynikają z projektu. W opisie chwytaka szczególne znaczenie mają kalibracja, geometria styku, współpraca dwóch urządzeń i rozróżnienie między nastawą a pomiarem. Stąd osobne zestawienia wyników i zachowanie krótkich fragmentów kodu. Pozostawiono własny szablon oraz automatyczne spisy. Porównanie treści rozdziałów nie wykazało wspólnych ciągów dziesięciu kolejnych słów po normalizacji tekstu. To pomocnicza kontrola redakcyjna, bez oceny antyplagiatowej. Porównanie rozdziału końcowego ogranicza się do jego planu.
