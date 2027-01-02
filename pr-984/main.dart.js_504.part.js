((a,b)=>{a[b]=a[b]||{}})(self,"$__dart_deferred_initializers__")
$__dart_deferred_initializers__.current=function(a,b,c,$){var J,B,C,G,H,I,K,A={d_i:function d_i(){},d_h:function d_h(){},
dKp(){return new A.Ga(null)},
Ga:function Ga(d){this.a=d},
aNk:function aNk(d){var _=this
_.w=d
_.x=!1
_.d=$
_.c=_.a=null},
coN:function coN(d){this.a=d},
coM:function coM(){},
coG:function coG(){},
coH:function coH(){},
coI:function coI(d,e){this.a=d
this.b=e},
coL:function coL(){},
coK:function coK(d){this.a=d},
coA:function coA(d){this.a=d},
coJ:function coJ(d,e,f){this.a=d
this.b=e
this.c=f},
coB:function coB(){},
coC:function coC(d){this.a=d},
coD:function coD(){},
coE:function coE(d){this.a=d},
coz:function coz(d,e){this.a=d
this.b=e},
coF:function coF(d,e,f){this.a=d
this.b=e
this.c=f}},D,E,F,L
J=c[1]
B=c[0]
C=c[2]
G=c[198]
H=c[156]
I=c[331]
K=c[299]
A=a.updateHolder(c[38],A)
D=c[403]
E=c[88]
F=c[245]
L=c[133]
A.Ga.prototype={
R(){return new A.aNk(new B.aK(C.aw,$.ac()))}}
A.aNk.prototype={
ab(){this.am()
this.w.ak(0,new A.coN(this))},
q(){var x=this.w
x.U$=$.ac()
x.X$=0
this.a8()},
t(d){var x,w,v,u=this,t=null,s=u.gO(),r=s.E($.dh8(),y.J),q=u.w,p=C.f.C(q.a.a)
s=s.E($.nG().$1(t),y.T)
s=s.gu(s)
if(s==null)s=C.pe
s=J.di(s,new A.coG())
x=B.Y(s,s.$ti.i("D.E"))
C.e.c3(x,new A.coH())
s=B.aG(d,C.aH,y.w).w
w=y.p
q=B.a([new G.wz(q,"Procurar conversa",!0,t),F.abj],w)
v=x.length
if(v!==0){v=v===1?C.e.gI(x).d+" espera a proposta":""+v+" clientes esperam a proposta"
C.e.n(q,B.a([C.Y,new H.Ui(v,C.e.a_(B.a([C.e.gI(x).Q.c,B.d1I(C.e.gI(x).f)],y.s),", "),new A.coI(x,d),C.w6,t)],w))}C.e.n(q,B.ix(r,new A.coJ(u,p.toLowerCase(),d),new A.coK(u),new A.coL(),!1,!0,!1))
return B.cu(t,C.j4,B.bj(C.aj,B.a([B.d3(q,t,new B.Z(20,s.r.b+20,20,140),t,!1,!1),D.bTe],w),C.y,C.aq,t),!0,t)}}
var z=a.updateTypes([])
A.d_i.prototype={
$1(d){return this.aJQ(d)},
aJQ(d){var x=0,w=B.m(y.F),v,u,t,s
var $async$$1=B.i(function(e,f){if(e===1)return B.j(f,w)
for(;;)switch(x){case 0:u=B.of(d)
t=$.M().b
t===$&&B.b()
s=J
x=3
return B.d(t.S("conversations").ah(0,"id, wedding_id, partner_id, last_message, last_message_at, events(partner_name_1, partner_name_2, profile_photo_url, cover_photo_url, owner_id, event_type, wedding_date)").V("partner_id",u).cj(0,"last_message_at",!1),$async$$1)
case 3:v=s.da(f,new A.d_h(),y.N).bk(0)
x=1
break
case 1:return B.k(v,w)}})
return B.l($async$$1,w)},
$S:1494}
A.d_h.prototype={
$1(d){var x,w,v,u,t,s,r,q,p,o,n,m,l,k,j=null,i="wedding_id",h="last_message_at"
y.P.a(d)
x=J.a6(d)
w=y.h.a(x.h(d,"events"))
v=w==null
u=B.x(v?j:J.h(w,"partner_name_1"))
t=B.x(v?j:J.h(w,"partner_name_2"))
if(u==null||u.length===0)s="Cliente"
else s=t==null||t.length===0?u:u+" & "+t
r=B.a0(x.h(d,"id"))
q=B.a0(x.h(d,i))
p=B.a0(x.h(d,"partner_id"))
o=B.a0(x.h(d,i))
n=B.ddl(w,j)
m=B.x(x.h(d,"last_message"))
x=x.h(d,h)==null?j:B.dj(B.a0(x.h(d,h)))
l=B.x(v?j:J.h(w,"owner_id"))
k=B.vN(B.x(v?j:J.h(w,"event_type")))
v=v?j:J.h(w,"wedding_date")
return new B.eD(r,s,o,n,q,p,m,x,0,l,L.cW5(k,B.cn(B.n(v==null?"":v))),C.ii)},
$S:1495}
A.coN.prototype={
$0(){return this.a.m(new A.coM())},
$S:0}
A.coM.prototype={
$0(){},
$S:0}
A.coG.prototype={
$1(d){return d.y===C.hv&&!d.ax},
$S:31}
A.coH.prototype={
$2(d,e){return d.f.bj(0,e.f)},
$S:205}
A.coI.prototype={
$0(){var x,w=this.a,v=this.b,u=y.X
if(w.length===1){x=C.e.gI(w)
w=C.e.gI(w)
u=B.aa(v).ad("/partner-requests/"+x.a,w,u)
w=u}else w=B.aa(v).ad("/partner-requests",null,u)
return w},
$S:0}
A.coL.prototype={
$0(){return D.bCQ},
$S:64}
A.coK.prototype={
$2(d,e){return B.a([new B.jL("N\xe3o foi poss\xedvel carregar.",new A.coA(this.a),null)],y.p)},
$S:216}
A.coA.prototype={
$0(){return this.a.gO().a9($.dh8())},
$S:0}
A.coJ.prototype={
$1(d){var x,w,v,u,t,s,r,q,p,o,n,m=null,l=E.dv4(d,new A.coB())
if(l.length===0)return D.bDE
x=this.b
w=x.length===0
if(w)v=l
else{u=B.a7(l).i("a2<1>")
v=B.Y(new B.a2(l,new A.coC(x),u),u.i("D.E"))}x=B.a7(v).i("a2<1>")
t=B.Y(new B.a2(v,new A.coD(),x),x.i("D.E"))
x=this.a
s=x.x?t:v
u=B.a([new B.dU("Clientes",v.length,!1,!1),new B.dU("Por ler",t.length,!1,!1)],y.x)
r=x.x?1:0
u=B.a([C.bc,B.mt(!1,32,0,new A.coE(x),r,u)],y.p)
if(s.length===0)u.push(new B.G(K.rh,B.f(!w?"Sem conversas para \xab"+C.f.C(x.w.a.a)+"\xbb.":"Leste tudo.",m,m,m,m,C.G,m,m),m))
for(x=this.c,q=0;q<s.length;++q){w=s[q]
r=w.b
p=E.cYk(w.w)
o=s[q]
n=o.r
if(n==null)n="Sem mensagens ainda."
u.push(new E.a6A(new B.cl(r,52,w.d,!1,!0,m),r,p,n,m,o.x,F.Gw,new A.coF(x,s,q),q===s.length-1,!1,!1,m))}return u},
$S:1496}
A.coB.prototype={
$1(d){return d.y},
$S:237}
A.coC.prototype={
$1(d){return C.f.v(d.b.toLowerCase(),this.a)},
$S:174}
A.coD.prototype={
$1(d){return d.x>0},
$S:174}
A.coE.prototype={
$1(d){var x=this.a
return x.m(new A.coz(x,d))},
$S:8}
A.coz.prototype={
$0(){return this.a.x=this.b===1},
$S:0}
A.coF.prototype={
$0(){var x=this.b[this.c]
return B.aa(this.a).ad("/partner-messages/"+x.a,x,y.X)},
$S:0};(function inheritance(){var x=a.inheritMany,w=a.inherit
x(B.bn,[A.d_i,A.d_h,A.coG,A.coJ,A.coB,A.coC,A.coD,A.coE])
w(A.Ga,B.dB)
w(A.aNk,B.dw)
x(B.bL,[A.coN,A.coM,A.coI,A.coL,A.coA,A.coz,A.coF])
x(B.cd,[A.coH,A.coK])})()
B.bo(b.typeUniverse,JSON.parse('{"Ga":{"I":[],"e":[]},"aNk":{"a_":["Ga"]}}'))
var y=(function rtii(){var x=B.A
return{T:x("ap<r<fF>>"),J:x("ap<r<eD>>"),N:x("eD"),x:x("o<dU>"),s:x("o<c>"),p:x("o<e>"),F:x("r<eD>"),P:x("a4<c,@>"),w:x("dq"),h:x("a4<c,@>?"),X:x("Q?")}})();(function constants(){var x=a.makeConstList
D.bNz=new B.G(I.rg,C.hn,null)
D.bCQ=x([D.bNz],y.p)
D.aGS=new E.a5e(C.Hp,"Ainda sem conversas","Quando um cliente te pedir um or\xe7amento, a conversa aparece aqui.",null,null,180,!1,null)
D.bDE=x([D.aGS],y.p)
D.bPA=new B.Mp(C.a3T,null)
D.bTe=new B.ek(0,null,0,0,null,null,D.bPA,null)})();(function lazyInitializers(){var x=a.lazyFinal
x($,"eeh","dh8",()=>B.dL(new A.d_i(),null,!1,null,null,y.F))})()};
(a=>{a["01/dno4cmv1ApXIctR7RNQHRxd4="]=a.current})($__dart_deferred_initializers__);