#set page(width: 126mm, height: auto, margin: 3mm)
#set text(font: "EB Garamond", size: 10pt, lang:"pl")
#let zmiana(body) = text(fill: rgb("#0050c8"),body)
#show figure.where(kind: image): set figure.caption(position: top)
#zmiana[
#figure(
  kind: image,
  caption: [Przykłady chwytania przedmiotów o~różnych kształtach i~właściwościach],
)[
  #let panel(plik, opis, podpis) = align(center)[
    #image("/contents/assets/images/chwyty/" + plik + ".svg", width: 88%, alt: opis)
    #v(2pt)
    #text(size: 9pt, podpis)
  ]
  #grid(
    columns: (1fr, 1fr), gutter: 3mm,
    panel("mechaniczny", "Równoległe palce dociskają boczne ścianki półfabrykatu.", [(a) Chwytak mechaniczny]),
    panel("podcisnieniowy", "Dwie przyssawki przylegają do górnej powierzchni tafli szkła.", [(b) Chwytak podciśnieniowy]),
    panel("magnetyczny", "Bieguny magnesu przylegają do blachy stalowej pomiędzy otworami.", [(c) Chwytak magnetyczny]),
    panel("podatny", "Podatne palce obejmują owoc i dopasowują się do jego kształtu.", [(d) Chwytak z~podatnymi palcami]),
  )
  #v(4pt)
  #align(center, text(size: 9pt)[Schematy na podstawie @RobotiqTending @SchmalzSuction @SchmalzMagnet @FestoHPSX.])
] <rys-chwyty>
]
#pagebreak() #hide[#bibliography("/references.bib",style:"ieee")]

