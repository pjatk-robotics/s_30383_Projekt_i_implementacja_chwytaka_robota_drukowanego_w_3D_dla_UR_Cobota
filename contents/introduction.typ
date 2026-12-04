= Wstęp <Wstep>

Współpraca robota z przedmiotem wymaga narzędzia końcowego, którego geometria i sposób sterowania odpowiadają zadaniu. W tej pracy opracowywany jest chwytak dwupalczasty przeznaczony do montażu na cobocie Universal Robots oraz oprogramowanie demonstracyjnego stanowiska. Program przyjmuje nastawy szerokości 52--72 mm, a dokładność rzeczywistego rozstawu i stabilność chwytu wymagają oceny pomiarowej. Nie oznacza to uniwersalności względem dowolnego kształtu: przedmiot musi zapewniać odpowiednie powierzchnie kontaktu, a jego masa, podatność, położenie i warunki chwytu powinny zostać ocenione przed próbą.

Kostki sześcienne o nominalnym boku 58 mm wykorzystano jako przykład do pokazania ruchów robota, ręcznego pobrania i odkładania oraz zaprogramowanej sekwencji układania. Wymiar kostki określa odstępy w tej demonstracyjnej sekwencji, lecz nie wyznacza jedynego zastosowania chwytaka. W dalszej części odróżniono zakres nastawy szerokości chwytu od wymiaru użytego detalu oraz wskazano, które właściwości wymagają pomiaru na fizycznym stanowisku.

== Cel i zakres pracy

Celem pracy jest zaprojektowanie i opisanie chwytaka dwupalczastego, przygotowanie sterowania serwomechanizmem oraz integracja układu z programem obsługującym cobota UR. Program przyjmuje nastawy szerokości 52--72 mm. Kostki 58 mm służą do demonstracji przykładowego zadania robota, a projekt nie ogranicza się do ich chwytania. Celem weryfikacyjnym jest określenie sposobu sprawdzenia kalibracji, powtarzalności, utrzymania przedmiotu i zachowania kompletnego stanowiska oraz przygotowanie protokołów do zapisu wyników serii prób fizycznych.

Zakres pracy obejmuje analizę zagadnień chwytania i wytwarzania addytywnego, ustalenie wymagań funkcjonalnych oraz jakościowych, opis modelu CAD i jego elementów, a także przedstawienie firmware i programu Python. Uwzględniono ręczne sterowanie robotem, komunikację z chwytakiem, demonstracyjną sekwencję przenoszenia kostek oraz protokoły prób. Obejmują one zapis pomiarów rozstawu, serii powtórzeń, masy chwytaka i prób przenoszenia detali. Wyniki powinny być interpretowane wraz z opisem przyrządów, konfiguracji stanowiska, warunków pomiaru i przyjętych kryteriów.

Zakres wniosków z pracy będzie wynikał z przeprowadzonych pomiarów i prób. Ocena zastosowania w konkretnym procesie wymaga odniesienia wyników do warunków pracy i kryteriów przyjętych dla tego procesu.

== Struktura dokumentu

Rozdział drugi omawia kontekst techniczny, założenia projektowe, zagadnienia chwytania oraz druk 3D. Następnie przedstawiono wymagania, scenariusze użycia i model konstrukcji, po czym opisano firmware, interfejs Python oraz współpracę z robotem. Ostatnia część zawiera protokoły pomiarów i prób fizycznych. Kostki o boku 58 mm pojawiają się w dokumentacji jako demonstracyjny detal i parametr układania. Wyniki serii prób pozwolą ocenić powtarzalność, stabilność chwytu i działanie całego stanowiska.

== Uwagi dotyczące wykorzystania AI

Treść merytoryczna pracy, w szczególności część projektowa, analiza oraz wnioski, stanowi samodzielne opracowanie autora. Narzędzia AI mogą być wykorzystywane wyłącznie pomocniczo (np. redakcja językowa), zgodnie z aktualnymi wytycznymi PJATK i z obowiązkiem przygotowania raportu użycia AI, jeśli takie narzędzia zostały użyte.
