#set page(width:auto,height:auto,margin:0pt)
#for (n,x,y,l,h) in (("fingers3",1340,945,160,91),("fingers4",726,382,320,170),("mainUp",1170,238,238,91),("mainLeft",1070,836,337,105)){
  block(width:l*3pt,height:h*3pt,clip:true)[#place(top+left,dx:-x*3pt,dy:-y*3pt,image("/contents/assets/images/model/"+n+".png",width:7680pt,height:3606pt))]
  pagebreak(weak:true)
}
