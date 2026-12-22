#set document(title: "Chwytak UR7e — rysunki wymiarowe")
#set page(paper:"a4",margin:(left:1.75in,right:1.75in,top:1in,bottom:1.25in), footer: align(center,text(font:"Arial",size:8pt,fill:luma(80))[Próba wydruku A4 · skala wydruku 100% · szerokość kolumny 121,1 mm]))
#set text(font: "EB Garamond", size: 10pt, lang:"pl")
#show figure.where(kind:image): set figure.caption(position:top)
#show figure.caption.where(kind:image): cap => context [
  #strong[#cap.supplement~#cap.counter.display(cap.numbering):] #cap.body
]
#import "/contents/wymiary.typ" as widoki
#let rzut-wymiarowy(rysunek) = [
  #rysunek
  #align(center, text(size: 9pt)[Widok poglądowy na podstawie modelu CAD. Wymiary w~mm.])
]

#counter(figure.where(kind:image)).update(3)
#figure(
  kind: image,
  caption: [Otwory do mocowania chwytaka w widoku bazy od dołu],
)[
  #rzut-wymiarowy(widoki.baza-od-dolu)
] <baza-od-dolu>

#v(10mm)
#figure(
  kind: image,
  caption: [Wnętrze bazy chwytaka w widoku z góry],
)[
  #rzut-wymiarowy(widoki.baza-gora)
] <baza-od-gory>

#pagebreak()
#figure(
  kind: image,
  caption: [Wymiary bazy chwytaka w widoku z przodu],
)[
  #rzut-wymiarowy(widoki.widok-czolowy())
] <baza-przod>

#v(10mm)
#figure(
  kind: image,
  caption: [Wymiary bazy chwytaka w widoku z tyłu],
)[
  #rzut-wymiarowy(widoki.widok-czolowy(tyl: true))
] <baza-tyl>

#pagebreak()
#figure(
  kind: image,
  caption: [Baza chwytaka w widoku z lewej strony],
)[
  #rzut-wymiarowy(widoki.widok-boczny())
] <baza-lewa>

#v(10mm)
#figure(
  kind: image,
  caption: [Baza chwytaka w widoku z prawej strony],
)[
  #rzut-wymiarowy(widoki.widok-boczny(prawy: true))
] <baza-prawa>

#pagebreak()
#counter(figure.where(kind:image)).update(10)
#figure(
  kind: image,
  caption: [Profil palców chwytaka],
)[
  #rzut-wymiarowy(widoki.profil-palcow)
] <profil-palcow>

#v(10mm)
#figure(
  kind: image,
  caption: [Wymiary palców i powiększenie części z wycięciem i otworami],
)[
  #rzut-wymiarowy(widoki.wymiary-palcow)
] <wymiary-palcow>


