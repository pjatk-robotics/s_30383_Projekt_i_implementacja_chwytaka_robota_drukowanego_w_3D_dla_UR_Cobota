= Implementacja i wyniki

W tym rozdziale przedstawiono widoki modelu CAD oraz implementację oprogramowania stanowiska. Repozytorium nie zawiera natywnego pliku CAD ani zapisu parametrów i przebiegu druku, dlatego nie opisano procesu wykonania prototypu.

== Model mechaniczny chwytaka

Model CAD przedstawia chwytak dwupalcowy, jego bazę oraz palce. Poniższe ilustracje dokumentują geometrię modelu w widokach zespołu i poszczególnych części. Nie zastępują rysunków wykonawczych, obliczeń wytrzymałościowych ani pomiarów wykonanego prototypu.
#figure(
  caption: [Widok ogólny modelu chwytaka -- ujęcie 1 (całość zespołu).]
)[
  #image("assets/images/model/all1.png", width: 85%)
]
#figure(
  caption: [Widok ogólny modelu chwytaka -- ujęcie 2 (całość zespołu).]
)[
  #image("assets/images/model/all2.png", width: 85%)
]
#figure(
  caption: [Widok ogólny modelu chwytaka -- ujęcie 3 (całość zespołu).]
)[
  #image("assets/images/model/all3.png", width: 85%)
]
#figure(
  caption: [Baza chwytaka (main) -- widok z przodu.]
)[
  #image("assets/images/model/mainFront.png", width: 70%)
]
#figure(
  caption: [Baza chwytaka (main) -- widok z prawej strony.]
)[
  #image("assets/images/model/mainRight.png", width: 70%)
]
#figure(
  caption: [Baza chwytaka (main) -- widok z tyłu.]
)[
  #image("assets/images/model/mainBack.png", width: 70%)
]
#figure(
  caption: [Baza chwytaka (main) -- widok z lewej strony.]
)[
  #image("assets/images/model/mainLeft.png", width: 70%)
]
#figure(
  caption: [Baza chwytaka (main) -- widok z góry.]
)[
  #image("assets/images/model/mainUp.png", width: 70%)
]
#figure(
  caption: [Baza chwytaka (main) -- widok od dołu.]
)[
  #image("assets/images/model/mainBot.png", width: 70%)
]
#figure(
  caption: [Palce chwytaka -- widok 1.]
)[
  #image("assets/images/model/fingers1.png", width: 80%)
]
#figure(
  caption: [Palce chwytaka -- widok 2.]
)[
  #image("assets/images/model/fingers2.png", width: 80%)
]
#figure(
  caption: [Palce chwytaka -- widok 3.]
)[
  #image("assets/images/model/fingers3.png", width: 80%)
]
#figure(
  caption: [Palce chwytaka -- widok 4.]
)[
  #image("assets/images/model/fingers4.png", width: 80%)
]
Kostki sześcienne o nominalnym boku 58 mm są elementami demonstracyjnymi używanymi do pokazania wybranych ruchów robota i przykładowej sekwencji układania. Wymiar ten służy do obliczania przesunięć w tej sekwencji. Program przyjmuje nastawy szerokości 52--72 mm, a kostki nie stanowią jedynego przewidzianego przedmiotu chwytania. Program nie mierzy detalu ani położenia stosu, dlatego utrzymanie innych obiektów i dokładność układania należy ocenić w próbach opisanych w dalszej części pracy.