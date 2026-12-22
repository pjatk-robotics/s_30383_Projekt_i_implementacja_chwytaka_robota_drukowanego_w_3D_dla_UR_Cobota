#set page(width:127.1mm,height:auto,margin:3mm)
#set text(font:"EB Garamond",lang:"pl",size:10pt)
#set par(justify:true)
#show figure.where(kind:table): set figure.caption(position:top)
#import "/contents/zmiany.typ": zmiana
#counter(figure.where(kind:table)).update(2)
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

#zmiana[Po odebraniu polecenia `GRAB` mikrokontroler wyznacza kąt serwomechanizmu na podstawie pięciu punktów kalibracji z~tabeli~#ref(<tab-punkty-kalibracji>, supplement: none). W~programie średnie rozstawy palców zapisano w~tablicy `ZMIERZONE_SZEROKOSCI`, a~odpowiadające im nastawy kąta w~tablicy `KATY_DLA_SZEROKOSCI`. Elementy o~tym samym indeksie tworzą jeden punkt kalibracji.]

