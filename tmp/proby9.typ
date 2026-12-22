#import "/contents/wymiary.typ": *
#set page(width: 127.1mm,height: auto,margin: 3mm)
#for fig in (baza-od-dolu,baza-gora,widok-czolowy(),widok-czolowy(tyl:true),widok-boczny(),widok-boczny(prawy:true),profil-palcow,wymiary-palcow) {
  fig
  pagebreak(weak:true)
}

