((a,b)=>{a[b]=a[b]||{}})(self,"$__dart_deferred_initializers__")
$__dart_deferred_initializers__.current=function(a,b,c,$){var J,A,B,F,G,H,I,K,L,C={
ddt(d){return B.bY[A.d4(d)-1]+" "+A.as(d)+" "+B.aJ[A.ah(d)-1]},
ddH(d){return B.f.aF(B.l.j(A.f1(d)),2,"0")+":"+B.f.aF(B.l.j(A.eW(d)),2,"0")},
dHB(d,e){return new C.L5(e,d,null)},
Jl:function Jl(d,e,f,g,h,i,j){var _=this
_.a=d
_.b=e
_.c=f
_.d=g
_.e=h
_.f=i
_.r=j},
cYm:function cYm(){},
L5:function L5(d,e,f){this.e=d
this.f=e
this.a=f},
bdq:function bdq(d){this.a=d},
bdr:function bdr(d){this.a=d},
bdt:function bdt(){},
bds:function bds(d,e,f,g,h,i,j,k,l,m,n,o){var _=this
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
_.z=n
_.Q=o},
bdk:function bdk(){},
bdl:function bdl(d,e){this.a=d
this.b=e},
bdm:function bdm(d,e){this.a=d
this.b=e},
bdn:function bdn(d,e){this.a=d
this.b=e},
bdo:function bdo(d,e){this.a=d
this.b=e},
bdp:function bdp(d,e,f,g){var _=this
_.a=d
_.b=e
_.c=f
_.d=g},
bdj:function bdj(d,e,f,g){var _=this
_.a=d
_.b=e
_.c=f
_.d=g},
YA:function YA(d,e,f,g,h){var _=this
_.c=d
_.d=e
_.e=f
_.f=g
_.a=h},
bPl:function bPl(d){this.a=d},
bPm:function bPm(d){this.a=d},
Dl:function Dl(d,e,f,g){var _=this
_.c=d
_.d=e
_.e=f
_.a=g},
ZB:function ZB(d,e,f,g){var _=this
_.c=d
_.d=e
_.e=f
_.a=g}},D,E
J=c[1]
A=c[0]
B=c[2]
F=c[247]
G=c[197]
H=c[348]
I=c[130]
K=c[347]
L=c[257]
C=a.updateHolder(c[60],C)
D=c[346]
E=c[227]
C.Jl.prototype={
gadw(){var x=this.f
return x!=null&&new A.a8(Date.now(),0,!1).fW(x)}}
C.L5.prototype={
b3(d,e){var x,w,v,u,t,s,r,q,p,o,n,m,l,k=this,j=null,i=e.E($.tl().$1(k.e),y.x)
i=i.gu(i)
if(i==null)i=B.kn
x=A.dx(J.di(i,new C.bdq(k)))
i=k.f
w=e.E($.dh0().$1(i),y.w)
v=w.gu(w)
w=x==null
if(w)u=j
else{t=e.E($.qV().$1(x.b),y.D)
u=t.gu(t)}t=e.E($.kw(),y.m)
t=t.gu(t)
if(t==null)t=B.km
s=A.dx(J.di(t,new C.bdr(k)))
i=e.E($.dh_().$1(i),y.t)
r=i.gu(i)
if(r==null)r=E.yn
q=s==null?j:A.fD(B.e.gI(s.b.split(" ")))
if(w)p=j
else{i=x.r
p=i==null?j:i.c1()}i=p==null
if(!i)o=A.f1(p)!==0||A.eW(p)!==0
else o=!1
if(i)n=""
else{i=C.ddt(p)
n=i+(o?" "+C.ddH(p):"")}i=v==null?j:v.b
m=(i==null?0:i)>0
l=A.a([E.a8o,D.bUH,new A.R("Pago",m),new A.R("Confirmado",m)],y.L)
i=u==null?j:B.e.gI(u.e.split(", "))
return A.cu(j,B.bt,A.aac(new C.bds(k,u,x,n,s,q,m,v,l,r,new A.a2(A.a([i==null?"":i],y.s),new C.bdt(),y.U).a_(0,", "),e),j),!0,j)},
E4(d,e,f){return this.aXK(d,e,f)},
aXK(d,e,a0){var x=0,w=A.m(y.H),v,u=2,t=[],s=this,r,q,p,o,n,m,l,k,j,i,h,g,f
var $async$E4=A.i(function(a1,a2){if(a1===1){t.push(a2)
x=u}for(;;)switch(x){case 0:if(!a0.gadw()){p=a0.e
o=p!=null&&new A.a8(Date.now(),0,!1).eo(p)}else o=!1
if(o)n=0
else{p=a0.gadw()?1:0.2
n=(a0.b-a0.c)*p}m=a0.b
x=3
return A.d(A.bx(null,new C.bdj(a0,n,o?m:B.j.a7(m-a0.c-n,0,1/0),o),!1,d,!0,!1,null,y.y),$async$E4)
case 3:if(a2!==!0||d.e==null){x=1
break}r=d.T(y.q).f
q=A.aa(d)
u=5
p=$.M()
l=p.b
l===$&&A.b()
k=s.f
j=y.N
i=y.z
x=8
return A.d(l.az("cancel_my_share",A.U(["p_booking_id",k],j,i),i),$async$E4)
case 8:u=10
p=p.b.ax
p===$&&A.b()
x=13
return A.d(p.eX("refund-cancelled-booking",A.U(["booking_id",k,"share",!0],j,y.K)),$async$E4)
case 13:u=5
x=12
break
case 10:u=9
g=t.pop()
x=12
break
case 9:x=5
break
case 12:e.a9($.tl().$1(s.e))
e.a9($.dh0().$1(k))
r.a2(D.c3E)
q.bb()
u=2
x=7
break
case 5:u=4
f=t.pop()
r.a2(D.c3s)
x=7
break
case 4:x=2
break
case 7:case 1:return A.k(v,w)
case 2:return A.j(t.at(-1),w)}})
return A.l($async$E4,w)}}
C.YA.prototype={
t(d){var x,w=this,v=null,u=w.e,t=A.f("Recebes "+A.ar(u,!0)+" de volta. Os outros v\xe3o na mesma.",v,v,v,v,B.G,v,v),s=A.V(6),r=y.p,q=A.a([new C.Dl("Pago",A.ar(w.c,!0),!1,v)],r),p=!w.f
if(p){x=u<=0?"Para o restaurante (a menos de 24 h)":"Para o restaurante (20 %)"
q.push(new C.Dl(x,A.ar(w.d,!0),!1,v))}if(p)q.push(D.cwd)
q.push(new C.Dl("Recebes de volta",A.ar(u,!0),!0,v))
return new A.G(F.l7,A.u(A.a([D.ch9,B.an,t,B.Y,A.t(v,A.u(q,B.r,B.h,B.i),B.m,v,v,new A.J(B.ab,v,v,s,v,v,B.x),v,v,v,L.vV,v,v,v),B.bc,A.y(A.a([A.S(new A.ao(A.fz(K.K9,new C.bPl(d),A.fo(v,v,v,v,v,v,v,v,v,v,v,B.cD,v,v,v,v,v,v,v,v)),v),1),B.af,A.S(new A.ao(A.bE(B.dg,new C.bPm(d),A.c8(B.fo,v,v,v,B.cD,v,v,v,v,v)),v),1)],r),B.r,v,B.h,B.i,0,v)],r),B.C,B.h,B.I),v)}}
C.Dl.prototype={
t(d){var x=null,w=this.e?x:B.di
return A.t(x,A.y(A.a([A.S(A.f(this.c,x,x,x,x,B.G,x,x),1),A.f(this.d,x,x,x,x,B.bo,x,x)],y.p),B.r,x,B.h,B.i,0,x),B.m,x,B.nR,new A.J(x,x,w,x,x,x,B.x),x,x,x,x,x,x,x)}}
C.ZB.prototype={
t(d){var x=null,w=y.p
return A.aq(A.t(x,A.y(A.a([A.S(A.u(A.a([A.f(this.c,x,x,x,x,B.Q,x,x),A.f(this.d,x,x,x,x,B.G,x,x)],w),B.A,B.h,B.I),1),B.oX],w),B.r,x,B.h,B.i,0,x),B.m,x,B.co,B.cZ,x,x,x,x,x,x,x),this.e,x)}}
var z=a.updateTypes(["F<Jl?>(ak,c)","YA(L)"])
C.cYm.prototype={
$2(d,e){return this.aJd(d,e)},
aJd(d,e){var x=0,w=A.m(y.J),v,u=2,t=[],s,r,q,p,o,n,m,l,k,j,i
var $async$$2=A.i(function(f,g){if(f===1){t.push(g)
x=u}for(;;)switch(x){case 0:u=4
p=$.M().b
p===$&&A.b()
o=y.z
x=7
return A.d(p.az("my_booking_share",A.U(["p_booking_id",e],y.N,o),o),$async$$2)
case 7:s=g
p=y.f
if(!p.b(s)){v=null
x=1
break}r=A.a([],y.C)
o=y.g.a(J.h(s,"lines"))
p=J.b9(o==null?B.ak:o,p)
o=A.v(p)
p=new A.ab(p,p.gA(p),o.i("ab<X.E>"))
o=o.i("X.E")
while(p.p()){n=p.d
q=n==null?o.a(n):n
n=A.x(J.h(q,"label"))
if(n==null)n="Menu"
m=A.ay(J.h(q,"amount"))
if(m==null)m=null
if(m==null)m=0
J.b2(r,new A.R(n,m))}p=A.ay(J.h(s,"paid"))
if(p==null)p=null
if(p==null)p=0
o=A.ay(J.h(s,"service_fee"))
if(o==null)o=null
if(o==null)o=0
n=A.x(J.h(s,"paid_at"))
n=A.cn(n==null?"":n)
n=n==null?null:n.c1()
m=A.x(J.h(s,"full_refund_until"))
m=A.cn(m==null?"":m)
m=m==null?null:m.c1()
l=A.x(J.h(s,"no_refund_from"))
l=A.cn(l==null?"":l)
l=l==null?null:l.c1()
k=J.p(J.h(s,"can_cancel"),!0)
v=new C.Jl(r,p,o,n,m,l,k)
x=1
break
u=2
x=6
break
case 4:u=3
i=t.pop()
v=null
x=1
break
x=6
break
case 3:x=2
break
case 6:case 1:return A.k(v,w)
case 2:return A.j(t.at(-1),w)}})
return A.l($async$$2,w)},
$S:z+0}
C.bdq.prototype={
$1(d){return d.a===this.a.f},
$S:87}
C.bdr.prototype={
$1(d){return d.a===this.a.e},
$S:125}
C.bdt.prototype={
$1(d){return d.length!==0},
$S:7}
C.bds.prototype={
$2(a6,a7){var x,w,v,u,t,s,r,q,p,o,n,m,l,k,j,i,h,g,f,e,d,a0=this,a1=null,a2=A.aG(a6,B.aH,y.l).w,a3=A.V(6),a4=A.V(6),a5=a0.b
a3=A.t(a1,A.eT(a4,a5==null?B.vC:new G.ui(a5,16,a1)),B.m,a1,a1,new A.J(a1,a1,a1,a3,B.dT,a1,B.x),a1,52,a1,a1,a1,a1,52)
a4=a0.c
a5=a4==null
x=a5?a1:a4.c
x=A.f(A.fD(x==null?"":x),1,B.N,a1,a1,B.Q,a1,a1)
w=y.s
v=A.a([a0.d],w)
u=a5?a1:a4.ax
if((u==null?1:u)>1){u=a4.ax
u.toString
v.push("vais com mais "+(u-1))}u=y.p
v=A.y(A.a([a3,B.a3,A.S(A.u(A.a([x,A.f(new A.a2(v,new C.bdk(),y.U).a_(0,", "),a1,a1,a1,a1,B.G,a1,a1)],u),B.A,B.h,B.i),1)],u),B.r,a1,B.h,B.i,0,a1)
x=A.a([],w)
a3=a0.e
t=a3!=null
if(t)x.push(A.fD(a3.gcn()))
a3=a0.f
s=a3==null
r=!s
if(r)x.push("da "+a3)
x=A.pZ("A tua reserva",B.e.a_(x,", "))
q=a0.r
p=q?B.cu:B.kZ
o=A.V(4)
n=q?"Paga":"Por pagar"
p=A.a([A.t(a1,A.f(n,a1,a1,a1,a1,A.aE(a1,a1,q?B.dM:B.i3,a1,a1,a1,a1,a1,a1,a1,a1,12,a1,a1,B.B,a1,a1,!0,a1,a1,a1,a1,a1,a1,a1,a1),a1,a1),B.m,a1,a1,new A.J(p,a1,a1,o,a1,a1,B.x),a1,a1,a1,B.la,a1,a1,a1)],u)
q=a0.w
o=q==null
if((o?a1:q.d)!=null){n=q.d
n.toString
B.e.n(p,A.a([B.a7,A.f("Pagaste a "+A.as(n)+" "+B.aJ[A.ah(n)-1],a1,a1,a1,a1,B.G,a1,a1)],u))}p=A.y(p,B.r,a1,B.h,B.i,0,a1)
n=A.a([],u)
for(m=A.co(a0.x,0,y.I),l=J.a9(m.a),k=m.b,m=new A.aN(l,k,A.v(m).i("aN<1>"));m.p();){j=m.c
j=j>=0?new A.R(k+j,l.gB(l)):A.ae(A.bl())
i=j.b
h=i.b
g=A.a([],u)
if(j.a>0)g.push(B.b1)
j=h?B.P:B.bM
f=new A.aY(2,2)
f=A.t(a1,a1,B.m,a1,a1,new A.J(j,a1,a1,new A.ca(f,f,f,f),a1,a1,B.x),a1,4,a1,a1,a1,a1,a1)
j=h?B.dM:B.a1
g.push(new A.b3(1,B.ad,A.u(A.a([f,B.av,A.f(i.a,a1,a1,a1,a1,new A.O(!0,j,a1,a1,a1,a1,11,B.B,a1,a1,a1,a1,a1,a1,a1,a1,a1,a1,a1,a1,a1,a1,a1,a1,a1,a1),a1,a1)],u),B.A,B.h,B.i),a1))
B.e.n(n,g)}x=A.a([B.dr,v,x,B.aB,p,B.R,A.y(n,B.r,a1,B.h,B.i,0,a1),new A.G(E.mq,A.f("A tua parte".toUpperCase(),a1,a1,a1,a1,B.aA,a1,a1),a1)],u)
v=o?a1:q.a
if(v==null)v=D.bCr
p=v.length
e=0
for(;e<v.length;v.length===p||(0,A.H)(v),++e){n=v[e]
x.push(new C.Dl(n.a,A.ar(n.b,!0),!1,a1))}v=o?a1:q.b
x.push(new C.Dl("Pagaste",A.ar(v==null?0:v,!0),!0,a1))
v=o?a1:q.c
if((v==null?0:v)>0)x.push(new A.iG("Inclui "+A.ar(q.c,!0)+" de taxa de servi\xe7o.",8,a1))
for(v=a0.y,p=J.bP(v),n=p.gW(v);n.p();){d=n.gB(n)
B.e.n(x,A.a([B.R,new A.fV("Ver o comprovativo"+(p.gA(v)>1?", "+I.deU(d.a[3]).toLowerCase():""),new C.bdl(a6,d),!0,a1)],u))}x.push(new A.G(E.mq,A.f("Mais".toUpperCase(),a1,a1,a1,a1,B.aA,a1,a1),a1))
if(!a5){a5=a4.w
a5=a5==null?"Ver o menu":"Trocas at\xe9 "+C.ddt(a5.c1())+" "+C.ddH(a5.c1())
x.push(new C.ZB("O teu menu",a5,new C.bdm(a0.a,a6),a1))}if(t)x.push(new C.ZB("Mensagem","Falar com "+(s?"os anfitri\xf5es":a3),new C.bdn(a0.a,a6),a1))
a5=a0.z
if(a5.length!==0)x.push(new C.ZB("Como chegar",a5,new C.bdo(a4,a5),a1))
a4=o?a1:q.r
if(a4===!0){a4=A.fz(D.chz,new C.bdp(a0.a,a6,a0.Q,q),A.fo(a1,a1,a1,a1,a1,a1,a1,a1,a1,B.fo,a1,B.q_,a1,a1,B.al,H.C5,a1,a1,B.jM,a1))
a5=A.a([],w)
if(q.gadw())a5.push("A menos de 24 h do jantar j\xe1 n\xe3o h\xe1 reembolso.")
else{w=A.a([],w)
v=q.e
if(v!=null&&new A.a8(Date.now(),0,!1).eo(v))w.push("Tudo de volta at\xe9 "+C.ddt(v)+" "+C.ddH(v)+" (48 h depois de pagar).")
w.push("Depois, 20 % ficam para o restaurante; a menos de 24 h do jantar j\xe1 n\xe3o h\xe1 reembolso.")
B.e.n(a5,w)}if(r)a5.push("A "+a3+" e os outros v\xe3o na mesma.")
else a5.push("Os outros v\xe3o na mesma.")
B.e.n(x,A.a([B.ch,new A.ao(a4,a1),B.O,A.f(B.e.a_(a5," "),a1,a1,a1,a1,B.G,B.a5,a1)],u))}return A.d3(x,a7,new A.Z(20,a2.r.b+12,20,60),a1,!1,!1)},
$S:162}
C.bdk.prototype={
$1(d){return d.length!==0},
$S:7}
C.bdl.prototype={
$0(){var x=this.b.a[1]
return A.aa(this.a).ad("/comprovativo/"+x,null,y.X)},
$S:0}
C.bdm.prototype={
$0(){return A.aa(this.b).ad("/guest-home/"+this.a.e,null,y.X)},
$S:0}
C.bdn.prototype={
$0(){return A.aa(this.b).ad("/guest-home/"+this.a.e,null,y.X)},
$S:0}
C.bdo.prototype={
$0(){var x=this.a
x=x==null?null:x.c
return A.mi(A.dR("https://www.google.com/maps/search/?api=1&query="+A.jk(2,(x==null?"":x)+" "+this.b,B.ba,!1),0,null),B.hb,null)},
$S:0}
C.bdp.prototype={
$0(){var x=this,w=x.d
w.toString
return x.a.E4(x.b,x.c,w)},
$S:0}
C.bdj.prototype={
$1(d){var x=this
return new C.YA(x.a.b,x.b,x.c,x.d,null)},
$S:z+1}
C.bPl.prototype={
$0(){return A.ag(this.a,!1).ae(!1)},
$S:0}
C.bPm.prototype={
$0(){return A.ag(this.a,!1).ae(!0)},
$S:0};(function inheritance(){var x=a.inherit,w=a.inheritMany
x(C.Jl,A.Q)
w(A.cd,[C.cYm,C.bds])
x(C.L5,A.ep)
w(A.bn,[C.bdq,C.bdr,C.bdt,C.bdk,C.bdj])
w(A.bL,[C.bdl,C.bdm,C.bdn,C.bdo,C.bdp,C.bPl,C.bPm])
w(A.C,[C.YA,C.Dl,C.ZB])})()
A.bo(b.typeUniverse,JSON.parse('{"YA":{"C":[],"e":[]},"L5":{"I":[],"e":[]},"Dl":{"C":[],"e":[]},"ZB":{"C":[],"e":[]}}'))
var y=(function rtii(){var x=A.A
return{x:x("ap<r<ov>>"),m:x("ap<r<h4>>"),t:x("ap<r<+amount,id,paidAt,type(T,c,a8?,c)>>"),w:x("ap<Jl?>"),D:x("ap<du?>"),L:x("o<+(c,B)>"),C:x("o<+(c,T)>"),s:x("o<c>"),p:x("o<e>"),f:x("a4<@,@>"),l:x("dq"),K:x("Q"),I:x("+(c,B)"),N:x("c"),U:x("a2<c>"),q:x("dd"),y:x("B"),z:x("@"),J:x("Jl?"),g:x("r<@>?"),X:x("Q?"),H:x("~")}})();(function constants(){var x=a.makeConstList
D.bCr=x([],y.C)
D.bUH=new A.R("Aceite",!0)
D.cou=new A.z("N\xe3o foi poss\xedvel cancelar. Tenta outra vez ou fala com a equipa.",null,null,null,null,null,null,null,null,null)
D.c3s=new A.bJ(D.cou,null,null,null,null,null,null,null,null,null,null,null,null,B.W,!1,null,null,null,B.y,null)
D.cki=new A.z("Cancelaste a tua parte.",null,null,null,null,null,null,null,null,null)
D.c3E=new A.bJ(D.cki,null,null,null,null,null,null,null,null,null,null,null,null,B.W,!1,null,null,null,B.y,null)
D.ch9=new A.z("Cancelar a tua parte?",null,B.aP,null,null,null,null,null,null,null)
D.chz=new A.z("Cancelar a minha parte",null,null,null,null,null,null,null,null,null)
D.cwd=new C.Dl("Taxa de servi\xe7o","N\xe3o volta",!1,null)})();(function lazyInitializers(){var x=a.lazyFinal
x($,"edv","dh0",()=>B.bh.eh(0,new C.cYm(),y.J,y.N))})()};
(a=>{a["VKu0vrI/IYvtzwqwNRdX5UJNJX4="]=a.current})($__dart_deferred_initializers__);