#set page(width:auto,height:auto,margin:0pt)
#for (n,x,y,l,h) in (("fingers4",1360,460,565,450),("fingers3",1250,730,310,350)){
  block(width:l*2pt,height:h*2pt,clip:true)[#place(top+left,dx:-x*2pt,dy:-y*2pt,image("/contents/assets/images/model/"+n+".png",width:5120pt,height:2404pt))]
  pagebreak(weak:true)
}
#grid(columns:(570pt,570pt), ..("all1","all2","all3","frontMechanizm","fingers1","fingers2").map(n => image("/contents/assets/images/model/"+n+".png",width:570pt)))

