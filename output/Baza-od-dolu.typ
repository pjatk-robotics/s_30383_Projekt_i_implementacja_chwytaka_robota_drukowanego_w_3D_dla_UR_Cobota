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
  #let wysokosc(x, bok-x, pol, strona, napis) = {
    let a = h - pol
    let b = h + pol
    for y in (a,b) { odc(bok-x + strona*0.9,y,x + strona*1.6,y) }
    odc(x,a,x,b)
    grot(x,a,x,b)
    grot(x,b,x,a)
    opis(x - 3.6,h,napis,pion: true)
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
