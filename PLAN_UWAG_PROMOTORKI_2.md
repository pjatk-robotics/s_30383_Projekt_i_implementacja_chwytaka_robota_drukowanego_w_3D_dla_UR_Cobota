# Plan zmian po drugiej turze uwag promotorki

**Stan na 22 grudnia 2026 r.** Punkty 3–11 wprowadzono w źródłach Typst. Pozostałe punkty czekają na decyzję autora. Numery stron, tabel i rysunków dotyczą [egzemplarza z komentarzami](<file:///C:/Users/radek/Downloads/main%20z%20komentarzem%202.pdf>). Nowa tabela ramion poprzedza dotychczasową tabelę 1. Układ stron i numerację trzeba sprawdzić po kompilacji przez autora. Każdy z 13 punktów odpowiada jednej adnotacji. Warianty oznaczone literami można zatwierdzać oddzielnie.

**Proponowana kolejność**  
Punkty 12–13 można uzupełnić po zebraniu zdjęć i filmu. Punkty 1–2 dotyczą wersji do złożenia.

## Sprawy formalne

- [ ] **1. Tytuł pracy · s. 1**  
  Promotorka zapowiada późniejszą zmianę tematu na oficjalny. Na razie zachować obecny tytuł. Po potwierdzeniu brzmienia ujednolicić pola `title`, `title-pl` i `title-en` w `main.typ`. Sprawdzić również tytuł w raporcie AI.

- [ ] **2. Oświadczenie AI · s. 5**  
  Promotorka pyta o źródło wymogu. Oświadczenie jest w recenzowanym PDF-ie, ale jego wyświetlanie zostało już wyłączone w szablonie. Zostawić wersję roboczą bez zmian. Przy składaniu pracy uwzględnić oświadczenie za stroną tytułową oraz na płycie. Raport użycia AI dołączyć osobno. [PJATK – Dla studenta, Obrony, Komplet dokumentów](https://pja.edu.pl/dla-studenta/#:~:text=Komplet%20dokument%C3%B3w) · [Wzór oświadczenia](https://pja.edu.pl/wp-content/uploads/2026/09/Oswiadczenie-studenta_AI.pdf).

  Proponowana odpowiedź dla promotorki  
  > Tak, znalazłem tę informację na stronie PJATK w sekcji „Dla studenta” → „Obrony” → „Komplet dokumentów”. Uczelnia wymaga, aby oświadczenie o użyciu AI było oprawione z pracą zaraz za stroną tytułową. Raport użycia AI składa się osobno.

## Wstęp i teoria

- [x] **3. Płynność wstępu · s. 15**  
  Przeredagowano trzy akapity przed „Celem pracy” w `contents/introduction.typ`. Porównanie chwytu kostki i puszki prowadzi do uzasadnienia kształtu palców i zastosowania pianki EVA. Zachowano wszystkie źródła, cel i zakres pracy.

- [x] **4. Ramiona robotów i szersze podstawy teoretyczne · s. 17**  
  **4a.** W 2.1 opisano budowę, stopnie swobody i przestrzeń roboczą manipulatora. W tabeli `tab-ramiona` porównano trzy ramiona UR i jedno FANUC. Oznaczenie UR7e-920 dotyczy modelu z zestawienia producenta. W opisie stanowiska zachowano UR7e.  
  **4b.** W 2.3–2.6 uzupełniono podstawy druku FDM, napędów, regulacji, zasilania i transmisji szeregowej. W `references.bib` dodano źródła do rozdziału 2.

- [x] **5. Ruch ramienia UR · s. 17**  
  Do 2.1.3 przeniesiono opis TCP, orientacji, obciążenia i środka ciężkości. Dodano kinematykę prostą i odwrotną oraz porównanie poleceń `speedj` i `movel`.

- [x] **6. Chwytanie przedmiotów · s. 17**  
  W 2.2 omówiono wybór miejsc styku, dostęp palców przy pobieraniu i odkładaniu, równowagę, ograniczenie ruchu przez kształt palców, wpływ tarcia oraz możliwość poślizgu i obrotu. Zachowano dotychczasową tabelę rodzajów chwytu i wzór dotyczący tarcia.

- [x] **7. Zastosowania chwytaków · s. 17, tabela 1**  
  **7a.** W 2.2.2 dodano przykłady obsługi obrabiarki, przenoszenia szkła i blachy perforowanej oraz pakowania owoców.  
  **7b.** Schematy zastąpiono czterema grafikami produktowymi OnRobot w układzie 2 × 2. Każdy model ma osobne odwołanie do strony producenta. W tekście porównano części chwytne widoczne na ilustracjach.  
  **7c.** Na prośbę autora uzupełniono opis mocowania czterech chwytaków na UR7e oraz sposobów podłączenia i wymagań dotyczących oprogramowania. Podstawą opisu jest dokumentacja producentów.

- [x] **8. Wzór w części o napędzie · s. 19, obecnie 2.4**  
  Dodano wzór na wartość momentu siły działającej na jedno ramię orczyka `M = r F sin(φ)` oraz objaśnienie kierunku siły w łączniku krzywoliniowym i podziału momentu przy symetrycznym obciążeniu. Symbol α pozostawiono dla nastawy serwomechanizmu w rozdziale o kalibracji.

## Konstrukcja i wyniki

- [x] **9. Czytelność wymiarów CAD · s. 22–25**  
  **9a.** Wprowadzono zaakceptowany widok bazy od dołu z pogrubionymi opisami 12 pt.  
  **9b.** W `contents/wymiary.typ` odtworzono łącznie osiem widoków poglądowych z 39 oznaczeniami wymiarowymi. Przy wycięciu palca dodano powiększenie. Rysunki 3–8, 10 i 11 w egzemplarzu promotorki mają teraz numery 4–9, 11 i 12. Podgląd w szerokości kolumny pracy sprawdzono w `output/pdf/Rysunki-wymiarowe-A4.pdf`. Geometrię odtworzono ze zrzutów Fusion. Próbę na papierze i kontrolę całej pracy po kompilacji pozostawiono do wykonania.

- [x] **10. Wyniki pomiarów dla pięciu nastaw kąta · s. 26, pkt 3.1.3**  
  W 3.1.3 umieszczono tabelę pięciu punktów kalibracji bezpośrednio pod opisem pomiarów. W opisie interpolacji i w 4.1 pozostawiono odsyłacze. Sprawdzono średnie z 25 odczytów i zgodność par z programem Arduino. Serię ZERO zachowano osobno.

  | Nastawa kąta | 45° | 66° | 86° | 101° | 120° |
  |---|---:|---:|---:|---:|---:|
  | Średni rozstaw palców [mm] | 52,00 | 57,42 | 62,92 | 67,04 | 71,94 |

- [x] **11. Powtarzające się fotografie · s. 27, dawny rys. 15**  
  Usunięto zestawienie fotografii chwytaka od tyłu i powiązany akapit. Zachowano zdjęcia od przodu, oryginały plików oraz objaśnienie przesunięcia powierzchni chwytnych w opisie profilu palców. Obecny rys. 15 przedstawia model przed złożeniem.

## Dokumentacja stanowiska

- [ ] **12. Montaż i zdjęcia stanowiska · s. 36**  
  **12a.** W 3.1.1 na s. 22 jest już opis czterech otworów i przykręcenia bazy do kołnierza UR7e. Na końcu 3.1 umieścić zdjęcie zamontowanego chwytaka z widocznym połączeniem i odsyłaczem do 3.1.1. Uzupełnić opis tylko o potwierdzone szczegóły.  
  **12b.** W 3.5 w `contents/use-cases.typ` pokazać całe stanowisko, miejsce pobierania i odkładania kostek. Jeżeli są dostępne oba ustawienia początkowe, zestawić je obok siebie. Potrzebne są zdjęcia z robotem, w materiałach projektu znalazłem zdjęcia samego chwytaka.

- [ ] **13. Stopklatka i odnośnik do filmu · s. 36, koniec 3.5**  
  Wybrać klatkę, na której widać chwytak podczas przenoszenia kostki. Podać czas kadru i odwołanie do własnego nagrania w `references.bib` z autorem, tytułem, datą i adresem YouTube. Potrzebne jest nagranie lub link dostępny dla odbiorców pracy. Nie zakładać na podstawie jednej demonstracji, że wykonano wszystkie próby zaplanowane w rozdziale 4.

## Po akceptacji

Wprowadzać tylko zatwierdzone punkty. Po każdym etapie sprawdzić odwołania w źródłach i wskazać zmienione podrozdziały. Po kompilacji przez autora sprawdzić w nowym PDF-ie numerację, spisy, układ tabel i czytelność ilustracji.
