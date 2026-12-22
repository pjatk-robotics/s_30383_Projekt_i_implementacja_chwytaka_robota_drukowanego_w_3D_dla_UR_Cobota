#set page(width:126mm, height:auto, margin:3mm)
#set text(font:"EB Garamond", size:10pt, lang:"pl")
#set math.equation(numbering: "(1)")
#let pokaz-zmiany = true
#let zmiana(body) = if pokaz-zmiany { text(fill: rgb("#0050c8"), body) } else { body }
#zmiana[
Geometria mechanizmu wpływa również na siłę, z~jaką palce dociskają przedmiot. Każdy z~łączników działa na orczyk siłą przyłożoną w~miejscu ich połączenia. W~płaskim modelu mechanizmu wartość momentu tej siły względem osi wału określa zależność @BakerHaynes2025

$ M = r F sin(phi), $ <eq-moment-orczyka>

#par(first-line-indent: 0pt)[gdzie $r$ oznacza odległość osi wału od osi przegubu łączącego orczyk z~łącznikiem, $F$ jest wartością siły, z~jaką łącznik działa na orczyk, a~$phi$ jest kątem między wektorem poprowadzonym od osi wału do tego przegubu a~wektorem siły. Dla $r$ wyrażonego w~metrach i~$F$ w~niutonach moment $M$ otrzymuje się w~niutonometrach.]

W~warunkach równowagi statycznej, przy pominięciu ciężaru łącznika i~tarcia w~jego przegubach, siły działające na oba końce łącznika mają wspólną linię działania. Przechodzi ona przez środki obu przegubów również wtedy, gdy sam łącznik ma kształt krzywoliniowy @BakerHaynes2025. Podczas obrotu orczyka zmienia się położenie tej prostej względem jego ramienia. Gdy siła działa prostopadle do ramienia, $phi = 90°$ i~$M = r F$. Gdy linia działania siły przechodzi przez oś wału, moment tej siły jest równy zeru.

W~przypadku orczyka dwuramiennego trzeba uwzględnić momenty sił wywieranych przez oba łączniki. Jeżeli oba palce są obciążone symetrycznie, a~w~mechanizmie pomija się tarcie, to w~stanie równowagi wartość momentu $M$ przypadającego na jedno ramię jest równa połowie wartości momentu napędowego. O~sile przesuwającej palec decyduje rzut siły przekazywanej przez łącznik na kierunek prowadnicy. Zmiana położenia łączników wpływa więc na docisk palców nawet przy stałym momencie napędowym.
]
#pagebreak()
#bibliography("/references.bib", style:"ieee")