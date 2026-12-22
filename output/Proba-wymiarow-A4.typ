#import "Baza-od-dolu.typ": baza-od-dolu
#set page(paper: "a4", margin: (left: 1.75in, right: 1.75in, top: 1in, bottom: 1.25in))
#set text(font: "EB Garamond", size: 10pt, lang: "pl")
#set par(justify: true)
#let rysunek = [
  #align(center)[*Rysunek 3:* Otwory do mocowania chwytaka w~widoku bazy od dołu]
  #v(1mm)
  #baza-od-dolu
  #align(center, text(size: 9pt)[Widok poglądowy na podstawie modelu CAD. Wymiary w~mm.])
]
#if sys.inputs.at("widok", default: "a4") == "rysunek" {
  set page(width: 127.1mm,height: auto,margin: 3mm)
  rysunek
} else {
  set page(footer: align(center, text(font: "Arial", size: 8pt, fill: luma(75))[Próba wydruku A4 · skala wydruku 100% · szerokość kolumny 121,1 mm]))
  [*3.1.1 Baza i~mocowanie do robota*]
  par(first-line-indent: 12pt)[Do zamocowania chwytaka na robocie wykorzystano cztery otwory w~środkowej części bazy. Przez otwory te przełożono śruby, którymi przykręcono bazę do kołnierza narzędziowego UR7e. Rozmieszczenie otworów od strony kołnierza przedstawiono na rysunku~3.]
  v(2mm)
  rysunek
  v(2mm)
  par(first-line-indent: 12pt)[Po przeciwnej stronie bazy znajdują się ścianki okalające wnętrze chwytaka.]
}
