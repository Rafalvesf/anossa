((a,b)=>{a[b]=a[b]||{}})(self,"$__dart_deferred_initializers__")
$__dart_deferred_initializers__.current=function(a,b,c,$){var J,A,B,E,C={
dKD(){return new C.Gm(null)},
Gm:function Gm(d){this.a=d},
aNA:function aNA(d){var _=this
_.w=d
_.x=!1
_.d=$
_.c=_.a=null},
ctz:function ctz(d){this.a=d},
ctx:function ctx(d){this.a=d},
cty:function cty(d){this.a=d}},D
J=c[1]
A=c[0]
B=c[2]
E=c[148]
C=a.updateHolder(c[63],C)
D=c[447]
C.Gm.prototype={
R(){var x=$.d8g()
$.dKE=null
return new C.aNA(x)}}
C.aNA.prototype={
ab(){var x=this
x.am()
if(x.w==null)$.aC.ry$.push(new C.ctz(x))
else x.IS()},
IS(){var x=0,w=A.m(y.f),v,u=this,t,s,r,q
var $async$IS=A.i(function(d,e){if(d===1)return A.j(e,w)
for(;;)switch(x){case 0:q=u.w
q.toString
t=y.f
s=0
case 3:if(!(s<8&&u.c!=null)){x=4
break}x=5
return A.d(A.IR(q),$async$IS)
case 5:r=e.a
if(u.c==null){x=1
break}if(r==="paid"){v=u.DI(q)
x=1
break}if(r==="awaiting_multibanco"||r==="processing"){x=4
break}x=6
return A.d(A.j5(B.oh,null,t),$async$IS)
case 6:++s
x=3
break
case 4:if(u.c!=null)u.m(new C.ctx(u))
case 1:return A.k(v,w)}})
return A.l($async$IS,w)},
DI(d){return this.b0L(d)},
b0L(a4){var x=0,w=A.m(y.f),v,u=2,t=[],s=this,r,q,p,o,n,m,l,k,j,i,h,g,f,e,d,a0,a1,a2,a3
var $async$DI=A.i(function(a5,a6){if(a5===1){t.push(a6)
x=u}for(;;)switch(x){case 0:a2=s.gO()
a2.a9($.iw())
a2.Y(0,$.vo().gaW(),y.b).m_()
r="Parceiro"
q="Pagamento"
p=""
u=4
i=$.M().b
i===$&&A.b()
x=7
return A.d(i.S("payments").ah(0,"type, amount, partner_id, bookings(total_amount), partner_profiles(business_name)").V("id",a4).c0(),$async$DI)
case 7:o=a6
i=o
i=i==null?null:J.h(i,"partner_profiles")
h=y.l
h.a(i)
g=A.x(i==null?null:J.h(i,"business_name"))
r=g==null?r:g
i=o
i=A.ay(i==null?null:J.h(i,"amount"))
f=i==null?null:i
n=f==null?0:f
i=o
i=h.a(i==null?null:J.h(i,"bookings"))
i=A.ay(i==null?null:J.h(i,"total_amount"))
e=i==null?null:i
m=e==null?n:e
i=o
if(J.p(i==null?null:J.h(i,"type"),"deposit"))d=m>0&&n>=m?"Pagamento":"Sinal"
else d="Restante"
q=d
i=o
l=A.x(i==null?null:J.h(i,"partner_id"))
i=y.a
x=l==null?8:10
break
case 8:x=11
return A.d(a2.Y(0,$.tm().gbN(),i),$async$DI)
case 11:x=9
break
case 10:x=12
return A.d(a2.Y(0,$.tn().$1(l).gbN(),i),$async$DI)
case 12:case 9:k=a6
j=k.jm(m)
p=A.ar(A.jl(n,j),!0)
u=2
x=6
break
case 4:u=3
a3=t.pop()
x=6
break
case 3:x=2
break
case 6:a2=s.c
if(a2==null){x=1
break}i=r
h=q
a1=p
A.aa(a2).bK(0,"/pay/done",new E.a7V(i,h,a1,null,null,null,"Ver reservas","/bookings","Voltar ao in\xedcio","/"))
case 1:return A.k(v,w)
case 2:return A.j(t.at(-1),w)}})
return A.l($async$DI,w)},
t(d){var x=null,w=this.x,v=$.aJ,u=y.e
return A.iJ(x,B.u,A.bM(!0,A.bX(new A.G(B.w0,w?A.u(A.a([A.b_(B.hH,v,x,x,40),B.aB,D.chT,B.O,D.cmH,B.bc,new A.ao(A.bE(D.cjA,new C.cty(d),A.c8(B.P,x,x,x,x,x,B.al,x,x,x)),x)],u),B.r,B.h,B.I):A.u(A.a([A.JE(x,v,x,x,x,x,x,x,x,x),B.Y,D.ceJ],u),B.r,B.h,B.I),x),x,x),x,B.a4,!0),x,!1,x,x)}}
var z=a.updateTypes([])
C.ctz.prototype={
$1(d){var x=this.a.c
if(x!=null)A.aa(x).bK(0,"/bookings",null)},
$S:5}
C.ctx.prototype={
$0(){return this.a.x=!0},
$S:0}
C.cty.prototype={
$0(){return A.aa(this.a).bK(0,"/bookings",null)},
$S:0};(function inheritance(){var x=a.inherit,w=a.inheritMany
x(C.Gm,A.dB)
x(C.aNA,A.dw)
x(C.ctz,A.bn)
w(A.bL,[C.ctx,C.cty])})()
A.bo(b.typeUniverse,JSON.parse('{"Gm":{"I":[],"e":[]},"aNA":{"a_":["Gm"]}}'))
var y={a:A.A("F<eq>"),e:A.A("o<e>"),b:A.A("qm"),l:A.A("a4<@,@>?"),f:A.A("~")};(function constants(){D.ceJ=new A.z("A confirmar o pagamento\u2026",null,B.c0,null,null,null,null,null,null,null)
D.chT=new A.z("A confirmar o pagamento",null,B.Am,null,null,null,null,null,null,null)
D.cjA=new A.z("Ver reservas",null,null,null,null,null,null,null,null,null)
D.cmH=new A.z("Ainda n\xe3o recebemos a confirma\xe7\xe3o. Assim que chegar, a reserva atualiza sozinha.",null,B.u6,B.a5,null,null,null,null,null,null)})()};
(a=>{a["9FLCFOuKzRt7FUHZyvB/m7RFyWk="]=a.current})($__dart_deferred_initializers__);