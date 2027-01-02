((a,b)=>{a[b]=a[b]||{}})(self,"$__dart_deferred_initializers__")
$__dart_deferred_initializers__.current=function(a,b,c,$){var J,B,C,E,A={
dKc(d){return new A.G1(d,null)},
dqu(d){var x
switch(d.a){case 0:x="Recebidos"
break
case 1:x="Confirmados"
break
case 2:x="Conclu\xeddos"
break
default:x=null}return x},
dqt(d,e){var x
switch(e.a){case 0:x=d.y
return x===C.hv||x===C.jW
case 1:x=d.y
return x===C.hw||x===C.e2
case 2:return d.y===C.f0}},
HV:function HV(d,e){this.a=d
this.b=e},
cSw:function cSw(){},
G1:function G1(d,e){this.d=d
this.a=e},
ahT:function ahT(){var _=this
_.d=_.w=$
_.c=_.a=null},
cm1:function cm1(d,e,f){this.a=d
this.b=e
this.c=f},
clV:function clV(d){this.a=d},
clW:function clW(d,e,f){this.a=d
this.b=e
this.c=f},
clX:function clX(){},
clY:function clY(){},
clZ:function clZ(d,e,f){this.a=d
this.b=e
this.c=f},
cm_:function cm_(){},
cm0:function cm0(){},
cmc:function cmc(d){this.a=d},
cmd:function cmd(d){this.a=d},
cm7:function cm7(d){this.a=d},
cm8:function cm8(d,e){this.a=d
this.b=e},
cm6:function cm6(d,e){this.a=d
this.b=e},
cmb:function cmb(){},
cma:function cma(d){this.a=d},
cm2:function cm2(d){this.a=d},
cm9:function cm9(d,e){this.a=d
this.b=e},
cm3:function cm3(){},
cm4:function cm4(){},
cm5:function cm5(){}},D,G,F
J=c[1]
B=c[0]
C=c[2]
E=c[200]
A=a.updateHolder(c[35],A)
D=c[399]
G=c[114]
F=c[105]
A.HV.prototype={
K(){return"_BookingSegment."+this.b}}
A.G1.prototype={
R(){return new A.ahT()}}
A.ahT.prototype={
UZ(d,e,f){var x,w,v,u=B.a([],y.p)
for(x=f.length,w=0;w<f.length;f.length===x||(0,B.H)(f),++w){v=f[w]
u.push(new G.Wz(v,new A.cm1(this,e,v),!0,null))}return B.hg(u,0)},
aXQ(d){var x,w,v,u,t,s,r,q,p,o,n=null,m=this.gO(),l=m.E($.dAT(),y.w),k=l.gu(l)
if(k==null)k=C.mS
m=m.E($.nG().$1(n),y.T)
x=m.gu(m)
if(x==null)x=C.pe
w=B.a([],y.p)
for(m=J.a9(k),l=J.bP(x);m.p();){v=m.gB(m)
u=J.a6(v)
t=u.h(v,"booking_id")
s=B.dx(l.bI(x,new A.clV(B.x(t==null?u.h(v,"quote_request_id"):t))))
if(s==null)continue
switch(u.h(v,"kind")){case"people":t="Pessoas"
break
case"time":t="Hora"
break
case"scope":t="O que inclui"
break
case"date":t="Outro dia"
break
default:t="Outra coisa"
break}r=B.x(u.h(v,"from_value"))
q=r==null?n:C.f.C(r)
if(q==null)q=""
v=B.x(u.h(v,"to_value"))
p=v==null?n:C.f.C(v)
if(p==null)p=""
v=s.d
u=s.as
r=s.Q
t+=": "
t=q.length===0?t+p:t+q+" \u2192 "+p
o=s.f
w.push(new F.U1(new B.cl(v,44,u,!1,!0,n),v+", "+r.c,t,"Ver",new A.clW(this,d,s),C.l.aM(o.b+1000*(o.a-Date.now()),864e8)<=3,n))}m=w.length
if(m===0)return n
return new B.cH("Altera\xe7\xf5es ("+m+")",n,w,16,n)},
b3M(d,e){var x,w,v,u,t,s,r,q,p,o,n,m,l,k,j,i,h=this,g=null,f=h.gA8()===D.AP?h.aXQ(d):g
if(e.length===0){if(f!=null)return B.a([f],y.p)
x=A.dqu(h.gA8())
switch(h.gA8().a){case 0:w="Sem pedidos por tratar"
break
case 1:w="Ainda sem reservas confirmadas"
break
case 2:w="Ainda sem eventos conclu\xeddos"
break
default:w=g}switch(h.gA8().a){case 0:v="Os pedidos de or\xe7amento e de reserva aparecem aqui."
break
case 1:v="As reservas aceites e pagas aparecem aqui."
break
case 2:v="Os eventos que j\xe1 fizeste aparecem aqui."
break
default:v=g}u=y.p
return B.a([new B.cH(x,g,B.a([B.U0(C.dU,C.eA,v,w)],u),16,g)],u)}switch(h.gA8().a){case 0:x=B.a7(e).i("a2<1>")
w=x.i("D.E")
t=B.Y(new B.a2(e,new A.clX(),x),w)
s=B.Y(new B.a2(e,new A.clY(),x),w)
x=y.p
w=B.a([],x)
v=t.length
if(v!==0){u=B.a([],x)
for(r=t.length,q=y.s,p=0;p<t.length;t.length===r||(0,B.H)(t),++p){o=t[p]
n=o.d
m=o.f
l=B.a([""+B.as(m)+" "+C.aJ[B.ah(m)-1]+" "+B.aA(m)],q)
k=o.CW
if(k!=null)l.push(B.n(k)+" pessoas")
u.push(new F.U1(new B.cl(n,44,o.as,!1,!0,g),n+", "+o.Q.c,C.e.a_(l,", "),"Responder",new A.clZ(h,d,o),C.l.aM(m.b+1000*(m.a-Date.now()),864e8)<=3,g))}w.push(new B.cH("Por responder ("+v+")",g,u,16,g))}if(f!=null)w.push(f)
v=s.length
if(v!==0)w.push(new B.cH("Proposta enviada ("+v+")",g,B.a([h.UZ(0,d,s)],x),16,g))
return w
case 1:x=B.a7(e).i("a2<1>")
w=x.i("D.E")
j=B.Y(new B.a2(e,new A.cm_(),x),w)
i=B.Y(new B.a2(e,new A.cm0(),x),w)
x=y.p
w=B.a([],x)
v=j.length
if(v!==0)w.push(new B.cH("\xc0 espera do sinal ("+v+")",g,B.a([h.UZ(0,d,j)],x),16,g))
v=i.length
if(v!==0)w.push(new B.cH("Confirmadas ("+v+")",g,B.a([h.UZ(0,d,i)],x),16,g))
return w
case 2:x=y.p
return B.a([new B.cH("Conclu\xeddos ("+e.length+")",g,B.a([h.UZ(0,d,e)],x),16,g)],x)}},
gA8(){var x,w=this.w
if(w===$){switch(this.a.d){case"confirmados":x=D.adE
break
case"concluidos":x=D.adF
break
default:x=D.AP
break}w=this.w=x}return w},
bcb(d){return A.dqt(d,this.gA8())},
t(d){var x,w,v,u,t=this,s=null,r=t.gO().E($.nG().$1(s),y.T),q=r.gu(r),p=new A.cmc(q==null?C.pe:q),o=B.aG(d,C.aH,y.l).w,n=B.iL(C.e8,!1,new A.cm7(d),"Voltar"),m=B.a([],y.E)
for(x=0;x<3;++x){w=D.buO[x]
v=A.dqu(w)
u=w===D.AP?p.$1(w):s
m.push(new E.ib(v,t.gA8()===w,u,new A.cm8(t,w),s))}v=y.p
m=B.a([new B.cT(C.b8,s,s,n,s),C.O,D.cen,C.R,E.Fw(m,16)],v)
C.e.n(m,B.ix(r,new A.cm9(t,d),new A.cma(t),new A.cmb(),!1,!0,!1))
return B.cu(s,C.cF,B.bj(C.aj,B.a([B.d3(m,s,new B.Z(20,o.r.b+12,20,140),s,!1,!1),C.a7B],v),C.y,C.aq,s),!0,s)}}
var z=a.updateTypes(["B(fF)","w(HV)"])
A.cSw.prototype={
$1(d){return this.aId(d)},
aId(d){var x=0,w=B.m(y.D),v,u=2,t=[],s,r,q,p,o,n,m,l,k
var $async$$1=B.i(function(e,f){if(e===1){t.push(f)
x=u}for(;;)switch(x){case 0:u=4
p=$.M().b
p===$&&B.b()
x=7
return B.d(p.S("booking_change_requests").ah(0,"id, booking_id, quote_request_id, kind, from_value, to_value, created_at").V("status","open").C_("requested_by_role","partner").cj(0,"created_at",!1),$async$$1)
case 7:s=f
r=B.a([],y.t)
for(p=J.a9(s),o=y.f,n=y.N,m=y.z;p.p();){q=p.gB(p)
J.b2(r,B.f_(o.a(q),n,m))}v=r
x=1
break
u=2
x=6
break
case 4:u=3
k=t.pop()
v=C.mS
x=1
break
x=6
break
case 3:x=2
break
case 6:case 1:return B.k(v,w)
case 2:return B.j(t.at(-1),w)}})
return B.l($async$$1,w)},
$S:1541}
A.cm1.prototype={
$0(){var x=this.c
return B.aa(this.b).ad("/partner-requests/"+x.a,x,y.X)},
$S:0}
A.clV.prototype={
$1(d){return d.a===this.a},
$S:31}
A.clW.prototype={
$0(){var x=this.c
return B.aa(this.b).ad("/partner-requests/"+x.a,x,y.X)},
$S:0}
A.clX.prototype={
$1(d){return!d.ax},
$S:31}
A.clY.prototype={
$1(d){return d.ax},
$S:31}
A.clZ.prototype={
$0(){var x=this.c
return B.aa(this.b).ad("/partner-requests/"+x.a,x,y.X)},
$S:0}
A.cm_.prototype={
$1(d){return d.y===C.hw},
$S:31}
A.cm0.prototype={
$1(d){return d.y===C.e2},
$S:31}
A.cmc.prototype={
$1(d){return J.di(this.a,new A.cmd(d)).gA(0)},
$S:z+1}
A.cmd.prototype={
$1(d){return A.dqt(d,this.a)},
$S:31}
A.cm7.prototype={
$0(){return B.hS(this.a,!1)},
$S:0}
A.cm8.prototype={
$0(){var x=this.a
return x.m(new A.cm6(x,this.b))},
$S:0}
A.cm6.prototype={
$0(){return this.a.w=this.b},
$S:0}
A.cmb.prototype={
$0(){return D.by0},
$S:64}
A.cma.prototype={
$2(d,e){return B.a([new B.jL("N\xe3o foi poss\xedvel carregar.",new A.cm2(this.a),null)],y.p)},
$S:216}
A.cm2.prototype={
$0(){return this.a.gO().a9($.nG().$1(null))},
$S:0}
A.cm9.prototype={
$1(d){var x,w=null,v=this.a,u=J.bP(d),t=u.bI(d,v.gbca()),s=B.Y(t,t.$ti.i("D.E")),r=u.bI(d,new A.cm3()).gA(0),q=u.bI(d,new A.cm4()).gA(0),p=u.bI(d,new A.cm5()).gA(0)
u=r===1?"pedido no total":"pedidos no total"
t=p===1?"proposta enviada":"propostas enviadas"
x=y.p
x=B.a([B.UU(new B.G(C.f5,B.ex(C.bq,B.a([new B.eR(""+q+" por responder",C.mK,w),new B.eR(""+p+" "+t,C.eo,w)],x),C.m,C.bE,8,8),w),w,"Pedidos recebidos",C.mT,w,u,""+r)],x)
C.e.n(x,v.b3M(this.b,s))
return x},
$S:1542}
A.cm3.prototype={
$1(d){return d.at},
$S:31}
A.cm4.prototype={
$1(d){return d.y===C.hv&&!d.ax},
$S:31}
A.cm5.prototype={
$1(d){return d.ax&&d.y===C.jW},
$S:31};(function installTearOffs(){var x=a._instance_1u
x(A.ahT.prototype,"gbca","bcb",0)})();(function inheritance(){var x=a.inherit,w=a.inheritMany
x(A.HV,B.f9)
w(B.bn,[A.cSw,A.clV,A.clX,A.clY,A.cm_,A.cm0,A.cmc,A.cmd,A.cm9,A.cm3,A.cm4,A.cm5])
x(A.G1,B.dB)
x(A.ahT,B.dw)
w(B.bL,[A.cm1,A.clW,A.clZ,A.cm7,A.cm8,A.cm6,A.cmb,A.cm2])
x(A.cma,B.cd)})()
B.bo(b.typeUniverse,JSON.parse('{"G1":{"I":[],"e":[]},"ahT":{"a_":["G1"]}}'))
var y=(function rtii(){var x=B.A
return{T:x("ap<r<fF>>"),w:x("ap<r<a4<c,@>>>"),E:x("o<ib>"),t:x("o<a4<c,@>>"),s:x("o<c>"),p:x("o<e>"),D:x("r<a4<c,@>>"),f:x("a4<@,@>"),l:x("dq"),N:x("c"),z:x("@"),X:x("Q?")}})();(function constants(){var x=a.makeConstList
D.AP=new A.HV(0,"recebidos")
D.adE=new A.HV(1,"confirmados")
D.adF=new A.HV(2,"concluidos")
D.buO=x([D.AP,D.adE,D.adF],B.A("o<HV>"))
D.by0=x([C.a3G],y.p)
D.cen=new B.z("Pedidos",null,C.fJ,null,null,null,null,null,null,null)})();(function lazyInitializers(){var x=a.lazyFinal
x($,"eb0","dAT",()=>C.bh.$1$1(new A.cSw(),y.D))})()};
(a=>{a["q4/rLSE1VXiK7LCLTneRHLh3zQQ="]=a.current})($__dart_deferred_initializers__);