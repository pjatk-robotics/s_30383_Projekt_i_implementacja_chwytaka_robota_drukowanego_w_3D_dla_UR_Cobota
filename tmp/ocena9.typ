#set page(width:auto,height:auto,margin:0pt)
#for n in ("mainUp","mainFront","mainBack","mainLeft","mainRight","fingers3","fingers4") {
  block(width:1500pt,height:1160pt,clip:true)[#place(top+left,dx:-530pt,dy:-20pt,image("/contents/assets/images/model/"+n+".png",width:2560pt))]
  pagebreak(weak:true)
}
