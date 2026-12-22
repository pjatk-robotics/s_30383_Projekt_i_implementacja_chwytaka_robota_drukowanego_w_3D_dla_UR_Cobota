// Wymiary w mm przepisano z widoków z katalogu assets/images/model.
// Współrzędne na stronie służą wyłącznie do odtworzenia widoków poglądowych.
#let obrys = 0.43mm + rgb("#101922")
#let wym = 0.23mm + black
#let os = (thickness: 0.15mm, paint: rgb("#47535c"), dash: (4mm, 0.8mm, 0.7mm, 0.8mm))
#let pkt(x, y) = (x * 1mm, y * 1mm)
#let w(x, y, body) = place(top + left, dx: x * 1mm, dy: y * 1mm, body)
#let odc(x, y, u, v, s: wym) = w(0, 0, line(start: pkt(x,y), end: pkt(u,v), stroke: s))
#let kolo(x,y,r,kolor,s) = w(x - r, y - r, circle(radius: r * 1mm, fill: kolor, stroke: s))
#let grot(x,y,u,v) = {
  let d = calc.sqrt((u - x)*(u - x) + (v - y)*(v - y))
  let a = (u - x) / d
  let b = (v - y) / d
  w(0,0,polygon(
    pkt(x,y), pkt(x + 3*a - 0.5*b,y + 3*b + 0.5*a),
    pkt(x + 3*a + 0.5*b,y + 3*b - 0.5*a), fill: black, stroke: none,
  ))
}
#let opis(x,y,napis,pion: false) = {
  let etykieta = box(width: 22mm, height: 5.5mm,
    align(center + horizon, text(font: "Arial", size: 12pt, weight: "bold", fill: black, napis)))
  w(x - 11,y - 2.75,if pion {rotate(-90deg,origin: center + horizon,etykieta)} else {etykieta})
}
#let srednica(x,y,r,u,v,k,napis) = {
  let d = calc.sqrt((u - x)*(u - x) + (v - y)*(v - y))
  let a = x + r*(u - x)/d
  let b = y + r*(v - y)/d
  odc(a,b,u,v)
  grot(a,b,u,v)
  odc(u,v,k,v)
  opis((u + k)/2,v - 3.4,napis)
}

// Rzut poglądowy do składu pracy. Wartości wymiarów z mainBot.png.
// Geometrię widoku odtworzono graficznie, nie jest to dokumentacja wykonawcza.
#let baza-od-dolu = block(width: 121.1mm, height: 87mm, clip: false)[
  #let c = 60.55
  #let h = 44.5
  #let skala = 0.792
  #let duzy = 85 * skala / 2
  #let maly = 63 * skala / 2
  #let bok = 53 * skala
  #let lewy = 24.2 * skala / 2
  #let prawy = 42.6 * skala / 2
  #let wysokosc(x, bok-x, pol, strona, napis) = {
    let a = h - pol
    let b = h + pol
    for y in (a,b) { odc(bok-x + strona*0.9,y,x + strona*1.6,y) }
    odc(x,a,x,b)
    grot(x,a,x,b)
    grot(x,b,x,a)
    opis(x - 3.6,h,napis,pion: true)
  }
  // Boczne występy widoczne na rzucie od strony kołnierza.
  #for (strona,pol) in ((-1,lewy),(1,prawy)) {
    let x = if strona < 0 {c - bok} else {c}
    w(x,h - pol,rect(width: bok * 1mm,height: 2*pol * 1mm,stroke: obrys,fill: rgb("#dce3e7")))
  }
  #kolo(c,h,duzy,rgb("#e9eef1"),obrys)
  #kolo(c,h,maly,rgb("#f8f9fa"),0.32mm + rgb("#23323d"))
  #for dx in (-14,14) {
    for dy in (-14,14) {
      kolo(c + dx,h + dy,2.38,white,obrys)
      odc(c + dx - 3.4,h + dy,c + dx + 3.4,h + dy,s: 0.14mm + gray)
      odc(c + dx,h + dy - 3.4,c + dx,h + dy + 3.4,s: 0.14mm + gray)
    }
  }
  // Okrąg widoczny na szkicu w Fusion, odróżniony od czterech otworów.
  #kolo(c,h - 19.8,3*skala,none,(paint: rgb("#42586a"), thickness: 0.22mm, dash: (1.3mm,0.55mm)))
  #odc(c,h - duzy - 2,c,h + duzy + 2,s: os)
  #odc(c - bok - 1.4,h,c + bok + 1.4,h,s: os)
  #odc(c - 3.4,h - 19.8,c + 3.4,h - 19.8,s: 0.14mm + gray)
  #wysokosc(10,c - bok,lewy,-1,"24,20")
  #wysokosc(114,c + bok,prawy,1,"(42,60)")
  #srednica(c,h - 19.8,3*skala,29,13,9,"Ø6,00")
  #srednica(c,h,duzy,89,9,112,"Ø85,00")
  #srednica(c,h,maly,83,84,106,"Ø63,00")
]

#let jasny = rgb("#f8f9fa")
#let korpus = rgb("#e9eef1")
#let scianka = rgb("#dce3e7")
#let krawedz = 0.30mm + rgb("#23323d")
#let cienka = 0.15mm + rgb("#47535c")
#let pole(x,y,dx,dy,kolor,s: krawedz) = w(x,y,
  rect(width: dx * 1mm,height: dy * 1mm,stroke: s,fill: kolor))
#let ksztalt(punkty,kolor,s: krawedz) = w(0,0,
  polygon(..punkty.map(p => pkt(..p)),stroke: s,fill: kolor))
#let otwor(x,y,r) = {
  kolo(x,y,r,white,krawedz)
  let a = r + 0.9
  odc(x - a,y,x + a,y,s: cienka)
  odc(x,y - a,x,y + a,s: cienka)
}
#let pion(x,y1,y2,bok,napis,drugi: auto,etykieta: auto,przesun: 0) = {
  let kier = if x > bok {1} else {-1}
  let bok2 = if drugi == auto {bok} else {drugi}
  odc(bok + 0.75*kier,y1,x + 1.4*kier,y1)
  odc(bok2 + 0.75*kier,y2,x + 1.4*kier,y2)
  if y2 - y1 < 7 {
    odc(x,y1 - 4.5,x,y2 + 4.5)
    grot(x,y1,x,y1 - 1)
    grot(x,y2,x,y2 + 1)
  } else {
    odc(x,y1,x,y2)
    grot(x,y1,x,y2)
    grot(x,y2,x,y1)
  }
  opis(if etykieta == auto {x - 3.6} else {etykieta}, (y1+y2)/2 + przesun, napis, pion: true)
}
#let poziom(x1,x2,y,bok,napis,drugi: auto,tekst: auto) = {
  let kier = if y > bok {1} else {-1}
  let bok2 = if drugi == auto {bok} else {drugi}
  odc(x1,bok + 0.8*kier,x1,y + 1.4*kier)
  odc(x2,bok2 + 0.8*kier,x2,y + 1.4*kier)
  if x2 - x1 < 7 {
    odc(x1 - 4.5,y,x2 + 4.5,y)
    grot(x1,y,x1 - 1,y)
    grot(x2,y,x2 + 1,y)
  } else {
    odc(x1,y,x2,y)
    grot(x1,y,x2,y)
    grot(x2,y,x1,y)
  }
  opis(if tekst == auto {(x1+x2)/2} else {tekst},y - 3.5,napis)
}

// mainUp.png. W rzucie z góry szerszy występ jest po lewej.
#let baza-gora = block(width: 121.1mm,height: 87mm)[
  #let c = 60.55
  #let h = 44.5
  #let k = 0.792
  #let lev = c - 53*k
  #let pr = c + 53*k
  #let a = 21.3*k
  #let b = 12.1*k
  #let r = 40.5*k
  #kolo(c,h,42.5*k,scianka,obrys)
  #kolo(c,h,r,jasny,krawedz)
  #let lewa = c - calc.sqrt(calc.pow(42.5*k,2) - a*a)
  #pole(lev,h - a,lewa - lev,2*a,scianka,s: none)
  #for y in (h - a,h + a) {odc(lev,y,lewa,y,s: obrys)}
  #odc(lev,h - a,lev,h + a,s: obrys)
  #pole(lev + 2*k,h - a + 2*k,12.85,2*a - 4*k,jasny)
  #let tab = c + 10.1*k
  #pole(tab,h - b,pr - tab,2*b,scianka)
  #pole(tab + 0.8,h - b + 2*k,pr - tab - 3,2*b - 4*k,jasny)
  #odc(pr,h - b,pr,h + b,s: obrys)
  #for dz in (-1,1) {
    let koniec = h + dz*34.5*k
    let luk(x) = h + dz*calc.sqrt(r*r - x*x)
    let punkty = range(-17,18).map(i => (c + i*k/2,luk(i*k/2)))
    ksztalt(punkty + ((c + 8.5*k,koniec),(c - 8.5*k,koniec)),korpus)
    for znak in (-1,1) {
      let a1 = znak*3.4*k
      let a2 = znak*6.5*k
      ksztalt(((c+a1,luk(a1)),(c+a2,luk(a2)),(c+a2,koniec),(c+a1,koniec)),scianka,s: cienka)
      kolo(c + znak*14,h + dz*14,3.55,scianka,krawedz)
      otwor(c + znak*14,h + dz*14,3*k)
    }
    kolo(c,h + dz*37.5*k,1.0,white,cienka)
  }
  #odc(c,h - 36,c,h + 36,s: os)
  #odc(lev - 1.5,h,pr + 1.5,h,s: os)
  #pion(10,h - a,h + a,lev,"42,60")
  #pion(114,h - b,h + b,pr,"24,20")
  #srednica(c,h,42.5*k,31,9,8,"Ø85,00")
  #srednica(c,h,r,89,9,112,"Ø81,00")
  #srednica(c - 14,h + 14,3*k,29,81,8,"Ø6,00")
]

// mainFront.png i mainBack.png. Stopień po stronie węższego występu.
#let widok-czolowy(tyl: false) = block(width: 121.1mm,height: 78mm)[
  #let k = 0.792
  #let c = if tyl {52} else {60.55}
  #let x = c - 53*k
  #let y = if tyl {4} else {13}
  #let dol = y + 73*k
  #let stopien = y + 67*k
  #let koniec = c + 53*k
  #let znak = if tyl {-1} else {1}
  #let skraj = c + znak*53*k
  #let szer = c - znak*calc.sqrt(42.5*42.5 - 21.3*21.3)*k
  #let was = c + znak*calc.sqrt(42.5*42.5 - 12.1*12.1)*k
  #let rog = c + znak*42.5*k
  #let baza = c - znak*53*k
  #ksztalt(((baza,y),(skraj,y),(skraj,stopien),(rog,stopien),(rog,dol),(baza,dol)),korpus,s: obrys)
  #pole(calc.min(baza,szer),y,calc.abs(szer - baza),dol - y,scianka,s: obrys)
  #pole(calc.min(was,skraj),y,calc.abs(skraj - was),stopien - y,scianka,s: obrys)
  #odc(c,y - 2,c,dol + 2,s: os)
  #if tyl {
    poziom(x,koniec,75,stopien,"106,00",drugi: dol)
    pion(105,y,stopien,koniec,"67,00")
    odc(rog - 0.6,stopien,koniec,stopien,s: cienka)
    pion(115,y,dol,koniec,"73,00")
  } else {
    poziom(x,koniec,8,y,"106,00")
    pion(9,y,dol,x,"73,00")
    pion(113,stopien,dol,koniec,"6,00",drugi: rog,etykieta: 117)
  }
]

// mainLeft.png i mainRight.png. Dwa wycięcia są tylko w szerszym występie.
#let widok-boczny(prawy: false) = block(width: 121.1mm,height: 89mm)[
  #let k = 0.792
  #let c = 51.5
  #let bok = 42.5*k
  #let y = 4
  #let dol = y + 73*k
  #let a = if prawy {12.1*k} else {21.3*k}
  #let koniec = if prawy {y + 67*k} else {dol}
  #pole(c - bok,y,2*bok,dol - y,korpus,s: obrys)
  #pole(c - a,y,2*a,koniec - y,scianka,s: obrys)
  #odc(c,y - 2,c,dol + 2,s: os)
  #if prawy {
    pion(96,y,koniec,c + a,"(67,00)")
    poziom(c - a,c + a,74,koniec,"(24,20)")
  } else {
    for dx in (-9.6,9.6) {
      pole(c + (dx - 3.5)*k,dol - 5*k,7*k,3*k,white)
    }
    pion(95,dol - 5*k,dol - 2*k,c + 13.1*k,"(3,00)",przesun: -10)
    odc(95,dol - 5*k,95,dol - 20)
    poziom(c - 13.1*k,c - 6.1*k,70,dol - 2*k,"(7,00)",tekst: c + 3.8)
    odc(c - 6.1*k,70,c + 11,70)
    poziom(c - a,c + a,77,dol,"(42,60)")
  }
  #pion(111,y,dol,c + bok,"73,00")
  #poziom(c - bok,c + bok,86,dol,"85,00")
]

// fingers4.png. Dwa palce w rzucie aksonometrycznym.
// Współrzędne punktów poniżej odpowiadają obrysom na rzucie, nie wymiarom części.
#let profil-palcow = block(width: 121.1mm,height: 72mm)[
  #let x(a) = 12 + (a - 191)*0.095
  #let y(b) = 21.5 + (b - 365)*0.095
  #let palec(dx,dy,tyl: false) = {
    let X(a) = x(a + dx)
    let Y(b) = y(b + dy)
    let sciana(p,kolor) = ksztalt(p.map(t => (X(t.at(0)),Y(t.at(1)))),kolor)
    let kor = if tyl {scianka} else {korpus}
    sciana(((191,365),(630,396),(687,379),(249,348),(227,354),
      (408,367),(394,371),(213,359)),jasny)
    sciana(((213,359),(394,371),(408,367),(227,354)),rgb("#92a3ae"))
    sciana(((630,396),(747,535),(805,518),(687,379)),rgb("#bccdd6"))
    sciana(((747,535),(1047,556),(1104,539),(805,518)),jasny)
    sciana(((1047,556),(1104,539),(1104,615),(1047,633)),rgb("#c2d0d9"))
    sciana(((191,365),(630,396),(747,535),(1047,556),
      (1047,633),(677,607),(595,510),(191,442)),kor)
    for (a,b) in ((335,371),(369,361)) {
      w(X(a) - 1.15,Y(b) - 0.33,ellipse(width: 2.3mm,height: 0.66mm,
        fill: white,stroke: 0.18mm + rgb("#101922")))
    }
    kolo(X(213),Y(405),0.94,white,krawedz)
  }
  #palec(85,-25,tyl:true)
  #palec(0,0)
  #let skos(x1,y1,x2,y2,etykieta,dx,dy) = {
    odc(x1,y1,x2,y2)
    grot(x1,y1,x2,y2)
    grot(x2,y2,x1,y1)
    let kat = calc.atan((y2 - y1)/(x2 - x1))
    let tekst = box(width:22mm,height:5.5mm,align(center+horizon,
      text(font:"Arial",size:12pt,weight:"bold",fill:black,etykieta)))
    w((x1+x2)/2 + dx - 11,(y1+y2)/2 + dy - 2.75,rotate(kat,origin:center+horizon,tekst))
  }
  #odc(x(191),y(365) - 0.8,x(191),y(246))
  #odc(x(630),y(396) - 0.8,x(630),y(277))
  #skos(x(191),y(261),x(630),y(292),"(63,00)",0,-3.6)
  #pion(7.5,y(365),y(442),x(191),"(10,00)",przesun:-13)
  #odc(7.5,y(365),7.5,y(365) - 16)
  #srednica(x(213),y(405),0.94,19,43,38,"Ø2,50")
  // Przesunięcie pomiędzy równoległymi powierzchniami palca.
  #odc(x(630),y(396),x(955),y(419),s: cienka)
  #let linia = x(938)
  #odc(linia,y(418),linia,y(548))
  #grot(linia,y(418),linia,y(548))
  #grot(linia,y(548),linia,y(418))
  #odc(linia,y(418),linia,21)
  #odc(linia,21,106,21)
  #opis((linia+106)/2,17.5,"(15,194)")
  #odc(x(1047),y(556),116,y(556),s:cienka)
  #odc(x(1047),y(633),116,y(633),s:cienka)
  #odc(114.5,25,114.5,y(633))
  #grot(114.5,y(556),114.5,y(633))
  #grot(114.5,y(633),114.5,y(556))
  #opis(111,30,"(10,00)",pion:true)
  #odc(x(677),y(607),x(777),y(725))
  #odc(x(747),y(535),x(850),y(657))
  #odc(x(739),y(737.875),x(838),y(643))
  #grot(x(766),y(712),x(838),y(643))
  #grot(x(838),y(643),x(766),y(712))
  #odc(39,y(737.875),x(739),y(737.875))
  #opis(48.5,y(737.875) - 3.5,"(14,28)")
  #odc(x(677),y(607) + 0.8,x(677),y(730))
  #odc(x(677),y(746),x(677),y(858))
  #odc(x(1047),y(633) + 0.8,x(1047),y(884))
  #skos(x(677),y(844),x(1047),y(870),"(53,194)",1,-3.6)
]

// fingers3.png. Obok pełnego widoku powiększono tylko koniec z wycięciem.
#let wymiary-palcow = block(width: 121.1mm,height: 107mm)[
  #let koniec(x,dol,k,pelny: false) = {
    let g = if pelny {dol - 123*k} else {dol - 24*k}
    let dol-wyciecia = dol - 20.8*k
    let lewo = x + 6.5*k
    let prawo = x + 10.5*k
    let brzeg = x + 17*k
    ksztalt(((x,g),(brzeg,g),(brzeg,dol),(prawo,dol),(prawo,dol-wyciecia),
      (lewo,dol-wyciecia),(lewo,dol),(x,dol)),korpus,s:obrys)
    if pelny {
      pole(x,g + 43*k,17*k,17*k,rgb("#c2d0d9"))
    } else {
      // Linia przerwania w powiększeniu.
      pole(x - 0.5,g - 0.4,17*k + 1,0.98,white,s:none)
      let xc = x + 8.5*k
      odc(x - 0.7,g + 0.6,xc - 2,g + 0.6,s:krawedz)
      odc(xc - 2,g + 0.6,xc - 1,g - 0.9,s:krawedz)
      odc(xc - 1,g - 0.9,xc + 1,g + 2.1,s:krawedz)
      odc(xc + 1,g + 2.1,xc + 2,g + 0.6,s:krawedz)
      odc(xc + 2,g + 0.6,brzeg + 0.7,g + 0.6,s:krawedz)
    }
    for ox in (3.5,13.5) {
      otwor(x + ox*k,dol - 13.6*k,1.6*k)
    }
  }
  #let k = 0.72
  #let t = 13
  #let d = t + 123*k
  #let a = 34.5
  #koniec(a,t + 123*k,k,pelny:true)
  #koniec(15,d,k,pelny:true)
  #poziom(a,a + 17*k,7,t,"17,00")
  #pion(57,t,d,a + 17*k,"123,00")
  #let z = 3.05
  #let x = 64
  #let dol = 80.5
  #koniec(x,dol,z)
  #let h = dol - 13.6*z
  #srednica(x + 3.5*z,h,1.6*z,79,24,65,"Ø3,20")
  #srednica(x + 13.5*z,h,1.6*z,101,24,115,"Ø3,20")
  #poziom(x,x + 6.5*z,91,dol,"(6,50)")
  #poziom(x + 10.5*z,x + 17*z,91,dol,"(6,50)")
  #poziom(x + 6.5*z,x + 10.5*z,103,dol,"(4,00)")
]
