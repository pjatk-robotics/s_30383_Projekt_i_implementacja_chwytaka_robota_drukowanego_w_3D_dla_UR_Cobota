= Wstęp <Wstep>

#import "zmiany.typ": zmiana

#zmiana[Przy doborze chwytaka do robota trzeba uwzględnić sposób pobierania, przenoszenia i~odkładania przedmiotu @BabinGosselin2021. Znaczenie mają przy tym jego masa, podatność na odkształcenia oraz ewentualna zmiana nachylenia podczas ruchu ramienia @Cutkosky1989 @RoaSuarez2015. Jeśli tym samym chwytakiem mają być przenoszone przedmioty o~różnych kształtach, przy projektowaniu palców należy uwzględnić miejsca styku z~każdym z~nich.]

#zmiana[Przy chwytaniu kostki płaskie palce mogą przylegać całą szerokością do dwóch przeciwległych ścianek. Gdy te same palce obejmują puszkę, krzywizna jej bocznej ścianki ogranicza kontakt do dwóch wąskich pasów. Od rozmieszczenia miejsc styku zależy stabilność chwytu @BicchiKumar2000 @RoaSuarez2015.]

#zmiana[Aby zapewnić dobre przyleganie palców do ścianek kostki, w~chwytaku do robota UR7e zastosowano płaskie powierzchnie chwytne. W~miejscach styku z~puszką naklejono piankę antypoślizgową EVA, aby ograniczyć jej przesuwanie się między palcami. Regulacja rozstawu palców pozwala dostosować chwyt do długości krawędzi kostki lub średnicy puszki. Palce wykonano metodą druku 3D, dzięki czemu w~razie potrzeby można zmienić ich kształt i~wydrukować je ponownie bez wymiany pozostałych części chwytaka.]

== Cel pracy

Celem pracy było zaprojektowanie i~wykonanie chwytaka dwupalczastego do robota współpracującego Universal Robots UR7e oraz opracowanie oprogramowania umożliwiającego sterowanie robotem i~chwytakiem z~jednego komputera. Założono, że operator będzie mógł sterować ruchem ramienia i~palców z~klawiatury, a~po zapisaniu pozycji roboczych uruchomić zaprogramowaną sekwencję ruchów.

== Zakres pracy

Przeanalizowano sposoby chwytania przedmiotów oraz możliwości wykonania części chwytaka metodą druku 3D. Opracowano model przestrzenny, wydrukowano poszczególne elementy i~zmontowano chwytak. Do napędu palców zastosowano serwomechanizm. Przygotowano układ zasilania i~napisano program mikrokontrolera, który odbiera polecenia z~komputera i~steruje serwomechanizmem.

W~języku Python opracowano aplikację do obsługi stanowiska. Jako przykład automatycznego sterowania robotem i~chwytakiem zaprogramowano sekwencję układania kostek. Kolejne pozycje robota wyznaczane są na podstawie długości krawędzi kostki oraz zapisanych przez operatora pozycji pobrania i~odłożenia.

Przeprowadzono kalibrację chwytaka, oceniono powtarzalność rozstawu palców i~zmierzono masę narzędzia. Do zademonstrowania chwytania przedmiotów o~różnych kształtach wykorzystano kostkę i~puszkę napoju. Sprawdzono także działanie łącza Bluetooth i~zachowanie chwytaka po przerwaniu łączności oraz odłączeniu zasilania. Dla sekwencji automatycznej opracowano plan prób na stanowisku z~robotem.
