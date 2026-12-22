== Budowa chwytaka

#import "wymiary.typ" as widoki
#import "zmiany.typ": zmiana
#let rzut-wymiarowy(rysunek) = [
  #rysunek
  #align(center, text(size: 9pt)[Widok poglądowy na podstawie modelu CAD. Wymiary w~mm.])
]

W~wykonanym chwytaku do robota UR7e oba palce przesuwają się po dwóch równoległych wałkach. Na rysunku~#ref(<chwytak-przod>, supplement: none) przedstawiono chwytak w~dwóch skrajnych położeniach palców. Po wysłaniu polecenia `ZERO` palce rozsuwają się na największą możliwą odległość. Przy zamykaniu zbliżają się do środka chwytaka. Nawet po całkowitym zamknięciu między palcami pozostaje prześwit.

#figure(
  kind: image,
  caption: [Chwytak od przodu. Po lewej palce otwarte (`ZERO`), po prawej zamknięte],
)[
  #grid(
    columns: (1fr, 1fr), gutter: 3mm,
    image("assets/images/final/frontZero.jpg", width: 100%, alt: "Otwarty chwytak widziany od strony akumulatorów."),
    image("assets/images/final/frontZamkniety.jpg", width: 100%, alt: "Zamknięty chwytak widziany od strony akumulatorów."),
  )
  #align(center, text(size: 9pt)[Fotografie z dokumentacji projektu.])
] <chwytak-przod>

#include "functional-requirements.typ"

Do napędu obu palców wykorzystano jeden serwomechanizm. Na jego wale umieszczono orczyk, który za pośrednictwem dwóch łączników krzywoliniowych wprawia palce w~ruch. Rozmieszczenie części chwytaka przedstawiono na rysunku~#ref(<czesci-chwytaka>, supplement: none).

#figure(
  kind: image,
  caption: [Części chwytaka przed złożeniem],
)[
  #image("assets/images/model/all3.png", width: 100%)
  #align(center, text(size: 9pt)[Opracowanie własne.])
] <czesci-chwytaka>

Przy doborze części uwzględniono koszt wykonania chwytaka, dostępność części zamiennych oraz łatwość druku i~montażu. Bazę, palce i~łączniki wydrukowano oddzielnie z~PLA. Dzięki temu w~razie uszkodzenia jednego z~tych elementów można go wymienić bez ponownego drukowania całego chwytaka.

=== Baza i~mocowanie do robota

Do zamocowania chwytaka na robocie wykorzystano cztery otwory w~środkowej części bazy. Przez otwory te przełożono śruby, którymi przykręcono bazę do kołnierza narzędziowego UR7e. Producent robota podaje oznaczenie kołnierza EN ISO 9409-1-50-4-M6 @UR7eTechSheet. Rozmieszczenie otworów od strony kołnierza przedstawiono na rysunku~#ref(<baza-od-dolu>, supplement: none).

#figure(
  kind: image,
  caption: [Otwory do mocowania chwytaka w widoku bazy od dołu],
)[
  #rzut-wymiarowy(widoki.baza-od-dolu)
] <baza-od-dolu>

Po przeciwnej stronie bazy znajdują się ścianki okalające wnętrze chwytaka. Na rysunku~#ref(<baza-od-gory>, supplement: none) widać ich kształt i~położenie otworów montażowych względem ścianek.

#figure(
  kind: image,
  caption: [Wnętrze bazy chwytaka w widoku z góry],
)[
  #rzut-wymiarowy(widoki.baza-gora)
] <baza-od-gory>

Szerokość bazy w~modelu przestrzennym wynosi 106~mm, wysokość 73~mm, a~głębokość 85~mm. Na rysunkach~#ref(<baza-przod>, supplement: none) i~#ref(<baza-tyl>, supplement: none) przedstawiono wymiary bazy w~widoku z~przodu i~z tyłu.

#figure(
  kind: image,
  caption: [Wymiary bazy chwytaka w widoku z przodu],
)[
  #rzut-wymiarowy(widoki.widok-czolowy())
] <baza-przod>

#figure(
  kind: image,
  caption: [Wymiary bazy chwytaka w widoku z tyłu],
)[
  #rzut-wymiarowy(widoki.widok-czolowy(tyl: true))
] <baza-tyl>

Wystające po obu stronach bazy części różnią się szerokością i~kształtem. Różnice te są widoczne na rysunkach~#ref(<baza-lewa>, supplement: none) i~#ref(<baza-prawa>, supplement: none).

#figure(
  kind: image,
  caption: [Baza chwytaka w widoku z lewej strony],
)[
  #rzut-wymiarowy(widoki.widok-boczny())
] <baza-lewa>

#figure(
  kind: image,
  caption: [Baza chwytaka w widoku z prawej strony],
)[
  #rzut-wymiarowy(widoki.widok-boczny(prawy: true))
] <baza-prawa>

Po zamontowaniu pozostałych podzespołów wymiary zewnętrzne chwytaka bez palców wynoszą 127 × 85 × 80~mm. Po przykręceniu palców wysokość chwytaka zwiększa się do 147,8~mm. Na fotografiach bocznych (rysunek~#ref(<chwytak-boki>, supplement: none)) widoczny jest również przymocowany do bazy koszyk na dwa ogniwa 18650.

#figure(
  kind: image,
  caption: [Otwarty chwytak widziany z lewej i z prawej strony],
)[
  #grid(
    columns: (1fr, 1fr), gutter: 3mm,
    image("assets/images/final/lewoZero.jpg", width: 100%, alt: "Lewy bok chwytaka z koszykiem ogniw po prawej stronie zdjęcia."),
    image("assets/images/final/prawoZero.jpg", width: 100%, alt: "Prawy bok chwytaka z koszykiem ogniw po lewej stronie zdjęcia."),
  )
  #align(center, text(size: 9pt)[Fotografie z dokumentacji projektu.])
] <chwytak-boki>

#include "non-functional-requirements.typ"

=== Palce i~prowadzenie liniowe

Każdy palec chwytaka wydrukowano z~PLA jako jeden element. Dzięki ukośnemu wyprofilowaniu palca jego powierzchnia chwytna jest przesunięta na zewnątrz względem miejsca mocowania łącznika (rysunek~#ref(<profil-palcow>, supplement: none)).

#figure(
  kind: image,
  caption: [Profil palców chwytaka],
)[
  #rzut-wymiarowy(widoki.profil-palcow)
] <profil-palcow>

W~rzucie przedstawionym na rysunku~#ref(<wymiary-palcow>, supplement: none) długość palca wynosi 123~mm, a~jego szerokość 17~mm. Od strony napędu w~każdym z~palców wykonano podłużne wycięcie i~otwory.

#figure(
  kind: image,
  caption: [Wymiary palców i powiększenie części z wycięciem i otworami],
)[
  #rzut-wymiarowy(widoki.wymiary-palcow)
] <wymiary-palcow>

Do prowadzenia palców wykorzystano dwa wałki ze stali nierdzewnej o~średnicy 2,5~mm i~długości 82~mm każdy. Palce przesuwają się bezpośrednio po wałkach, bez użycia tulei i~łożysk. Na rysunku~#ref(<palce-model>, supplement: none) widać wycięcia od strony napędu oraz powierzchnie chwytne.

#figure(
  kind: image,
  caption: [Palce chwytaka od strony napędu i od strony powierzchni chwytnych],
)[
  #grid(
    columns: (1fr, 1fr), gutter: 3mm,
    image("assets/images/model/fingers1.png", width: 100%),
    image("assets/images/model/fingers2.png", width: 100%),
  )
  #align(center, text(size: 9pt)[Opracowanie własne.])
] <palce-model>

Przy chwytaniu kostki powierzchnie chwytne przylegają do jej przeciwległych ścianek, natomiast przy chwytaniu puszki stykają się z~jej cylindryczną ścianką boczną. Aby ograniczyć przesuwanie się puszki, w~miejscach styku z~nią palce oklejono pianką antypoślizgową EVA o~grubości 1~mm.

=== Napęd i~mechanizm przeniesienia ruchu

Do przesuwania palców po wałkach zastosowano serwomechanizm TowerPro MG996R. Na wale serwomechanizmu osadzono orczyk. Do jego przeciwległych ramion przykręcono po jednym łączniku krzywoliniowym. Drugi koniec każdego łącznika połączono śrubą z~jednym z~palców. Na rysunku~#ref(<naped-chwytaka>, supplement: none) przedstawiono mechanizm w~widoku z~przodu. Model serwomechanizmu wykorzystany przy projektowaniu chwytaka pochodzi z~Autodesk Community Gallery @AutodeskMG996R.

#figure(
  kind: image,
  caption: [Orczyk serwomechanizmu MG996R i łączniki krzywoliniowe],
)[
  #image("assets/images/model/frontMechanizm.png", width: 100%)
  #align(center, text(size: 9pt)[Opracowanie własne z wykorzystaniem modelu serwomechanizmu @AutodeskMG996R.])
] <naped-chwytaka>

Podczas obrotu orczyka końce łączników przykręcone do jego ramion zataczają łuki wokół osi wału. Przeciwległe końce przesuwają się razem z~palcami wzdłuż wałków. Ponieważ łączniki zamocowano po przeciwnych stronach osi obrotu, palce zbliżają się symetrycznie do środka chwytaka lub oddalają się od niego.

Do ustawienia obu palców wystarczy zatem jedna nastawa kąta. Przy obrocie orczyka zmienia się jednak położenie łączników względem wałków prowadzących. Z~tego względu jednakowym zmianom kąta mogą odpowiadać różne przesunięcia palców. Aby ustalić, jaki kąt należy zadać dla wybranego rozstawu, zmierzono odległość między palcami w~pięciu położeniach orczyka. #zmiana[Dla każdej nastawy wykonano pięć pomiarów. W~tabeli~#ref(<tab-punkty-kalibracji>, supplement: none) zestawiono średnie rozstawy palców z~odpowiadającymi im nastawami kąta.]

#figure(
  kind: table,
  caption: [Średni rozstaw palców dla pięciu nastaw kąta serwomechanizmu],
)[
  #table(
    columns: (1fr, auto, auto, auto, auto, auto),
    align: (left, center, center, center, center, center),
    [*Nastawa kąta (°)*], [45], [66], [86], [101], [120],
    [*Średni rozstaw (mm)*], [52,00], [57,42], [62,92], [67,04], [71,94],
  )
  #align(center, text(size: 9pt)[Opracowanie własne na podstawie pomiarów kalibracyjnych.])
] <tab-punkty-kalibracji>

=== Wykonanie elementów metodą druku 3D

Model przestrzenny chwytaka wykonano w~programie Autodesk Fusion 360. Na rysunku~#ref(<czesci-druk>, supplement: none) przedstawiono model przed połączeniem bazy, palców i~elementów mechanizmu.

#figure(
  kind: image,
  caption: [Model chwytaka przed złożeniem w widoku przestrzennym i w rzucie z góry],
)[
  #grid(
    columns: (1fr, 1fr), gutter: 3mm,
    image("assets/images/model/all1.png", width: 100%),
    image("assets/images/model/all2.png", width: 100%),
  )
  #align(center, text(size: 9pt)[Opracowanie własne.])
] <czesci-druk>

Do druku zastosowano dyszę o~średnicy 0,6~mm. Wysokość warstwy wynosiła 0,2~mm, a~grubość ścian bocznych 1,2~mm. Części ustawiano ukośnie względem krawędzi stołu roboczego. Zastosowano wypełnienie gyroidalne o~gęstości 60% w~przypadku bazy, 80% w~przypadku palców i~100% w~elementach mechanizmu. Pozostałe parametry pozostawiono bez zmian w~stosunku do ustawień domyślnych profilu druku.

Model przestrzenny i~ustawienia druku umożliwiają ponowne wykonanie poszczególnych części. Do odtworzenia całego urządzenia służą również opis montażu, schemat połączeń i~oprogramowanie stanowiska. Przy ocenie części po obciążeniu bierze się pod uwagę występowanie uszkodzeń lub trwałych odkształceń.

