#set page(width: 126mm, height: auto, margin: 3mm)
#set text(font: "EB Garamond", size: 10pt, lang:"pl")
#let zmiana(body) = text(fill: rgb("#0050c8"),body)
#show figure.where(kind: image): set figure.caption(position: top)
#zmiana[
#figure(
  kind: image,
  caption: [Porównanie budowy części chwytnych czterech modeli firmy OnRobot],
)[
  #let panel(plik, opis, podpis) = align(center)[
    #image("/contents/assets/images/chwyty/" + plik + ".png", width: 100%, height: 34mm, fit: "contain", alt: opis)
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
#pagebreak() #bibliography("/references.bib",style:"ieee")
