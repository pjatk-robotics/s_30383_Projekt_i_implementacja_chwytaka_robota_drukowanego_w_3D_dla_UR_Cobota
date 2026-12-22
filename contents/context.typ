// Kolor oznaczeń w rozdziałach 2 i 3 ustawia się w pliku zmiany.typ.
#import "zmiany.typ": zmiana

== #zmiana[Ramiona robotów przemysłowych i~współpracujących]

=== #zmiana[Budowa i~przestrzeń robocza manipulatora]

#zmiana[Manipulator składa się z~członów połączonych przegubami. W~przegubie obrotowym jeden człon obraca się względem drugiego wokół wspólnej osi, a~w~przegubie przesuwnym przemieszcza się wzdłuż prowadnicy. W~manipulatorze szeregowym kolejne człony tworzą otwarty łańcuch kinematyczny, który biegnie od podstawy do kołnierza narzędziowego. Zmiana kąta w~jednym z~przegubów obrotowych wpływa na ustawienie wszystkich członów znajdujących się za nim w~tym łańcuchu @LynchPark2017.]

#zmiana[Od rodzaju przegubów i~wzajemnego położenia ich osi zależy sposób, w~jaki narzędzie może się poruszać. W~robocie kartezjańskim trzy prostopadłe do siebie osie przesuwne umożliwiają niezależną zmianę każdej ze współrzędnych położenia narzędzia. W~robocie typu SCARA (ang. _Selective Compliance Articulated Robot Arm_) dwa człony obracają się wokół równoległych osi, dzięki czemu narzędzie może przemieszczać się w~płaszczyźnie poziomej. Do jego podnoszenia i~opuszczania służy osobna oś przesuwna @FanucSCARA. W~sześcioosiowym ramieniu z~przegubami obrotowymi zarówno położenie, jak i~orientacja narzędzia wynikają z~obrotów poszczególnych członów @OSHARobotics @LynchPark2017.]

#zmiana[Liczba stopni swobody manipulatora określa, ile niezależnych współrzędnych potrzeba do opisania jego konfiguracji. W~ramieniu szeregowym o~sześciu niezależnych przegubach obrotowych współrzędnymi tymi są kąty obrotu przegubów. Z~kolei do określenia ustawienia sztywnego narzędzia w~przestrzeni potrzebne są trzy współrzędne położenia wybranego punktu oraz trzy niezależne parametry orientacji @LynchPark2017.]

#zmiana[Zbiór położeń, które może osiągnąć wybrany punkt narzędzia, wyznacza przestrzeń roboczą dla tego punktu. Jej kształt zależy m.in. od długości członów i~zakresów ruchu przegubów. Jeżeli narzędzie ma zachować określoną orientację, zbiór dostępnych położeń może się zmniejszyć @LynchPark2017. Przykładowo, ramię może dosięgnąć przedmiotu chwytakiem ustawionym ukośnie, choć w~tym samym miejscu zakres ruchu nadgarstka uniemożliwia ustawienie palców pionowo. Przy rozmieszczaniu przedmiotów na stanowisku trzeba więc uwzględnić również kierunek, z~którego chwytak ma się do nich zbliżać.]

=== #zmiana[Charakterystyka wybranych ramion współpracujących]

#zmiana[Roboty współpracujące projektuje się z~myślą o~wykonywaniu zadań w~przestrzeni, do której podczas pracy robota ma dostęp człowiek. Warunki takiej pracy zależą od wykonywanego zadania i~wyposażenia stanowiska. Przy ocenie ryzyka uwzględnia się również zamocowane narzędzie i~przenoszony przedmiot. W~przypadku chwytaka dwupalczastego istnieje ryzyko zakleszczenia dłoni między zamykającymi się palcami, nawet gdy ramię pozostaje nieruchome @OSHARobotics @ISO12100.]

#zmiana[W~tabeli~#ref(<tab-ramiona>, supplement: none) zestawiono trzy ramiona z~rodziny e-Series firmy Universal Robots (UR) oraz ramię z~serii CRX firmy FANUC. Oznaczenia modeli UR i~ich parametry przyjęto zgodnie ze specyfikacją producenta dla wersji 10.15 oprogramowania PolyScope~X @URESeriesSpecs. Wszystkie cztery ramiona mają po sześć osi obrotowych. Zasięg wpływa na rozmieszczenie miejsc pobrania i~odłożenia, a~maksymalny udźwig wyznacza górną granicę łącznej masy chwytaka i~przedmiotu.]

#zmiana[
#figure(
  kind: table,
  caption: [Zasięg i~maksymalny udźwig wybranych ramion współpracujących],
)[
  #table(
    columns: (auto, auto, 1fr, 1fr),
    align: (left, left, center, center),
    [*Producent*], [*Model*], [*Zasięg (mm)*], [*Maksymalny udźwig (kg)*],
    [Universal Robots], [UR3e-540], [540], [3],
    [Universal Robots], [UR7e-920], [920], [7,5],
    [Universal Robots], [UR12e-1300], [1300], [12,5],
    [FANUC], [CRX-10iA], [1249], [10],
  )
  #align(center, text(size: 9pt)[Opracowanie własne na podstawie danych producentów @URESeriesSpecs @FanucCRX10.])
] <tab-ramiona>
]

#zmiana[Mimo jednakowej liczby osi zasięg ramienia UR12e-1300 jest ponad dwukrotnie większy od zasięgu UR3e-540. W~przypadku UR7e-920 odległość 920~mm określa zasięg ramienia, a~udźwig 7,5~kg obejmuje również masę narzędzia. Po zamocowaniu chwytaka odległość między podstawą robota a~miejscem chwytu zależy także od długości i~orientacji narzędzia @URESeriesSpecs @LynchPark2017.]

=== #zmiana[Ruch ramienia UR i~położenie narzędzia]

#zmiana[W~przypadku ramienia UR7e producent podaje dopuszczalne obciążenie w~zależności od odległości środka ciężkości ładunku od środka kołnierza narzędziowego @UR7eManual. Przed podjęciem przedmiotu na kołnierz działa ciężar chwytaka wraz z~wyposażeniem. Po uniesieniu przedmiotu należy uwzględnić łączną masę chwytaka i~przedmiotu oraz położenie wspólnego środka ciężkości. Przy tej samej masie ładunku moment siły ciężkości względem środka kołnierza rośnie wraz z~odległością tego punktu od linii działania siły @LynchPark2017.]

Do opisu ruchu chwytaka wykorzystuje się układ współrzędnych związany z~narzędziem. Jego początek nosi nazwę punktu centralnego narzędzia (ang. _tool center point_, TCP). #zmiana[Ustawienie chwytaka względem podstawy robota opisują współrzędne TCP oraz orientacja układu narzędzia. Obrót chwytaka wokół osi przechodzącej przez TCP może zmienić kierunek rozsuwania się palców bez zmiany położenia tego punktu. Położenie TCP można dobrać ze względu na wykonywaną czynność, natomiast położenie środka ciężkości wynika z~rozkładu masy @LynchPark2017 @UR7eManual.]

#zmiana[Na podstawie znanych kątów obrotu przegubów oraz geometrii ramienia i~narzędzia można wyznaczyć położenie TCP i~orientację chwytaka. Jest to zadanie proste kinematyki. Przy planowaniu ruchu do przedmiotu zwykle znane jest wymagane ustawienie chwytaka, a~poszukiwane są odpowiadające mu kąty obrotu przegubów. Tak sformułowane zadanie odwrotne kinematyki może mieć jedno rozwiązanie, kilka rozwiązań lub nie mieć żadnego. Przykładowo, przy tym samym ustawieniu narzędzia łokieć robota może znajdować się w~różnych położeniach. Od wyboru rozwiązania zależy wówczas, jak blisko wyposażenia stanowiska znajdą się poszczególne człony ramienia @LynchPark2017.]

#zmiana[Ruch ramienia można zadawać w~przestrzeni przegubowej lub w~układzie współrzędnych kartezjańskich. W~języku URScript polecenie `speedj` służy do zadawania prędkości kątowych poszczególnych przegubów. Gdy obraca się tylko jeden przegub, a~TCP leży poza osią tego obrotu, punkt ten zakreśla łuk. Z~kolei polecenie `movel` pozwala zadać ruch TCP po odcinku prostej. Sterownik koordynuje wówczas obroty przegubów tak, aby uzyskać wymagany tor narzędzia @URScript526 @LynchPark2017.]

#zmiana[Różnica między tymi sposobami zadawania ruchu ma znaczenie zwłaszcza w~końcowej fazie podejścia do przedmiotu. Jeżeli palce mają wsunąć się od góry w~wąskie szczeliny po obu jego stronach, chwytak można najpierw ustawić nad przedmiotem, a~następnie opuścić pionowo przy stałej orientacji. W~tej fazie ruchu trzeba zachować odstęp między palcami a~sąsiednimi przedmiotami na całej długości toru.]

== #zmiana[Chwytanie przedmiotów]

=== #zmiana[Wybór miejsc styku i~kierunku chwytania]

#zmiana[Podczas przenoszenia przedmiotu chwytak powinien utrzymywać stałe położenie i~orientację przedmiotu względem palców. Wybór chwytu zależy więc od tego, jakie siły i~momenty będą działały na przedmiot od chwili oderwania go od podłoża do ponownego podparcia. Przedmiot, który przy pionowym podnoszeniu pozostaje nieruchomy względem palców, może się między nimi przesunąć po zmianie nachylenia chwytaka @BicchiKumar2000 @RoaSuarez2015.]

#zmiana[Przy planowaniu chwytu rozpatruje się zarówno powierzchnie dostępne dla palców, jak i~miejsce potrzebne do ich otwarcia oraz wycofania. Przykładowo, przedmiot można swobodnie podjąć z~pustego stołu, lecz przy odkładaniu go obok innych przedmiotów może zabraknąć miejsca na rozsunięcie palców. Już przy wyborze kierunku podejścia do przedmiotu należy więc uwzględnić sposób jego zwolnienia w~miejscu docelowym @Cutkosky1989 @Haustein2019.]

#zmiana[Aby uchwycony przedmiot pozostawał w~równowadze statycznej, suma działających na niego sił oraz suma ich momentów względem dowolnie wybranego punktu muszą być równe zeru. Znaczenie drugiego warunku można zilustrować na przykładzie poziomej listwy chwyconej za jeden koniec. Nawet jeśli palce zapobiegają jej zsunięciu się w~dół, listwa może się między nimi obrócić. Przesunięcie miejsca chwytu w~kierunku środka ciężkości listwy skraca ramię siły ciężkości względem miejsca chwytu i~zmniejsza moment, któremu muszą przeciwdziałać palce @LynchPark2017 @RoaSuarez2015.]

=== Sposoby utrzymywania przedmiotu

#zmiana[W~chwycie mechanicznym ruch przedmiotu względem palców może być ograniczony przez tarcie lub przez kształt stykających się powierzchni. Oba zjawiska mogą występować jednocześnie. Między dwiema pionowymi, płaskimi powierzchniami palców przedmiot utrzymuje się dzięki tarciu. Jeżeli jednak palce mają występy wsunięte pod dolną krawędź przedmiotu, część ciężaru mogą przenosić siły normalne do powierzchni tych występów @LynchPark2017 @BicchiKumar2000.]

#zmiana[Podparcie od dołu ogranicza przemieszczanie się przedmiotu w~jednym kierunku. Pełne unieruchomienie kształtowe (ang. _form closure_) zachodzi wtedy, gdy sama geometria styków wyklucza wszelkie przesunięcia i~obroty przedmiotu względem nieruchomych palców, nawet przy pominięciu tarcia. Do przeniesienia przedmiotu po ustalonym torze może wystarczyć chwyt, który przeciwdziała jedynie obciążeniom występującym w~trakcie tego ruchu @LynchPark2017 @FerrariCanny1992.]

#zmiana[Jeżeli przedmioty są ustawione ciasno obok siebie, dostępna dla chwytaka może być jedynie górna powierzchnia każdego z~nich. Od jej kształtu, szczelności i~rodzaju materiału zależy wówczas, czy można zastosować przyssawkę lub chwytak magnetyczny @BabinGosselin2021. W~tabeli~#ref(<tab-rodzaje>, supplement: none) zestawiono sposoby utrzymywania przedmiotów i~ograniczenia ich stosowania.]

#figure(
  kind: table,
  caption: [Sposoby chwytania przedmiotów i~warunki ich zastosowania],
)[
  #table(
    columns: (1.1fr, 1.65fr, 1.8fr),
    align: left,
    [*Rodzaj chwytu*], [*Sposób utrzymania przedmiotu*], [*Ograniczenia*],
    [Mechaniczny], [Palce dociskają przedmiot z~przeciwnych stron.], [Skuteczność chwytu zależy od kształtu palców, miejsca styku, tarcia i~siły docisku.],
    [Podciśnieniowy], [Przyssawka przylega do powierzchni przedmiotu. Podciśnienie w~jej wnętrzu umożliwia podniesienie przedmiotu.], [Chropowata lub porowata powierzchnia utrudnia uszczelnienie. Potrzebne jest źródło podciśnienia.],
    [Magnetyczny], [Magnes przyciąga przedmiot wykonany z~materiału ferromagnetycznego.], [Możliwość zastosowania zależy od materiału i~siły potrzebnej do oderwania przedmiotu od magnesu.],
    [Podatny lub adaptacyjny], [Elementy chwytne dopasowują się do kształtu przedmiotu.], [Przewidzenie położenia miejsc styku jest trudniejsze niż w~przypadku sztywnych palców.],
  )
  #align(center, text(size: 9pt)[Opracowanie własne na podstawie @BabinGosselin2021 @Cutkosky1989.])
] <tab-rodzaje>

#zmiana[Na rysunku~#ref(<rys-chwyty>, supplement: none) zestawiono cztery chwytaki firmy OnRobot. W~modelu 2FG7 (a) dwie płaskie końcówki palców są zwrócone ku sobie. Podczas zamykania pozostają równoległe, dzięki czemu mogą przylegać do przeciwległych ścianek detali o~różnych szerokościach @OnRobot2FG7. Przy obsłudze obrabiarki takim chwytakiem można podjąć prostokątny półfabrykat za górną część ścianek bocznych. Dolna część pozostaje wówczas dostępna dla szczęk imadła, które zaciskają się na detalu przed otwarciem palców @RobotiqTending.]

#zmiana[W~modelu VGC10 (b) wszystkie przyssawki są skierowane w~tę samą stronę. Ich liczbę i~rozmieszczenie można dostosować do wymiarów przedmiotu @OnRobotVGC10. Taki układ pozwala podnieść taflę szkła od góry, nawet gdy jej boczne krawędzie są niedostępne. Gładka powierzchnia szkła ułatwia uszczelnienie krawędzi przyssawek. Po usunięciu części powietrza spod każdej z~nich różnica między ciśnieniem atmosferycznym a~ciśnieniem wewnątrz przyssawki pozwala unieść taflę @SchmalzSuction.]

#zmiana[
#figure(
  kind: image,
  caption: [Porównanie budowy części chwytnych czterech modeli firmy OnRobot],
)[
  #let panel(plik, opis, podpis) = align(center)[
    #image("assets/images/chwyty/" + plik + ".png", width: 100%, height: 34mm, fit: "contain", alt: opis)
    #v(2pt)
    #text(size: 9pt, podpis)
  ]
  #grid(
    columns: (1fr, 1fr), gutter: 3mm,
    panel("2fg7_2", "Dwa równoległe palce chwytaka 2FG7.", [(a) 2FG7 – mechaniczny @OnRobot2FG7]),
    panel("vgc10_b_2", "Przyssawki na spodzie chwytaka VGC10.", [(b) VGC10 – podciśnieniowy @OnRobotVGC10]),
    panel("mg10_2", "Płaska powierzchnia robocza chwytaka magnetycznego MG10.", [(c) MG10 – magnetyczny @OnRobotMG10]),
    panel("sg_b_2", "Silikonowe palce chwytaka Soft Gripper widziane od dołu.", [(d) Soft Gripper – podatny @OnRobotSoft]),
  )
  #v(4pt)
  #align(center, text(size: 9pt)[Grafiki produktowe © OnRobot A/S.])
] <rys-chwyty>
]

#zmiana[Jeżeli pod przyssawką znajdzie się otwór przelotowy, dopływ powietrza utrudni utrzymanie podciśnienia. Do przenoszenia blach perforowanych ze stali ferromagnetycznej można wykorzystać chwytak magnetyczny MG10 (c). Jego płaską powierzchnię roboczą przykłada się do blachy od góry. Regulacja siły przyciągania ułatwia pobieranie pojedynczych arkuszy ze stosu @OnRobotMG10. Chwytaki magnetyczne stosuje się również do przenoszenia detali wycinanych laserowo @SchmalzMagnet.]

#zmiana[W~pokazanym wariancie chwytaka Soft Gripper (d) silikonowe palce otaczają przedmiot z~kilku stron. Podczas zamykania uginają się i~dopasowują do jego kształtu @OnRobotSoft. Ta właściwość jest przydatna przy pakowaniu owoców, które różnią się wielkością i~krzywizną powierzchni. Podobne rozwiązanie zastosowano w~chwytaku Festo HPSX przeznaczonym m.in. do przenoszenia truskawek i~brzoskwiń @FestoHPSX. Modele (a) i~(d) wykorzystują docisk mechaniczny, lecz różnią się sposobem dopasowania palców do przedmiotu.]

#zmiana[Choć przedstawione chwytaki różnią się sposobem utrzymywania przedmiotu, do ich mocowania na ramieniu UR7e można wykorzystać to samo szybkozłącze OnRobot Quick Changer. Od strony robota szybkozłącze pasuje do kołnierza narzędziowego UR7e o~oznaczeniu EN ISO 9409-1-50-4-M6 @UR7eTechSheet @OnRobotURManual. Przy doborze chwytaka trzeba uwzględnić łączną masę szybkozłącza, narzędzia i~przenoszonego przedmiotu oraz położenie ich wspólnego środka ciężkości @UR7eManual.]

#zmiana[Oprócz mocowania mechanicznego należy zapewnić zasilanie chwytaka i~komunikację ze sterownikiem robota. Dla robotów z~rodziny e-Series producent przewiduje dwa sposoby podłączenia modeli 2FG7, VGC10, MG10 i~Soft Gripper (SG). Można wykorzystać złącze narzędziowe na ramieniu lub moduł OnRobot Compute Box. Do sterowania chwytakiem z~poziomu środowiska PolyScope służy rozszerzenie OnRobot URCap. Przy jego instalacji należy sprawdzić zgodność wersji rozszerzenia z~wersją oprogramowania sterownika @OnRobotURManual.]

#zmiana[W~przypadku chwytaków dwupalczastych o~sposobie przenoszenia obciążenia decyduje również wielkość obszaru styku. W~najprostszym modelu zakłada się, że każdy palec styka się z~przedmiotem w~jednym punkcie. Siły przyłożone w~dwóch takich punktach nie mogą wytworzyć momentu względem osi przechodzącej przez oba punkty. Jeśli zaś palce są pokryte podatnym materiałem, nacisk rozkłada się na pewnej powierzchni. Siły tarcia działające w~różnych miejscach tego obszaru mogą wówczas przeciwdziałać także obrotowi przedmiotu wokół tej osi @BicchiKumar2000 @LynchPark2017.]

=== Siła docisku i~tarcie

#zmiana[W~modelu chwytu dwupalczastego można przyjąć, że powierzchnie chwytne są pionowe, a~przedmiot nie jest podparty od dołu.] Każdy z~palców działa na przedmiot siłą normalną $F_n$, prostopadłą do powierzchni styku. Wzdłuż tej powierzchni działa siła tarcia $F_t$. Zgodnie z~modelem tarcia Coulomba, dopóki przedmiot się nie ślizga, wartość tej siły spełnia zależność @BicchiKumar2000

$ F_t <= mu F_n, $

#par(first-line-indent: 0pt)[gdzie $mu$ jest współczynnikiem tarcia statycznego między stykającymi się powierzchniami.]

Przy symetrycznym chwycie nieruchomego przedmiotu i~jednakowych warunkach styku siła tarcia na każdym z~palców równoważy połowę ciężaru przedmiotu. Im mniejszy jest współczynnik tarcia, tym większa jest minimalna siła docisku potrzebna do utrzymania tego samego przedmiotu. W~modelu tym pomija się odkształcenia palców i~przedmiotu, miejscowe różnice kształtu powierzchni oraz przyspieszenia występujące w~czasie ruchu @BicchiKumar2000.

#zmiana[Warunek tarcia statycznego można przedstawić geometrycznie za pomocą stożka tarcia. Jego wierzchołek znajduje się w~punkcie styku, a~oś jest prostopadła do powierzchni styku i~skierowana w~głąb przedmiotu. Gdy wektor wypadkowej siły, z~jaką palec działa na przedmiot, leży wewnątrz stożka, siła tarcia jest mniejsza od wartości granicznej. Na powierzchni bocznej stożka tarcie statyczne osiąga tę wartość. Im większy jest współczynnik tarcia, tym szerszy jest zakres kierunków siły, którą można przenieść bez poślizgu @LynchPark2017.]

#zmiana[Podczas podnoszenia przedmiotu z~przyspieszeniem skierowanym ku górze suma pionowych składowych sił działających na niego ze strony palców musi być większa od jego ciężaru. Jeżeli palce utrzymują przedmiot wyłącznie dzięki tarciu, docisk wystarczający podczas postoju może wówczas okazać się zbyt mały. Z~kolei nadmierny docisk może odkształcić przedmiot o~cienkich ściankach. Dobór siły chwytu wymaga zatem uwzględnienia zarówno przebiegu ruchu, jak i~podatności przedmiotu @LynchPark2017 @Cortinovis2023.]

Do porównywania chwytów stosuje się m.in. miary określające zdolność do przeciwdziałania siłom i~momentom działającym na przedmiot @RoaSuarez2015. #zmiana[Pozwalają one ocenić różne rozmieszczenia miejsc styku nawet wtedy, gdy każde z~nich wystarcza do utrzymania przedmiotu w~spoczynku @FerrariCanny1992. W~praktyce możliwości wyboru tych miejsc zależą również od kształtu palców, ich rozstawu i~sposobu prowadzenia.]

== Wytwarzanie części chwytaka metodą druku 3D

#zmiana[W~metodach wytwarzania przyrostowego wyrób powstaje przez łączenie kolejnych porcji materiału na podstawie cyfrowego modelu przestrzennego @ISOASTM52900. W~przypadku druku warstwowego program przygotowujący wydruk dzieli model na przekroje odpowiadające kolejnym warstwom. Dla każdej z~nich wyznacza ścieżki, po których będzie się przemieszczać głowica drukarki @Ngo2018.]

#zmiana[W~metodzie FDM (ang. _fused deposition modeling_) materiałem wyjściowym jest najczęściej tworzywo termoplastyczne w~postaci żyłki, zwanej filamentem. Po podgrzaniu w~głowicy tworzywo jest wytłaczane przez dyszę i~układane wzdłuż wyznaczonych ścieżek. Sąsiednie pasma tworzywa łączą się ze sobą oraz z~poprzednią warstwą @Ngo2018. Ścieżki biegnące wzdłuż obrysu przekroju tworzą ścianki części. Jej wnętrze można wypełnić materiałem tylko częściowo. Zwiększenie liczby obrysów pogrubia ścianki, a~zwiększenie gęstości wypełnienia zmniejsza udział pustych przestrzeni wewnątrz wydruku @PrusaInfill.]

#zmiana[Warstwowa budowa wydruku sprawia, że jego właściwości mechaniczne zależą od kierunku obciążenia. Zjawisko to określa się jako anizotropię. Ahn i~współautorzy badali je na przykładzie elementów z~tworzywa ABS @Ahn2002. Chacón i~współautorzy porównali natomiast wyniki prób rozciągania i~zginania próbek z~polilaktydu (PLA) drukowanych w~trzech orientacjach. W~ich badaniach próbki drukowane pionowo wykazały mniejszą wytrzymałość i~sztywność niż próbki drukowane płasko lub na krawędzi @Chacon2017.]

#zmiana[Przy projektowaniu palca chwytaka istotne jest zatem ustalenie, jak będzie on obciążony względem płaszczyzn kolejnych warstw. Siła działająca na powierzchnię chwytną obciąża palec na zginanie, jeżeli linia jej działania jest odsunięta od miejsca podparcia. Zmiana orientacji modelu na stole drukarki zmienia wówczas kierunek naprężeń rozciągających względem warstw. Przy doborze parametrów druku trzeba uwzględnić także grubość ścianek wokół otworów, przez które obciążenie jest przekazywane na prowadnice i~elementy napędu.]

== Napęd palców chwytaka

#zmiana[W~chwytaku mechanicznym napęd wprawia palce w~ruch, a~po zetknięciu z~przedmiotem wytwarza siłę docisku. W~zależności od rodzaju napędu ruch ten może wynikać z~różnicy ciśnień po obu stronach tłoka lub z~obrotu wału silnika elektrycznego. W~chwytakach pneumatycznych na tłok działa sprężone powietrze, a~w~hydraulicznych ciecz pod ciśnieniem. W~napędach elektrycznych między silnikiem a~palcami często stosuje się przekładnię redukcyjną, która zmniejsza prędkość obrotową i~zwiększa dostępny moment obrotowy @Cortinovis2023.]

#zmiana[Sposób przeniesienia ruchu na palce zależy od tego, jak są one prowadzone. Palce zamocowane obrotowo poruszają się po łukach, a~kąt między ich powierzchniami chwytnymi zmienia się w~trakcie zamykania. Jeżeli palce przesuwają się po prostoliniowych prowadnicach, można zachować równoległość powierzchni chwytnych w~całym zakresie rozstawu @BabinGosselin2021. Pozwala to dociskać przeciwległe, równoległe ścianki przedmiotów o~różnej szerokości.]

#zmiana[Do ustawiania palców w~wybranym położeniu można wykorzystać serwomechanizm modelarski z~regulacją kąta obrotu wału.] W~jego obudowie znajdują się silnik elektryczny, przekładnia, czujnik położenia wału i~układ sterujący. #zmiana[Informację o~zadanym kącie niesie czas trwania impulsu w~okresowo powtarzanym sygnale. Układ sterujący porównuje kąt zadany z~kątem zmierzonym i~steruje silnikiem tak, aby zmniejszyć różnicę między nimi. Poszczególne modele serwomechanizmów mogą różnić się zakresem obrotu i~odpowiadającym mu zakresem czasu trwania impulsów @PololuServo.]

W~przypadku palców przesuwających się wzdłuż prowadnic ruch obrotowy wału trzeba zamienić na ruch postępowy. Można w~tym celu osadzić na wale ramię, zwane orczykiem, i~połączyć je z~palcami za pomocą łączników. Podczas obrotu orczyka koniec jego ramienia zakreśla łuk, a~palec porusza się po linii prostej. Od długości ramienia i~położenia łącznika zależy, o~ile przesunie się palec przy danej zmianie kąta.

#zmiana[
Geometria mechanizmu wpływa również na siłę, z~jaką palce dociskają przedmiot. Każdy z~łączników działa na orczyk siłą przyłożoną w~miejscu ich połączenia. W~płaskim modelu mechanizmu wartość momentu tej siły względem osi wału określa zależność @BakerHaynes2025

$ M = r F sin(phi), $ <eq-moment-orczyka>

#par(first-line-indent: 0pt)[gdzie $r$ oznacza odległość osi wału od osi przegubu łączącego orczyk z~łącznikiem, $F$ jest wartością siły, z~jaką łącznik działa na orczyk, a~$phi$ jest kątem między wektorem poprowadzonym od osi wału do tego przegubu a~wektorem siły. Dla $r$ wyrażonego w~metrach i~$F$ w~niutonach moment $M$ otrzymuje się w~niutonometrach.]

W~warunkach równowagi statycznej, przy pominięciu ciężaru łącznika i~tarcia w~jego przegubach, siły działające na oba końce łącznika mają wspólną linię działania. Przechodzi ona przez środki obu przegubów również wtedy, gdy sam łącznik ma kształt krzywoliniowy @BakerHaynes2025. Podczas obrotu orczyka zmienia się położenie tej prostej względem jego ramienia. Gdy siła działa prostopadle do ramienia, $phi = 90°$ i~$M = r F$. Gdy linia działania siły przechodzi przez oś wału, moment tej siły jest równy zeru.

W~przypadku orczyka dwuramiennego trzeba uwzględnić momenty sił wywieranych przez oba łączniki. Jeżeli oba palce są obciążone symetrycznie, a~w~mechanizmie pomija się tarcie, to w~stanie równowagi wartość momentu $M$ przypadającego na jedno ramię jest równa połowie wartości momentu napędowego. O~sile przesuwającej palec decyduje rzut siły przekazywanej przez łącznik na kierunek prowadnicy. Zmiana położenia łączników wpływa więc na docisk palców nawet przy stałym momencie napędowym.
]

Dla przykładu w~karcie katalogowej serwomechanizmu MG996R podano moment zatrzymania równy 9,4~kgf·cm przy napięciu 4,8~V i~11~kgf·cm przy 6~V. Dopuszczalny zakres napięcia zasilania wynosi od 4,8 do 7,2~V @TowerProMG996R. Wartości momentu zatrzymania nie określają dopuszczalnego obciążenia wału podczas pracy ciągłej. Do wyznaczenia siły chwytu w~czasie pracy trzeba znać obciążenie napędu i~położenie elementów mechanizmu.

== Sterowanie i~zasilanie napędu

#zmiana[W~układzie sterowania z~ujemnym sprzężeniem zwrotnym wynik pomiaru wielkości regulowanej porównuje się z~jej wartością zadaną. Różnica między wartością zadaną a~zmierzoną, czyli uchyb regulacji, stanowi podstawę do wyznaczenia sygnału sterującego. W~chwytaku wielkością regulowaną może być położenie palców lub siła, z~jaką działają one na przedmiot. W~pierwszym przypadku potrzebna jest informacja o~przemieszczeniu palców, w~drugim o~sile docisku, którą można mierzyć bezpośrednio lub oszacować na podstawie innych pomiarów @Cortinovis2023.]

#zmiana[W~serwomechanizmie modelarskim sprzężenie zwrotne obejmuje położenie wału wyjściowego @PololuServo. Mikrokontroler sterujący takim napędem może przeliczyć wymagany rozstaw palców na zadany kąt obrotu wału i~wygenerować odpowiednie impulsy. Jeżeli przedmiot zatrzyma ruch palców przed osiągnięciem zadanego rozstawu, sam sygnał wysyłany przez mikrokontroler nie pozwoli ustalić rzeczywistego rozstawu ani siły docisku.]

Przykładem mikrokontrolera stosowanego na płytkach Arduino jest ośmiobitowy układ ATmega328P z~rodziny AVR. Do odmierzania czasu i~wymiany danych wyposażono go w~układy czasowe i~interfejsy komunikacyjne @MicrochipATmega328P. Od sposobu ich wykorzystania przez biblioteki zależy, które wyprowadzenia można przeznaczyć do podłączenia innych urządzeń.

#zmiana[Sygnał określający położenie wału i~energia potrzebna do napędzania silnika są doprowadzane oddzielnymi przewodami. W~typowym połączeniu trójprzewodowym wspólna masa stanowi punkt odniesienia dla napięcia sygnału sterującego @PololuServo. Przy doborze źródła zasilania uwzględnia się prąd pobierany podczas swobodnego ruchu palców oraz po ich zetknięciu z~przedmiotem. Jeżeli silnik próbuje obrócić zablokowany wał, pobór prądu może znacznie wzrosnąć. Dla serwomechanizmu MG996R producent podaje prąd zatrzymania równy 2,5~A przy napięciu 6~V @TowerProMG996R.] Do oceny obciążenia źródła zasilania o~napięciu 5~V potrzebna jest wartość prądu przy tym napięciu.

#zmiana[Jeżeli napięcie źródła jest wyższe od napięcia pracy odbiorników, można zastosować przetwornicę obniżającą napięcie (ang. _buck converter_). Przy zamkniętym kluczu elektronicznym prąd cewki narasta, a~część energii dostarczanej przez źródło gromadzi się w~polu magnetycznym cewki. Po otwarciu klucza cewka nadal zasila odbiornik, a~jej prąd maleje. Kondensator wyjściowy ogranicza tętnienia napięcia. Układ regulacji zmienia udział czasu przewodzenia klucza w~okresie przełączania, aby utrzymać zadane napięcie wyjściowe @Castaldo2019.]

#zmiana[Przykładem układu stosowanego w~takich przetwornicach jest LM2596.] Producent podaje zakres napięcia wejściowego od 4,5 do 40~V i~prąd wyjściowy do 3~A @TILM2596. #zmiana[Dopuszczalne obciążenie gotowej przetwornicy zależy również od doboru elementów zewnętrznych i~warunków odprowadzania ciepła. Przy wspólnym zasilaniu serwomechanizmu i~mikrokontrolera chwilowy wzrost prądu silnika może zwiększyć spadek napięcia na wspólnych odcinkach przewodów i~zakłócić pracę mikrokontrolera.]

== Przesyłanie poleceń do mikrokontrolera

#zmiana[W~transmisji szeregowej kolejne bity danych przesyła się jeden po drugim. W~trybie synchronicznym nadajnik i~odbiornik mogą korzystać ze wspólnego sygnału zegarowego przesyłanego osobnym przewodem. W~transmisji asynchronicznej każde urządzenie odmierza czas lokalnie, dlatego po obu stronach łącza trzeba ustalić tę samą nominalną szybkość transmisji @MicrochipATmega328P.]

#zmiana[W~asynchronicznym interfejsie szeregowym UART (ang. _Universal Asynchronous Receiver/Transmitter_) odbiornik rozpoznaje początek ramki po bicie startu. Po nim następują bity danych, opcjonalny bit parzystości oraz jeden lub dwa bity stopu. Przykładowo, ramka zawierająca bit startu, osiem bitów danych i~jeden bit stopu zajmuje łącznie dziesięć bitów @MicrochipATmega328P. Polecenie tekstowe złożone z~kilku znaków zajmuje więc wiele ramek. Aby rozpoznać koniec całego polecenia, odbiornik może oczekiwać na ustalony znak, np. znak nowej linii.]

#zmiana[Aby ograniczyć liczbę przewodów prowadzonych wzdłuż ruchomego ramienia robota, do przesyłania poleceń z~komputera można wykorzystać łącze radiowe. Profil portu szeregowego SPP (ang. _Serial Port Profile_) w~standardzie Bluetooth wykorzystuje protokół RFCOMM do emulacji połączenia szeregowego między urządzeniami @BluetoothSPP. Po stronie chwytaka moduł Bluetooth przekazuje odebrane dane do mikrokontrolera przez UART. Odpowiedź mikrokontrolera dociera do komputera tą samą drogą w~przeciwnym kierunku.]

#zmiana[Wyjście nadawcze TX modułu łączy się z~wejściem odbiorczym RX mikrokontrolera, a~wyjście TX mikrokontrolera z~wejściem RX modułu. Oba urządzenia muszą pracować ze zgodnymi poziomami napięć, szybkością transmisji i~formatem ramki. Szybkość transmisji wyrażona w~bodach dla interfejsu UART dotyczy przewodowego połączenia modułu z~mikrokontrolerem. Do obsługi tego połączenia można wykorzystać sprzętowy interfejs szeregowy mikrokontrolera lub programowo realizować nadawanie i~odbiór na innych wyprowadzeniach, np. za pomocą biblioteki `SoftwareSerial` @MicrochipATmega328P @ArduinoSoftwareSerial.]

#zmiana[Po odebraniu pełnego polecenia mikrokontroler może sprawdzić jego nazwę i~wartość argumentu, a~następnie odesłać potwierdzenie. Zakres informacji zawartych w~odpowiedzi zależy od wyposażenia chwytaka. Jeżeli mikrokontroler zna jedynie zadaną wartość kąta serwomechanizmu, może potwierdzić przyjęcie nastawy. Do ustalenia, czy palce rzeczywiście zetknęły się z~przedmiotem i~z~jaką siłą go dociskają, potrzebna jest dodatkowa informacja pomiarowa @Cortinovis2023.]
