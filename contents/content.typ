= Implementacja i wyniki

W tym rozdziale przedstawiono model CAD, widoki konstrukcji oraz implementację oprogramowania stanowiska. Kompletny model chwytaka z komponentami zapisano w pliku `contents/assets/Chwytak.f3d`.

== Model mechaniczny chwytaka

Model CAD przedstawia chwytak dwupalcowy, jego bazę oraz palce. Wysokość chwytaka bez palców wynosi 80 mm, szerokość po jednej stronie 85 mm, a po szerszej stronie 127 mm. Wysokość całego zespołu wraz z palcami wynosi 147,8 mm. Poniższe ilustracje dokumentują geometrię modelu i rozmieszczenie elementów; zdjęcia nie zawierają oznaczeń wymiarowych.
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