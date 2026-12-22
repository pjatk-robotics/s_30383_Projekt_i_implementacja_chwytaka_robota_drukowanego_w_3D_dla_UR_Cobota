#set document(title: "Raport użycia sztucznej inteligencji (AI)", author: "Radosław Kiełt")
#set page(paper: "a4", margin: (x: 25mm, y: 25mm), numbering: "1")
#set text(lang: "pl", font: "EB Garamond", size: 12pt)
#set par(justify: false, leading: 0.6em)
#set heading(numbering: "1.")
#show heading: set text(size: 13pt)
#show heading: set block(above: 1.15em, below: 0.6em)
#let pole() = block(width: 100%, above: 1em, below: 0.3em, line(length: 100%, stroke: (paint: luma(130), thickness: 0.5pt, dash: "dotted")))

#align(center, text(size: 16pt, weight: "bold")[Raport użycia sztucznej inteligencji (AI)])
#align(center)[Załącznik do pracy inżynierskiej]

= Dane studenta

Radosław Kiełt, nr albumu s30383 \
Informatyka, Robotyka i Inteligentne Systemy Autonomiczne \
Polsko-Japońska Akademia Technik Komputerowych w Warszawie

= Praca dyplomowa

*Projekt i implementacja chwytaka robota drukowanego w 3D dla UR Cobota* \
Praca inżynierska

= Wykorzystane narzędzia AI

OpenAI Codex (GPT-6) oraz ChatGPT. \
Wersje narzędzi użytych na wcześniejszych etapach
#pole()

= Zakres wykorzystania AI

Pomoc obejmowała przegląd plików projektu, uporządkowanie struktury pracy, sprawdzenie danych bibliograficznych i rozmieszczenia cytowań oraz korektę językową tekstu polskiego i angielskiego streszczenia.

Przy redakcji porównano sposób prowadzenia opisu z przykładową pracą inżynierską i uwagami promotorki. Przeredagowano istniejące akapity, połączono powtarzające się opisy i ujednolicono terminologię. Opis działania stanowiska porównano z kodem aplikacji i programem mikrokontrolera. Pomoc techniczna objęła również skład w systemie Typst, podpisy, numerację, odwołania, kontrolę spisów i sprawdzenie dokumentu po kompilacji.

= Cel użycia AI

Celem było poprawienie czytelności opisu wykonanej konstrukcji i działania oprogramowania oraz sprawdzenie zgodności przedstawionych danych z materiałami projektu.

= Wpływ na przygotowanie pracy

Po redakcji założenia projektowe znajdują się przy opisie budowy chwytaka, a czynności operatora przedstawiono na przykładzie układania kostek. Zestawienia pomiarów otrzymały podpisy i odwołania. Rozdzielono opis wykonanych prób od planu sprawdzenia sekwencji automatycznej. Wątpliwości wymagające oceny autora zebrano poza tekstem pracy.

W ramach redakcji nie zmieniano kodu aplikacji, programu mikrokontrolera ani modeli CAD. Narzędzia AI nie przeprowadzały pomiarów fizycznych i nie opracowywały za autora wyników, ich interpretacji ani wniosków.

#pagebreak()
#align(right)[Radosław Kiełt #h(1em) s30383]

= Weryfikacja treści

*Kontrola techniczna w trakcie redakcji*

Wartości w tabelach pomiarowych i treść listingów porównano z kopią źródeł sprzed redakcji. Sprawdzono odwołania do literatury i dostępne dokumenty producentów wybranych podzespołów. Rozbieżności między seriami pomiarowymi pozostawiono do oceny autora.

*Źródła i metody samodzielnej weryfikacji przez autora*

#for i in range(4) { v(0.7em); pole() }

*Ocena poprawności treści przez autora*

#for i in range(4) { v(0.7em); pole() }

= Oświadczenie studenta

Oświadczam, że narzędzia AI pełniły funkcję pomocniczą i nie wygenerowały zasadniczej treści pracy. Wszystkie treści zostały przeze mnie zweryfikowane. Ponoszę pełną odpowiedzialność za ostateczną treść pracy, w tym za projekt, jego realizację, pomiary, analizę i wnioski.

= Załączniki do raportu

#pole()
#pole()

#v(1fr)
#align(right)[
  #block(width: 7cm)[
    #pole()
    #align(center)[Data i podpis studenta]
  ]
]
