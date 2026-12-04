= Wymagania funkcjonalne

Poniższe wymagania opisują funkcje chwytaka i stanowiska oraz wskazują, które z nich można sprawdzić w kodzie, a które wymagają pomiarów i prób fizycznych.

== Lista wymagań

- Operator powinien móc sterować ruchem robota z klawiatury i wydawać chwytakowi komendy otwarcia, chwytu oraz zwolnienia.
- Program powinien umożliwiać zapis pozycji bazowej pobrania i odłożenia.
- Tryb automatyczny powinien wykonać sekwencję dla skonfigurowanej liczby kostek, wykorzystując zadane przesunięcia pozycji.
- Program przyjmuje zadaną szerokość chwytu 52--72 mm. Firmware stosuje empiryczną korektę −3 mm, ograniczoną zakresem nastawy mechanicznej 52--72 mm; przy dolnej granicy zmierzony rozstaw wynosił 55 mm, więc dokładność po korekcie wymaga potwierdzenia pomiarami.
- Chwytak nie powinien być opisywany jako przeznaczony wyłącznie do kostek 58 mm. Kostki te są przykładowymi detalami demonstracyjnymi; inne obiekty wymagają osobnej oceny kształtu, masy i stabilności chwytu.
- Komunikacja komputera z firmware powinna odbywać się przez łącze szeregowe Bluetooth.
- Informacje o połączeniu, wykrywaniu detalu, sile chwytu i stanie awaryjnym powinny być traktowane jako niedostępne, dopóki nie zostanie dodany i zweryfikowany odpowiedni czujnik lub mechanizm raportowania.

== Kryteria akceptacji

Zakres wejściowy programu wynosi 52--72 mm; nie oznacza to, że każdy rozstaw w tym zakresie jest osiągany fizycznie z taką samą dokładnością. Kryteria dotyczące dokładności po korekcie, powtarzalności, skuteczności chwytu i trwałości należy określić dla serii prób, a następnie zestawić z wynikami zapisanymi w protokołach.