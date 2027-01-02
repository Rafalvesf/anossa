((a,b)=>{a[b]=a[b]||{}})(self,"$__dart_deferred_initializers__")
$__dart_deferred_initializers__.current=function(a,b,c,$){var J,A,B,E,G,H,C={
cVv(d,e){return C.dZ5(d,e)},
dZ5(d,e){var x=0,w=A.m(y.u),v,u=2,t=[],s,r,q,p,o,n
var $async$cVv=A.i(function(f,g){if(f===1){t.push(g)
x=u}for(;;)switch(x){case 0:u=4
r=$.M().b
r===$&&A.b()
q=y.z
x=7
return A.d(r.az("create_pay_request",A.U(["p_amount_cents",d,"p_description",e],y.N,q),q),$async$cVv)
case 7:s=g
r=y.f
if(r.b(s)&&J.p(J.h(s,"result"),"ok")){r=A.n(J.h(s,"id"))
q=A.n(J.h(s,"code"))
p=A.cn(A.n(J.h(s,"expires_at")))
p=p==null?null:p.c1()
if(p==null)p=new A.a8(Date.now(),0,!1).cq(6e8)
v=new A.a_f(null,new C.ays(r,q,p))
x=1
break}r=r.b(s)?A.n(J.h(s,"result")):"error"
v=new A.a_f(r,null)
x=1
break
u=2
x=6
break
case 4:u=3
n=t.pop()
v=new A.a_f("error",null)
x=1
break
x=6
break
case 3:x=2
break
case 6:case 1:return A.k(v,w)
case 2:return A.j(t.at(-1),w)}})
return A.l($async$cVv,w)},
cUv(d){return C.dYn(d)},
dYn(d){var x=0,w=A.m(y.H),v=1,u=[],t,s,r,q
var $async$cUv=A.i(function(e,f){if(e===1){u.push(f)
x=v}for(;;)switch(x){case 0:v=3
t=$.M().b
t===$&&A.b()
s=y.z
x=6
return A.d(t.az("cancel_pay_request",A.U(["p_id",d],y.N,s),s),$async$cUv)
case 6:v=1
x=5
break
case 3:v=2
q=u.pop()
x=5
break
case 2:x=1
break
case 5:return A.k(null,w)
case 1:return A.j(u.at(-1),w)}})
return A.l($async$cUv,w)},
e07(d,e){var x=$.M().b
x===$&&A.b()
x=x.ch
x===$&&A.b()
return x.Ne(0,"pay-request-"+d,B.zp).Pe(new C.cXR(e),B.Ii,new G.Gx(H.ze,"id",d),"public","pay_requests").QZ(0)},
d0n(d){return C.e1p(d)},
e1p(d){var x=0,w=A.m(y.y),v,u=2,t=[],s,r,q,p,o,n,m,l
var $async$d0n=A.i(function(e,f){if(e===1){t.push(f)
x=u}for(;;)switch(x){case 0:u=4
r=$.M().b
r===$&&A.b()
q=y.z
x=7
return A.d(r.az("pay_request_info",A.U(["p_code",d],y.N,q),q),$async$d0n)
case 7:s=f
if(!y.f.b(s)){v=D.a3X
x=1
break}r=A.n(J.h(s,"result"))
q=A.x(J.h(s,"id"))
p=J.h(s,"merchant")
p=A.n(p==null?"":p)
o=A.ay(J.h(s,"amount_cents"))
o=o==null?null:B.j.G(o)
if(o==null)o=0
n=A.x(J.h(s,"description"))
v=new C.a7X(r,q,p,o,n)
x=1
break
u=2
x=6
break
case 4:u=3
l=t.pop()
v=D.a3X
x=1
break
x=6
break
case 3:x=2
break
case 6:case 1:return A.k(v,w)
case 2:return A.j(t.at(-1),w)}})
return A.l($async$d0n,w)},
ao9(d){return C.dZv(d)},
dZv(d){var x=0,w=A.m(y.P),v,u=2,t=[],s,r,q,p,o,n,m,l
var $async$ao9=A.i(function(e,f){if(e===1){t.push(f)
x=u}for(;;)switch(x){case 0:u=4
o=$.M().b
o===$&&A.b()
o=o.ax
o===$&&A.b()
x=7
return A.d(o.eX("event-pay",d),$async$ao9)
case 7:s=f
r=s.a
o=y.N
n=y.z
o=y.f.b(r)?J.h8(r,o,n):A.U(["error","unknown_error"],o,n)
v=o
x=1
break
u=2
x=6
break
case 4:u=3
l=t.pop()
o=A.ad(l)
if(o instanceof A.oA){q=o
p=q.b
o=y.N
n=y.z
o=y.f.b(p)?J.h8(p,o,n):A.U(["error","unknown_error"],o,n)
v=o
x=1
break}else{o=A.U(["error","network"],y.N,y.z)
v=o
x=1
break}x=6
break
case 3:x=2
break
case 6:case 1:return A.k(v,w)
case 2:return A.j(t.at(-1),w)}})
return A.l($async$ao9,w)},
ays:function ays(d,e,f){this.a=d
this.b=e
this.c=f},
cXR:function cXR(d){this.a=d},
a7X:function a7X(d,e,f,g,h){var _=this
_.a=d
_.b=e
_.c=f
_.d=g
_.e=h},
d5z(d){return C.e2d(d)},
e2d(b0){var x=0,w=A.m(y.A),v,u=2,t=[],s,r,q,p,o,n,m,l,k,j,i,h,g,f,e,d,a0,a1,a2,a3,a4,a5,a6,a7,a8,a9
var $async$d5z=A.i(function(b1,b2){if(b1===1){t.push(b2)
x=u}for(;;)switch(x){case 0:u=4
p=$.M().b
p===$&&A.b()
o=y.z
x=7
return A.d(p.az("scan_qr",A.U(["p_token",b0],y.N,o),o),$async$d5z)
case 7:s=b2
p=y.f
if(!p.b(s)){v=D.IF
x=1
break}o=A.n(J.h(s,"result"))
n=A.x(J.h(s,"scan_id"))
m=A.x(J.h(s,"name"))
l=A.x(J.h(s,"avatar_url"))
r=A.a([],y.E)
k=y.g
j=k.a(J.h(s,"items"))
j=J.a9(j==null?B.ak:j)
while(j.p()){q=j.gB(j)
if(p.b(q)){i=q
h=J.a6(i)
g=h.h(i,"ticket")
f=A.n(h.h(i,"kind"))
e=A.n(h.h(i,"wedding_id"))
d=A.x(h.h(i,"booking_id"))
a0=h.h(i,"event")
a0=A.n(a0==null?"Evento":a0)
a1=h.h(i,"date")
a1=A.cn(A.n(a1==null?"":a1))
a2=A.x(h.h(i,"booking_number"))
a3=A.ay(h.h(i,"people"))
a3=a3==null?null:B.j.G(a3)
a4=J.p(h.h(i,"is_paid"),!0)
a5=p.b(g)
a6=a5?A.x(J.h(g,"status")):null
if(a5){a5=A.ay(J.h(g,"quantity"))
a5=a5==null?null:B.j.G(a5)
if(a5==null)a5=1}else a5=1
a7=h.h(i,"arrived_at")
if(a7==null)a7=h.h(i,"checked_in_at")
a7=A.cn(A.n(a7==null?"":a7))
a7=a7==null?null:a7.c1()
J.p(h.h(i,"can_charge"),!0)
J.b2(r,new C.aBd(f,e,d,a0,a1,a2,a3,a4,a6,a5,a7))}}p=A.x(J.h(s,"mode"))
if(p==null){p=k.a(J.h(s,"items"))
p=p==null?null:J.ef(p)
p=p===!0?"entry":"profile"}k=A.x(J.h(s,"profile_id"))
v=new C.GY(o,n,m,l,r,p,k)
x=1
break
u=2
x=6
break
case 4:u=3
a9=t.pop()
if(A.ad(a9) instanceof A.cK){v=D.IF
x=1
break}else{v=D.IF
x=1
break}x=6
break
case 3:x=2
break
case 6:case 1:return A.k(v,w)
case 2:return A.j(t.at(-1),w)}})
return A.l($async$d5z,w)},
aZg(d,e){return C.e2c(d,e)},
e2c(d,e){var x=0,w=A.m(y.R),v,u=2,t=[],s,r,q,p,o,n,m
var $async$aZg=A.i(function(f,g){if(f===1){t.push(g)
x=u}for(;;)switch(x){case 0:u=4
r=y.N
q=y.z
x=e.a==="booking"?7:9
break
case 7:p=$.M().b
p===$&&A.b()
x=10
return A.d(p.az("scan_booking_arrival",A.U(["p_scan",d,"p_booking",e.c],r,q),q),$async$aZg)
case 10:o=g
x=8
break
case 9:p=$.M().b
p===$&&A.b()
x=11
return A.d(p.az("scan_check_in",A.U(["p_scan",d,"p_wedding",e.b],r,q),q),$async$aZg)
case 11:o=g
case 8:s=o
if(!y.f.b(s)){v=new A.a_d(null,"error")
x=1
break}r=A.n(J.h(s,"result"))
q=J.h(s,"arrived_at")
if(q==null)q=J.h(s,"checked_in_at")
q=A.cn(A.n(q==null?"":q))
q=q==null?null:q.c1()
v=new A.a_d(q,r)
x=1
break
u=2
x=6
break
case 4:u=3
m=t.pop()
v=new A.a_d(null,"error")
x=1
break
x=6
break
case 3:x=2
break
case 6:case 1:return A.k(v,w)
case 2:return A.j(t.at(-1),w)}})
return A.l($async$aZg,w)},
aBd:function aBd(d,e,f,g,h,i,j,k,l,m,n){var _=this
_.a=d
_.b=e
_.c=f
_.d=g
_.e=h
_.f=i
_.r=j
_.w=k
_.x=l
_.y=m
_.z=n},
GY:function GY(d,e,f,g,h,i,j){var _=this
_.a=d
_.b=e
_.c=f
_.d=g
_.e=h
_.f=i
_.r=j},
ddG(d){return B.f.aF(B.l.j(A.f1(d)),2,"0")+":"+B.f.aF(B.l.j(A.eW(d)),2,"0")},
dnX(d){return new C.GZ(d,null)},
dE0(){return new C.Ed(null)},
dKC(d){return new C.Gl(d,null)},
dRh(d){var x
switch(d){case"expired":x="Este QR expirou. Pede ao parceiro para mostrar outro."
break
case"used":x="Este QR j\xe1 foi usado por outra pessoa."
break
case"own_request":x="N\xe3o podes pagar uma cobran\xe7a tua."
break
case"not_found":x="Este QR n\xe3o \xe9 v\xe1lido."
break
case"declined":x="O cart\xe3o foi recusado. Experimenta outro."
break
case"network":x="Sem liga\xe7\xe3o. Verifica a internet e tenta outra vez."
break
default:x=A.aYO(d)
break}return x},
dRj(d){var x
switch(d){case"paid":x="Pago"
break
case"expired":x="QR expirado"
break
case"used":x="QR j\xe1 usado"
break
case"own_request":x="\xc9 a tua cobran\xe7a"
break
case"not_found":x="QR inv\xe1lido"
break
default:x="Sem liga\xe7\xe3o"
break}return x},
dRi(d){var x
switch(d){case"paid":x="J\xe1 pagaste esta conta."
break
case"expired":x="Este QR j\xe1 n\xe3o est\xe1 v\xe1lido. Pede ao parceiro para mostrar um novo."
break
case"used":x="Outra pessoa j\xe1 pagou ou est\xe1 a pagar com este QR."
break
case"own_request":x="N\xe3o podes pagar uma cobran\xe7a tua. Mostra este QR ao cliente para ele pagar."
break
case"not_found":x="Este QR n\xe3o \xe9 de uma cobran\xe7a da \xc0 Nossa!"
break
default:x="N\xe3o foi poss\xedvel abrir o pagamento. Verifica a liga\xe7\xe3o e tenta outra vez."
break}return x},
ama:function ama(d,e){this.c=d
this.a=e},
I2:function I2(d,e,f,g){var _=this
_.c=d
_.d=e
_.e=f
_.a=g},
GZ:function GZ(d,e){this.c=d
this.a=e},
aRu:function aRu(d){var _=this
_.d=$
_.e=d
_.c=_.a=_.f=null},
cF8:function cF8(d,e){this.a=d
this.b=e},
cF9:function cF9(d,e,f){this.a=d
this.b=e
this.c=f},
cFg:function cFg(d){this.a=d},
cFf:function cFf(d){this.a=d},
cFe:function cFe(d){this.a=d},
cFd:function cFd(d){this.a=d},
cFc:function cFc(d,e){this.a=d
this.b=e},
cFa:function cFa(d,e,f){this.a=d
this.b=e
this.c=f},
cFb:function cFb(d){this.a=d},
xb:function xb(d,e,f){this.c=d
this.d=e
this.a=f},
wY:function wY(d,e,f,g,h){var _=this
_.c=d
_.d=e
_.e=f
_.f=g
_.a=h},
bOm:function bOm(){},
Ed:function Ed(d){this.a=d},
ae5:function ae5(d){var _=this
_.d=0
_.e=d
_.f=!1
_.r=null
_.w="open"
_.c=_.a=_.Q=_.z=_.y=_.x=null},
bQu:function bQu(d,e){this.a=d
this.b=e},
bQn:function bQn(d){this.a=d},
bQo:function bQo(d){this.a=d},
bQp:function bQp(d,e){this.a=d
this.b=e},
bQB:function bQB(d,e){this.a=d
this.b=e},
bQA:function bQA(){},
bQC:function bQC(d,e){this.a=d
this.b=e},
bQt:function bQt(d,e){this.a=d
this.b=e},
bQz:function bQz(d){this.a=d},
bQx:function bQx(d){this.a=d},
bQy:function bQy(d,e){this.a=d
this.b=e},
bQl:function bQl(){},
bQj:function bQj(d){this.a=d},
bQk:function bQk(d){this.a=d},
bQm:function bQm(d){this.a=d},
bQs:function bQs(d){this.a=d},
bQD:function bQD(d){this.a=d},
bQq:function bQq(d){this.a=d},
bQr:function bQr(d,e){this.a=d
this.b=e},
bQw:function bQw(){},
bQv:function bQv(d){this.a=d},
Gl:function Gl(d,e){this.c=d
this.a=e},
aie:function aie(){this.c=this.a=this.d=null},
ctt:function ctt(d){this.a=d},
ctu:function ctu(d,e){this.a=d
this.b=e},
ctr:function ctr(d){this.a=d},
cts:function cts(d){this.a=d},
ctv:function ctv(d){this.a=d},
ctw:function ctw(d){this.a=d},
aS8:function aS8(d,e,f){this.c=d
this.d=e
this.a=f},
cHM:function cHM(d){this.a=d},
cHN:function cHN(d){this.a=d}},D,I,K,L,F
J=c[1]
A=c[0]
B=c[2]
E=c[94]
G=c[137]
H=c[262]
C=a.updateHolder(c[14],C)
D=c[317]
I=c[251]
K=c[318]
L=c[62]
F=c[319]
C.ays.prototype={}
C.a7X.prototype={}
C.aBd.prototype={}
C.GY.prototype={}
C.ama.prototype={
t(d){var x=null
return A.t(x,this.c,B.m,x,x,$.d8q(),x,x,x,B.cG,x,x,x)}}
C.I2.prototype={
t(d){var x=null,w=A.a([A.S(A.f(this.c,x,x,x,x,B.c0,x,x),1)],y.p),v=this.d
if(v!=null)w.push(A.f(v,x,x,x,x,B.bo,x,x))
v=this.e
if(v!=null)w.push(v)
return A.t(x,A.y(w,B.r,x,B.h,B.i,0,x),B.m,x,x,D.Mb,x,x,x,B.ey,x,x,x)}}
C.GZ.prototype={
R(){return new C.aRu(A.P(y.N,y.R))}}
C.aRu.prototype={
M_(){var x=0,w=A.m(y.A),v,u=this,t,s,r
var $async$M_=A.i(function(d,e){if(d===1)return A.j(e,w)
for(;;)switch(x){case 0:x=3
return A.d(C.d5z(u.a.c),$async$M_)
case 3:r=e
if(r.a==="ok"&&r.f==="profile"&&r.r!=null&&u.c!=null){t=u.c
t.toString
s=r.r
A.aa(t).yn("/u/"+A.n(s),null,y.X)
v=new A.aS($.b0,y.v)
x=1
break}v=r
x=1
break
case 1:return A.k(v,w)}})
return A.l($async$M_,w)},
a5W(d,e){var x=e.c
return x==null?"e"+e.b:x},
SH(d,e){return this.aYY(d,e)},
aYY(d,e){var x=0,w=A.m(y.H),v,u=this,t,s
var $async$SH=A.i(function(f,g){if(f===1)return A.j(g,w)
for(;;)switch(x){case 0:u.m(new C.cF8(u,e))
t=d.b
t.toString
x=3
return A.d(C.aZg(t,e),$async$SH)
case 3:s=g
if(u.c==null){x=1
break}u.m(new C.cF9(u,e,s))
case 1:return A.k(v,w)}})
return A.l($async$SH,w)},
t(d){var x=this,w=x.d
if(w===$)w=x.d=x.M_()
return A.cu(null,B.bt,A.bM(!0,A.aun(new C.cFg(x),w,y.A),null,B.a4,!0),!0,null)},
bjn(d){var x,w,v,u,t,s,r,q,p=null,o=d.a
switch(o){case"expired":x=D.bXn
break
case"own_code":x=D.bXC
break
case"not_found":x=D.bWY
break
default:x=D.bXF
break}w=x.a
v=p
u=p
t=x.b
s=x.c
u=s
v=t
r=w
o=o==="error"
x=y.p
q=A.a([B.lN,A.b_(r,o?B.a1:B.hy,p,p,96),B.Y,A.f(v,p,p,p,p,B.fJ,B.a5,p),B.O,A.f(u,p,p,p,p,D.caZ,B.a5,p)],x)
if(o)B.e.n(q,A.a([B.ch,new A.ao(A.bE(B.uh,new C.cFe(this),p),p)],x))
return q},
b2p(d){var x,w,v,u,t,s=null,r=d.c
if(r==null)r="Convidado"
x=y.p
w=A.a([A.y(A.a([new A.cl(r,44,d.d,!1,!0,s),B.a3,A.S(A.u(A.a([A.f(r,s,s,s,s,B.kH,s,s),D.ced],x),B.A,B.h,B.i),1),B.a7,D.cx8],x),B.r,s,B.h,B.i,0,s)],x)
if(d.r!=null)B.e.n(w,A.a([B.R,new A.cT(B.b8,s,s,A.az(new A.ao(A.fz(D.cgT,new C.cFc(this,d),A.fo(s,s,B.u,s,s,s,s,s,s,B.z,s,s,B.cn,s,B.al,B.b6,s,s,s,s)),s),36,s),s)],x))
w=A.a([new C.ama(A.u(w,B.C,B.h,B.i),s)],x)
v=d.e
u=v.length
if(u===0)B.e.n(w,A.a([B.br,D.ceR],x))
else for(t=0;t<v.length;v.length===u||(0,A.H)(v),++t)B.e.n(w,this.baW(0,d,v[t]))
return w},
baW(d,e,f){var x,w,v,u,t,s,r,q,p,o=this,n=null,m=o.a5W(0,f),l=o.e.h(0,m),k=f.a==="booking",j=!k&&f.w&&f.x!=="paid",i=l==null
if((i?n:l.b)!=="ok")x=(i?n:l.b)==="already"
else x=!0
if(x){x=l.a
w=x==null?f.z:x}else w=f.z
x=w==null
v=!x
u=i?n:l.b
A:{if("expired"===u){t="A leitura expirou. L\xea o QR outra vez."
break A}if("not_paid"===u){t="Bilhete por pagar: n\xe3o d\xe1 entrada."
break A}if("refunded"===u){t="Bilhete reembolsado: n\xe3o d\xe1 entrada."
break A}if("ok"===u||"already"===u||u==null){t=n
break A}t="N\xe3o foi poss\xedvel registar. Tenta outra vez."
break A}s=!1
if(x)if(!j){i=i||l.b==="error"
s=i}i=A.f(k?"A TUA MARCA\xc7\xc3O":"ENTRADA NO TEU EVENTO",n,n,n,n,B.aA,n,n)
x=y.p
r=A.a([A.f(f.d,n,n,n,n,B.kH,n,n)],x)
q=f.e
if(q!=null)r.push(new A.G(B.jj,A.f(B.bY[A.d4(q)-1]+" "+A.as(q)+" "+B.aJ[A.ah(q)-1],n,n,n,n,B.G,n,n),n))
r.push(B.ag)
if(k){q=A.a([],x)
p=f.f
if(p!=null)q.push(new C.I2("Marca\xe7\xe3o",p,n,n))
p=f.r
if(p!=null)q.push(new C.I2("Pessoas",A.n(p),n,n))
q.push(new C.I2("Chegada",n,v?new C.xb("Registada \xe0s "+C.ddG(w),!0,n):D.aeR,n))
B.e.n(r,q)}else{if(f.x==="paid"){q=f.y
q=new C.xb(q===1?"Pago, 1 pessoa":"Pago, "+q+" pessoas",!0,n)}else q=D.cx9
p=v?new C.xb("Registada \xe0s "+C.ddG(w),!0,n):D.aeR
B.e.n(r,A.a([new C.I2("Bilhete",n,q,n),new C.I2("Entrada",n,p,n)],x))}if(t!=null)r.push(new A.G(B.k9,A.f(t,n,n,n,n,B.kE,n,n),n))
i=A.a([B.br,i,B.am,new C.ama(A.u(r,B.C,B.h,B.i),n)],x)
if(s||k)i.push(B.R)
t=A.a([],x)
if(s){r=o.f
q=r==null?new C.cFa(o,e,f):n
if(r===m)r=B.zU
else r=A.f(k?"Registar chegada":"Registar entrada",n,n,n,n,B.jM,n,n)
t.push(A.S(A.az(new A.ao(A.bE(r,q,n),n),44,n),1))}if(k){x=A.a([],x)
if(s)x.push(B.af)
x.push(A.S(A.az(new A.ao(A.fz(D.ciU,new C.cFb(o),A.fo(n,n,B.u,n,n,n,n,n,n,B.z,n,n,n,n,B.al,B.b6,n,n,n,n)),n),44,n),1))
B.e.n(t,x)}i.push(A.y(t,B.r,n,B.h,B.i,0,n))
return i}}
C.xb.prototype={
t(d){var x=null,w=this.d,v=w?B.e4:B.f2,u=A.V(999)
return A.t(x,A.f(this.c,x,x,x,x,A.aE(x,x,w?B.e6:B.ce,x,x,x,x,x,x,x,x,12,x,x,B.B,x,x,!0,x,x,x,x,x,x,x,x),x,x),B.m,x,x,new A.J(v,x,x,u,x,x,B.x),x,x,x,B.ek,x,x,x)}}
C.wY.prototype={
t(d){var x=this,w=null,v=x.f,u=v?B.lM:A.f(x.c,w,w,w,w,B.fd,w,w)
if(x.e)v=new A.ao(A.fz(u,x.d,A.fo(w,w,B.u,w,w,w,w,w,w,B.z,w,w,w,w,B.al,B.b6,w,w,w,w)),w)
else{v=v?new C.bOm():x.d
v=new A.ao(A.bE(u,v,A.c8(B.P,B.z.cs(0.35),B.u,B.u,w,w,B.al,w,w,w)),w)}return A.az(v,52,1/0)}}
C.Ed.prototype={
R(){return new C.ae5(new A.aK(B.aw,$.ac()))}}
C.ae5.prototype={
q(){this.WA()
var x=this.e
x.U$=$.ac()
x.X$=0
this.a8()},
WA(){var x,w=this,v=w.y
if(v!=null){x=$.M().b
x===$&&A.b()
x=x.ch
x===$&&A.b()
x.yq(v)}w.y=null
v=w.z
if(v!=null)v.aA(0)
v=w.Q
if(v!=null)v.aA(0)},
bjh(d){this.m(new C.bQu(this,d))},
SI(){var x=0,w=A.m(y.H),v,u=this,t,s,r,q
var $async$SI=A.i(function(d,e){if(d===1)return A.j(e,w)
for(;;)switch(x){case 0:if(u.d<50||u.f){x=1
break}u.m(new C.bQn(u))
t=B.f.C(u.e.a.a)
s=u.d
x=3
return A.d(C.cVv(s,t.length===0?null:t),$async$SI)
case 3:r=e
if(u.c==null){x=1
break}u.m(new C.bQo(u))
q=r.b
if(q==null){s=r.a
v=u.boE(s==null?"error":s)
x=1
break}u.m(new C.bQp(u,q))
u.bsE(q)
case 1:return A.k(v,w)}})
return A.l($async$SI,w)},
bsE(d){var x=this
x.WA()
x.y=C.e07(d.a,x.gbeM())
x.z=A.qq(B.hB,new C.bQB(x,d))
x.Q=A.qq(B.vQ,new C.bQC(x,d))},
a6E(d){var x,w=this
if(w.c!=null){x=w.w
x=d===x||x==="paid"}else x=!0
if(x)return
w.m(new C.bQt(w,d))
if(d!=="open"){x=w.z
if(x!=null)x.aA(0)
x=w.Q
if(x!=null)x.aA(0)}},
boE(d){var x,w=null
if(d==="not_onboarded"){x=this.c
x.toString
A.hk(!0,new C.bQz(this),x,y.H)
return}switch(d){case"not_partner":x="S\xf3 os parceiros podem cobrar com QR."
break
case"invalid_amount":x="O valor n\xe3o \xe9 v\xe1lido."
break
default:x="N\xe3o foi poss\xedvel criar a cobran\xe7a. Verifica a liga\xe7\xe3o e tenta outra vez."
break}this.c.T(y.q).f.a2(A.c1(w,w,w,w,w,B.y,w,A.f(x,w,w,w,w,w,w,w),w,B.W,w,w,w,w,w,w,w,w,w,w))},
DS(){var x=0,w=A.m(y.H),v,u=this,t,s
var $async$DS=A.i(function(d,e){if(d===1)return A.j(e,w)
for(;;)switch(x){case 0:s=u.r
if(s==null){x=1
break}x=u.w==="open"?3:4
break
case 3:t=u.c
t.toString
x=5
return A.d(A.hk(!0,new C.bQl(),t,y.x),$async$DS)
case 5:if(e!==!0||u.c==null){x=1
break}x=6
return A.d(C.cUv(s.a),$async$DS)
case 6:if(u.c==null){x=1
break}case 4:u.WA()
u.m(new C.bQm(u))
case 1:return A.k(v,w)}})
return A.l($async$DS,w)},
ard(){this.WA()
this.m(new C.bQs(this))},
an5(){var x,w=this
if(w.r!=null)if(w.w==="open")w.DS()
else w.ard()
else{x=w.c
x.toString
A.ag(x,!1).iI()}},
t(d){var x=this,w=null,v=x.r,u=v==null,t=A.iL(B.e8,!1,x.gb2m(),"Voltar"),s=A.f(u?"Cobrar":"QR para pagar",w,w,w,w,B.fJ,w,w)
return A.az4(u,A.cu(w,B.bt,A.bM(!0,new A.G(K.E2,A.u(A.a([new A.cT(B.b8,w,w,t,w),B.R,s,B.br,A.S(u?x.bb6():x.bjP(v),1)],y.p),B.C,B.h,B.i),w),w,B.a4,!0),!0,w),new C.bQD(x),y.K)},
bb6(){var x,w,v,u,t,s,r,q,p,o=this,n=null,m=o.d,l=m>=50,k=new C.bQq(o),j=$.d8q(),i=y.p
j=A.t(n,A.u(A.a([A.f(l?"Quem paga escolhe como paga quando ler o QR":"M\xednimo 0,50 \u20ac",n,n,n,n,B.G,B.a5,n),B.ag,A.bh(n,n,n,A.f(E.cVX(m),n,n,n,n,D.c6v,n,n),!1,n,n,n,!1,n,!1,n,n,n,n,n,n,n,n,n,!0,n,n,n,n,n,n,n,n,n,n,n,n,n,n,n,n,n,n,n,n,n,n,n,n,n,B.a9,n)],i),B.r,B.h,B.i),B.m,n,n,j,n,n,n,D.aul,n,n,n)
m=A.V(999)
x=A.aO(B.be,B.K,0.5)
m=A.a([j,B.ag,A.t(n,A.y(A.a([D.cet,B.af,A.S(A.ct(n,B.ae,!1,n,!0,B.y,n,A.cw(),o.e,n,n,n,n,n,2,D.aHS,B.a2,!0,n,!0,n,!1,n,B.aF,n,n,n,n,n,n,80,n,1,n,n,!1,"\u2022",n,n,n,n,n,!1,n,n,!1,n,!0,n,B.ar,n,n,n,n,n,n,n,n,n,n,n,B.kF,!0,B.aC,n,B.hX,n,n,n,n),1)],i),B.r,n,B.h,B.i,0,n),B.m,n,n,new A.J(B.u,n,x,m,n,n,B.x),n,44,n,B.cn,n,n,n)],i)
for(j=y.N,w=0;w<4;++w){v=D.bEZ[w]
x=B.e.gI(v)==="1"?16:10
u=A.a([],i)
for(t=A.co(v,0,j),s=J.a9(t.a),r=t.b,t=new A.aN(s,r,A.v(t).i("aN<1>"));t.p();){q=t.c
q=q>=0?new A.R(r+q,s.gB(s)):A.ae(A.bl())
p=A.a([],i)
if(q.a>0)p.push(B.af)
p.push(k.$1(q.b))
B.e.n(u,p)}B.e.n(m,A.a([new A.bC(n,x,n,n),A.y(u,B.r,n,B.h,B.i,0,n)],i))}m=A.S(A.d3(m,n,B.a4,n,!1,!1),1)
j=o.f
return A.u(A.a([m,B.R,new C.wY("Mostrar o QR para pagar",l?o.gan6():n,!1,j,n)],i),B.C,B.h,B.i)},
bjP(d){var x,w,v,u,t,s,r,q,p,o,n,m,l,k,j=this,i=null,h=j.w,g=h==="paid",f=h==="open"
h=d.c.cm(new A.a8(Date.now(),0,!1)).a
x=h<0?0:B.l.aM(h,1e6)
w=""+B.l.aM(x,60)+":"+B.f.aF(B.l.j(B.l.av(x,60)),2,"0")
v=B.f.C(j.e.a.a)
switch(j.w){case"paid":h=j.x
h=new A.R("Pago \xe0s "+C.ddG(h==null?new A.a8(Date.now(),0,!1):h),!0)
break
case"expired":h=D.bUX
break
case"cancelled":h=D.bUO
break
default:h=D.bWn
break}u=h.a
t=i
s=h.b
t=s
r=u
h=new C.bQw()
q=j.c
q.toString
q=A.mB(q,!1).Y(0,$.b8(),y.D).b
p=q==null?i:q.x
q=$.d8q()
o=y.p
n=A.a([],o)
if(p!=null&&B.f.C(p).length!==0)n.push(A.f(B.f.C(p),i,i,i,i,B.kH,B.a5,i))
n.push(new A.G(B.jj,A.f(v.length===0?"Pagamento no balc\xe3o":v,i,i,i,i,B.G,B.a5,i),i))
n.push(B.R)
if(g)n.push(D.c18)
else{m=A.V(16)
l=A.aO(B.be,B.K,0.5)
k=f?1:0.15
n.push(A.t(i,A.dW(A.azt(B.u,A.jn("/pagar/"+d.b),B.tE,B.tF,B.a4,"QR para pagar "+E.cVX(j.d),186),k),B.m,i,i,new A.J(B.u,i,l,m,i,i,B.x),i,i,i,B.cG,i,i,i))}n.push(B.R)
n.push(A.f(E.cVX(j.d),i,i,i,i,B.fJ,i,i))
n.push(B.an)
if(g)m="O dinheiro vai para a tua conta de pagamentos."
else m=f?"Pede ao cliente para ler este QR com a app \xc0 Nossa!":"Este QR j\xe1 n\xe3o funciona."
n.push(A.f(m,i,i,i,i,B.G,B.a5,i))
if(f)B.e.n(n,A.a([B.ag,D.cxa],o))
q=A.t(i,A.u(n,B.r,B.h,B.i),B.m,i,i,q,i,i,i,B.cG,i,i,i)
n=A.bh(i,i,i,h.$2("Estado",new C.xb(r,t,i)),!1,i,i,i,!1,i,!1,i,i,i,i,i,i,i,i,i,!0,i,i,i,i,i,i,i,i,i,i,i,i,i,i,i,i,i,i,i,i,i,i,i,i,i,B.a9,i)
h=A.a([A.S(A.d3(A.a([q,B.aB,n,h.$2("Expira em",A.f(f?w:"\u2014",i,i,i,i,B.bo,i,i))],o),i,B.a4,i,!1,!1),1),B.R],o)
if(f)h.push(new C.wY("Cancelar cobran\xe7a",j.gb2n(),!0,!1,i))
else if(g)B.e.n(h,A.a([new C.wY("Nova cobran\xe7a",j.gbdg(),!1,!1,i),B.ag,new C.wY("Fechar",new C.bQv(j),!0,!1,i)],o))
else h.push(new C.wY("Mostrar outro QR",j.gan6(),!1,j.f,i))
return A.u(h,B.C,B.h,B.i)}}
C.Gl.prototype={
R(){return new C.aie()}}
C.aie.prototype={
ab(){this.am()
this.Jy()},
Jy(){var x=0,w=A.m(y.H),v=this,u
var $async$Jy=A.i(function(d,e){if(d===1)return A.j(e,w)
for(;;)switch(x){case 0:if(v.d!=null)v.m(new C.ctt(v))
x=2
return A.d(C.d0n(v.a.c),$async$Jy)
case 2:u=e
if(v.c!=null)v.m(new C.ctu(v,u))
return A.k(null,w)}})
return A.l($async$Jy,w)},
aWj(d){var x=null,w=d.e,v=w==null?x:B.f.C(w)
if(v==null)v=""
w=v.length===0?"Pagamento no balc\xe3o":v
return new A.oL("",d.c,"pay_request",d.d/100,x,x,new C.ctr(this),!1,new C.cts(d),B.Xv,x,w,C.dZy(),x,x)},
t(d){var x,w,v,u=null,t=this.d,s=t==null
if(!s&&t.a==="ok")return new L.VQ(this.aWj(t),u)
x=s?"Pagar":C.dRj(t.a)
if(s)s=D.aLe
else{s=t.a
w=y.p
v=A.a([A.bX(A.y7(s==="paid"?B.fP:B.mv,3,u,120),u,u),B.R,A.f(C.dRi(s),u,u,u,u,B.jI,B.a5,u),B.bc],w)
if(s==="error")B.e.n(v,A.a([new C.wY("Tentar outra vez",this.gb2o(),!1,!1,u),B.ag,new C.wY("Fechar",new C.ctv(d),!0,!1,u)],w))
else v.push(new C.wY("OK",new C.ctw(d),!1,!1,u))
s=v}return new C.aS8(x,s,u)}}
C.aS8.prototype={
t(d){var x=null,w=A.aG(d,x,y.w).w,v=A.S(A.cU(B.bz,x,B.a2,!1,x,x,x,x,x,x,x,x,x,x,x,x,x,x,x,x,x,new C.cHM(d),x,x,x,x,x,x,!1,B.aS),1),u=y.p,t=A.a([A.bX(A.t(x,x,B.m,x,x,new A.J(F.Ns,x,x,A.V(3),x,x,B.x),x,5,x,x,x,x,40),x,x),B.aB,A.y(A.a([A.S(A.f(this.c,x,x,x,x,B.aP,x,x),1),A.iL(B.ha,!1,new C.cHN(d),"Fechar")],u),B.r,x,B.h,B.i,0,x),B.Y],u)
B.e.n(t,this.d)
return A.i1(!1,B.aO,!0,x,A.u(A.a([v,A.t(x,A.u(t,B.C,B.h,B.I),B.m,x,x,F.Mg,x,x,x,new A.Z(20,10,20,20+w.r.d),x,x,1/0)],u),B.r,B.jw,B.i),B.m,x,0,x,x,x,x,x,B.hi)}}
var z=a.updateTypes(["F<~>()","~()","C(L,ln<GY>)","~(c)","c(c)"])
C.cXR.prototype={
$1(d){return this.a.$1(A.n(d.e.h(0,"status")))},
$S:155}
C.cF8.prototype={
$0(){var x=this.a
return x.f=x.a5W(0,this.b)},
$S:0}
C.cF9.prototype={
$0(){var x=this.a
x.f=null
x.e.k(0,x.a5W(0,this.b),this.c)},
$S:0}
C.cFg.prototype={
$2(d,e){var x,w,v,u=null,t=e.b
if(t==null)return D.c1Y
x=y.p
w=A.a([A.y(A.a([A.iL(B.e8,!1,new C.cFf(d),"Voltar")],x),B.r,u,B.h,B.i,0,u)],x)
v=t.a==="ok"
if(v)B.e.n(w,A.a([B.R,D.con,B.br],x))
else w.push(B.Y)
x=this.a
if(!v)B.e.n(w,x.bjn(t))
else B.e.n(w,x.b2p(t))
return A.d3(w,u,B.Pn,u,!1,!1)},
$S:z+2}
C.cFf.prototype={
$0(){return A.ag(this.a,!1).iI()},
$S:0}
C.cFe.prototype={
$0(){var x=this.a
return x.m(new C.cFd(x))},
$S:0}
C.cFd.prototype={
$0(){var x=this.a
return x.d=x.M_()},
$S:0}
C.cFc.prototype={
$0(){var x=this.a.c
x.toString
return A.aa(x).ad("/u/"+A.n(this.b.r),null,y.X)},
$S:0}
C.cFa.prototype={
$0(){return this.a.SH(this.b,this.c)},
$S:0}
C.cFb.prototype={
$0(){var x=this.a.c
x.toString
return A.aa(x).ad("/cobrar",null,y.X)},
$S:0}
C.bOm.prototype={
$0(){},
$S:0}
C.bQu.prototype={
$0(){var x=this.b,w=this.a,v=w.d
switch(x){case"del":x=B.l.aM(v,10)
break
case"00":x=v*100
break
default:x=v*10+A.ec(x,null)
break}if(x<=999999)w.d=x},
$S:0}
C.bQn.prototype={
$0(){return this.a.f=!0},
$S:0}
C.bQo.prototype={
$0(){return this.a.f=!1},
$S:0}
C.bQp.prototype={
$0(){var x=this.a
x.r=this.b
x.w="open"
x.x=null},
$S:0}
C.bQB.prototype={
$1(d){var x=this.a
if(x.c==null)return
if(x.w==="open"&&!this.b.c.fW(new A.a8(Date.now(),0,!1)))x.a6E("expired")
else x.m(new C.bQA())},
$S:55}
C.bQA.prototype={
$0(){},
$S:0}
C.bQC.prototype={
$1(d){return this.aHy(d)},
aHy(d){var x=0,w=A.m(y.H),v,u=this,t,s
var $async$$1=A.i(function(e,f){if(e===1)return A.j(f,w)
for(;;)switch(x){case 0:s=u.a
if(s.w!=="open"){x=1
break}x=3
return A.d(C.ao9(A.U(["action","sync","id",u.b.a],y.N,y.z)),$async$$1)
case 3:t=f
if(s.c!=null&&J.p(J.h(t,"state"),"paid"))s.a6E("paid")
case 1:return A.k(v,w)}})
return A.l($async$$1,w)},
$S:340}
C.bQt.prototype={
$0(){var x=this.a,w=this.b
x.w=w
if(w==="paid")x.x=new A.a8(Date.now(),0,!1)},
$S:0}
C.bQz.prototype={
$1(d){var x=null
return new A.fb(D.ceK,D.cis,A.a([new A.ao(A.cY(B.nx,x,x,new C.bQx(d),x,x),x),new A.ao(A.bE(D.cg1,new C.bQy(this.a,d),x),x)],y.p),x)},
$S:21}
C.bQx.prototype={
$0(){return A.ag(this.a,!1).bb()},
$S:0}
C.bQy.prototype={
$0(){A.ag(this.b,!1).bb()
var x=this.a.c
x.toString
A.aa(x).ad("/partner-payments/setup",null,y.X)},
$S:0}
C.bQl.prototype={
$1(d){var x=null
return new A.fb(D.ci4,D.cho,A.a([new A.ao(A.cY(D.cir,x,x,new C.bQj(d),x,x),x),new A.ao(A.bE(D.cfY,new C.bQk(d),x),x)],y.p),x)},
$S:21}
C.bQj.prototype={
$0(){return A.ag(this.a,!1).ae(!1)},
$S:0}
C.bQk.prototype={
$0(){return A.ag(this.a,!1).ae(!0)},
$S:0}
C.bQm.prototype={
$0(){return this.a.r=null},
$S:0}
C.bQs.prototype={
$0(){var x=this.a
x.r=null
x.d=0
x.e.ij(0,B.iV)},
$S:0}
C.bQD.prototype={
$2(d,e){if(!d)this.a.an5()},
$S:139}
C.bQq.prototype={
$1(d){var x=null,w=d==="del",v=w?"Apagar":d,u=A.V(16),t=A.V(16)
return A.S(A.bh(x,!0,x,A.i1(!1,B.aO,!0,x,A.fH(!1,t,!0,A.az(A.bX(w?D.aGH:A.f(d,x,x,x,x,B.nv,x,x),x,x),60,x),x,!0,x,x,x,x,x,x,x,x,new C.bQr(this.a,d),x,x,x,x,x,x,x),B.m,B.u,0,x,x,new A.fQ(u,D.LX),x,x,B.ds),!1,x,x,x,!0,x,!1,x,x,x,x,x,x,x,x,v,x,x,x,x,x,x,x,x,x,x,x,x,x,x,x,x,x,x,x,x,x,x,x,x,x,x,B.a9,x),1)},
$S:133}
C.bQr.prototype={
$0(){return this.a.bjh(this.b)},
$S:0}
C.bQw.prototype={
$2(d,e){var x=null
return A.t(x,A.y(A.a([A.S(A.f(d,x,x,x,x,B.c0,x,x),1),e],y.p),B.r,x,B.h,B.i,0,x),B.m,x,x,D.Mb,x,x,x,B.bX,x,x,x)},
$S:1394}
C.bQv.prototype={
$0(){var x=this.a.c
x.toString
return A.ag(x,!1).iI()},
$S:0}
C.ctt.prototype={
$0(){return this.a.d=null},
$S:0}
C.ctu.prototype={
$0(){return this.a.d=this.b},
$S:0}
C.ctr.prototype={
$3$paymentMethodId$phone(d,e,f){return this.aHR(d,e,f)},
$1(d){return this.$3$paymentMethodId$phone(d,null,null)},
$2$phone(d,e){return this.$3$paymentMethodId$phone(d,null,e)},
$2$paymentMethodId(d,e){return this.$3$paymentMethodId$phone(d,e,null)},
aHR(d,e,f){var x=0,w=A.m(y.m),v,u=this,t,s,r
var $async$$3$paymentMethodId$phone=A.i(function(g,h){if(g===1)return A.j(h,w)
for(;;)switch(x){case 0:x=3
return A.d(C.ao9(A.U(["action","intent","code",u.a.a.c,"method",d.c],y.N,y.z)),$async$$3$paymentMethodId$phone)
case 3:s=h
r=J.a6(s)
if(J.p(r.h(s,"state"),"paid"))throw A.q(D.alM)
t=r.h(s,"error")
if(t!=null)throw A.q(A.b3w(A.n(t)))
v=A.d0o(s)
x=1
break
case 1:return A.k(v,w)}})
return A.l($async$$3$paymentMethodId$phone,w)},
$S:150}
C.cts.prototype={
$0(){var x=0,w=A.m(y.k),v,u=this,t,s,r,q
var $async$$0=A.i(function(d,e){if(d===1)return A.j(e,w)
for(;;)switch(x){case 0:t=u.a.b
if(t==null){v=B.pO
x=1
break}s=A
r=J
q=J
x=3
return A.d(C.ao9(A.U(["action","sync","id",t],y.N,y.z)),$async$$0)
case 3:v=new s.R(r.p(q.h(e,"state"),"paid")?"paid":"open",null)
x=1
break
case 1:return A.k(v,w)}})
return A.l($async$$0,w)},
$S:1395}
C.ctv.prototype={
$0(){return A.hS(this.a,!0)},
$S:0}
C.ctw.prototype={
$0(){return A.hS(this.a,!0)},
$S:0}
C.cHM.prototype={
$0(){return A.hS(this.a,!0)},
$S:0}
C.cHN.prototype={
$0(){return A.hS(this.a,!0)},
$S:0};(function installTearOffs(){var x=a._static_1,w=a._instance_0u,v=a._instance_1u
x(C,"dZy","dRh",4)
var u
w(u=C.ae5.prototype,"gan6","SI",0)
v(u,"gbeM","a6E",3)
w(u,"gb2n","DS",0)
w(u,"gbdg","ard",1)
w(u,"gb2m","an5",1)
w(C.aie.prototype,"gb2o","Jy",0)})();(function inheritance(){var x=a.inheritMany
x(A.Q,[C.ays,C.a7X,C.aBd,C.GY])
x(A.bn,[C.cXR,C.bQB,C.bQC,C.bQz,C.bQl,C.bQq,C.ctr])
x(A.C,[C.ama,C.I2,C.xb,C.wY,C.aS8])
x(A.I,[C.GZ,C.Ed,C.Gl])
x(A.a_,[C.aRu,C.ae5,C.aie])
x(A.bL,[C.cF8,C.cF9,C.cFf,C.cFe,C.cFd,C.cFc,C.cFa,C.cFb,C.bOm,C.bQu,C.bQn,C.bQo,C.bQp,C.bQA,C.bQt,C.bQx,C.bQy,C.bQj,C.bQk,C.bQm,C.bQs,C.bQr,C.bQv,C.ctt,C.ctu,C.cts,C.ctv,C.ctw,C.cHM,C.cHN])
x(A.cd,[C.cFg,C.bQD,C.bQw])})()
A.bo(b.typeUniverse,JSON.parse('{"ama":{"C":[],"e":[]},"I2":{"C":[],"e":[]},"GZ":{"I":[],"e":[]},"aRu":{"a_":["GZ"]},"xb":{"C":[],"e":[]},"wY":{"C":[],"e":[]},"Ed":{"I":[],"e":[]},"ae5":{"a_":["Ed"]},"Gl":{"I":[],"e":[]},"aie":{"a_":["Gl"]},"aS8":{"C":[],"e":[]}}'))
var y=(function rtii(){var x=A.A
return{D:x("cF"),E:x("o<aBd>"),s:x("o<c>"),p:x("o<e>"),P:x("a4<c,@>"),f:x("a4<@,@>"),w:x("dq"),K:x("Q"),y:x("a7X"),m:x("oM"),k:x("+(c,bt)"),R:x("+at,result(a8?,c)"),u:x("+error,request(c?,ays?)"),A:x("GY"),N:x("c"),v:x("aS<GY>"),q:x("dd"),x:x("B"),z:x("@"),g:x("r<@>?"),X:x("Q?"),H:x("~")}})();(function constants(){var x=a.makeConstList
D.LX=new A.ba(B.be,0.5,B.K,-1)
D.ahx=new A.dv(D.LX,B.aa,B.aa,B.aa)
D.Mb=new A.J(null,null,D.ahx,null,null,null,B.x)
D.alM=new A.Ei("invalid_state")
D.aul=new A.Z(14,18,14,18)
D.aEr=new A.b4(57483,"HeroiconsSolid",null,!1)
D.aGH=new A.aV(D.aEr,22,B.z,null,null,null)
D.aHS=new A.dD(null,null,null,null,null,null,null,null,null,null,"2 gin t\xf3nico (opcional)",null,null,null,null,null,!0,!0,!1,null,null,null,null,null,null,null,null,!0,null,null,null,null,null,null,null,null,null,null,null,null,"",null,null,!1,null,null,null,null,B.aK,null,null,B.aK,B.aK,!0,null,null,null,null)
D.c1C=new A.lf(40,40,20,B.u,0,null)
D.c1v=new A.lf(null,32,12,B.u,1,null)
D.aC9=new A.b3(1,B.ad,D.c1v,null)
D.bzo=x([D.c1C,B.a3,D.aC9],y.p)
D.bYt=new A.kK(B.bB,B.h,B.i,B.r,null,B.bW,null,0,D.bzo,null)
D.c1w=new A.lf(null,120,22,B.u,1,null)
D.c1B=new A.lf(null,56,22,B.u,2,null)
D.c1E=new A.lf(null,52,26,B.u,2,null)
D.aLe=x([D.bYt,B.br,D.c1w,B.R,D.c1B,B.Y,D.c1E],y.p)
D.bAd=x(["1","2","3"],y.s)
D.byW=x(["4","5","6"],y.s)
D.bwE=x(["7","8","9"],y.s)
D.b9x=x(["00","0","del"],y.s)
D.bEZ=x([D.bAd,D.byW,D.bwE,D.b9x],A.A("o<r<c>>"))
D.a3X=new C.a7X("error",null,"",0,null)
D.bUO=new A.R("Cancelado",!1)
D.bUX=new A.R("Expirou",!1)
D.bWn=new A.R("\xc0 espera\u2026",!1)
D.bWY=new A.bU(I.lm,"QR inv\xe1lido","Este c\xf3digo n\xe3o \xe9 um QR da \xc0 Nossa! v\xe1lido.")
D.bXn=new A.bU(B.hH,"QR expirado","Este QR j\xe1 mudou. Pede para mostrar o QR outra vez e l\xea de novo.")
D.bXC=new A.bU(B.oQ,"\xc9 o teu QR","Este \xe9 o teu pr\xf3prio QR.")
D.bXF=new A.bU(B.Fe,"N\xe3o foi poss\xedvel ler","Verifica a liga\xe7\xe3o e tenta outra vez.")
D.bCb=x([],y.E)
D.IF=new C.GY("error",null,null,null,D.bCb,"entry",null)
D.awF=new A.n5(B.fP,150,3,null,null)
D.aln=new A.e8(B.E,null,null,D.awF,null)
D.c18=new A.bC(null,214,D.aln,null)
D.c1Y=new A.zd(!1,3,null)
D.c6v=new A.O(!0,B.z,null,null,null,null,44,B.B,null,-0.5,null,null,1.1,null,null,null,null,null,null,null,null,null,null,null,null,null)
D.caZ=new A.O(!0,B.z,null,null,null,null,16,null,null,null,null,null,1.4,null,null,null,null,null,null,null,null,null,null,null,null,null)
D.ced=new A.z("Leste o QR agora",null,B.G,null,null,null,null,null,null,null)
D.cet=new A.z("O qu\xea",null,B.G,null,null,null,null,null,null,null)
D.ceK=new A.z("Ativa os pagamentos",null,null,null,null,null,null,null,null,null)
D.ceR=new A.z("Esta pessoa n\xe3o tem marca\xe7\xf5es contigo nem entradas em eventos que organizas.",null,B.iY,null,null,null,null,null,null,null)
D.cfY=new A.z("Cancelar cobran\xe7a",null,null,null,null,null,null,null,null,null)
D.cg1=new A.z("Ativar pagamentos",null,null,null,null,null,null,null,null,null)
D.cgT=new A.z("Ver perfil",null,B.q8,null,null,null,null,null,null,null)
D.cho=new A.z("O QR deixa de funcionar e o cliente j\xe1 n\xe3o consegue pagar com ele.",null,null,null,null,null,null,null,null,null)
D.ci4=new A.z("Cancelar a cobran\xe7a?",null,null,null,null,null,null,null,null,null)
D.cir=new A.z("Continuar \xe0 espera",null,null,null,null,null,null,null,null,null)
D.cis=new A.z("Para cobrar com QR tens de ativar os pagamentos na app (Stripe). \xc9 para l\xe1 que vai o dinheiro que recebes.",null,null,null,null,null,null,null,null,null)
D.ciU=new A.z("Cobrar",null,B.jM,null,null,null,null,null,null,null)
D.con=new A.z("Quem \xe9",null,B.fJ,null,null,null,null,null,null,null)
D.cx8=new C.xb("Verificado",!0,null)
D.aeR=new C.xb("Por registar",!1,null)
D.cx9=new C.xb("Sem bilhete pago",!1,null)
D.cxa=new C.xb("Uso \xfanico, s\xf3 uma pessoa pode pagar",!0,null)})();(function lazyInitializers(){var x=a.lazyFinal
x($,"e9C","d8q",()=>{var w=A.V(16)
return A.dDL(A.aO(B.be,B.K,0.5),w,null,B.u,null,null,B.x)})})()};
(a=>{a["b95o/KbHG5r8RXvmLnoVWA3aGYs="]=a.current})($__dart_deferred_initializers__);