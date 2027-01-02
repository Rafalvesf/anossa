((a,b)=>{a[b]=a[b]||{}})(self,"$__dart_deferred_initializers__")
$__dart_deferred_initializers__.current=function(a,b,c,$){var J,A,B,E,C={
a0l(d){return C.dVX(d)},
dVX(d){var x=0,w=A.m(y.B),v,u=2,t=[],s,r,q,p,o,n,m,l,k,j,i
var $async$a0l=A.i(function(e,f){if(e===1){t.push(f)
x=u}for(;;)switch(x){case 0:u=4
n=$.M().b
n===$&&A.b()
m=y.N
l=y.z
x=7
return A.d(n.az("booking_extra_options",A.U(["p_booking_id",d],m,l),l),$async$a0l)
case 7:s=f
r=A.a([],y.t)
n=y.g.a(s)
n=J.a9(n==null?B.ak:n)
k=y.f
while(n.p()){q=n.gB(n)
J.b2(r,J.h8(k.a(q),m,l))}p=r
if(J.aZ(p)===0){v=null
x=1
break}r=$.M().b
r===$&&A.b()
x=8
return A.d(r.S("bookings").ah(0,"total_amount, deposit_amount").V("id",d).e1(0),$async$a0l)
case 8:o=f
r=A.dt(J.h(o,"total_amount"))
n=A.dt(J.h(o,"deposit_amount"))
v=new A.bU(p,r,n)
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
return A.l($async$a0l,w)},
aXw(d,e,f){return C.dTu(d,e,f)},
dTu(d,e,f){var x=0,w=A.m(y.a),v,u=2,t=[],s,r,q,p,o,n,m
var $async$aXw=A.i(function(g,h){if(g===1){t.push(h)
x=u}for(;;)switch(x){case 0:u=4
q=$.M().b
q===$&&A.b()
p=y.N
o=y.z
x=7
return A.d(q.az("add_booking_extras",A.U(["p_booking_id",e,"p_extra_ids",f.bk(0)],p,o),o),$async$aXw)
case 7:s=h
r=J.h8(y.f.a(s),p,o)
o=A.dt(J.h(r,"total"))
p=A.dt(J.h(r,"deposit"))
v=new A.R(o,p)
x=1
break
u=2
x=6
break
case 4:u=3
m=t.pop()
if(d.e!=null)d.T(y.q).f.a2(D.c2J)
v=null
x=1
break
x=6
break
case 3:x=2
break
case 6:case 1:return A.k(v,w)
case 2:return A.j(t.at(-1),w)}})
return A.l($async$aXw,w)},
zH:function zH(d,e,f,g,h,i){var _=this
_.c=d
_.d=e
_.e=f
_.f=g
_.r=h
_.a=i},
aJd:function aJd(d){this.d=d
this.c=this.a=null},
c04:function c04(d){this.a=d},
c05:function c05(){},
c06:function c06(d,e){this.a=d
this.b=e},
c03:function c03(d,e){this.a=d
this.b=e},
c07:function c07(d){this.a=d},
c08:function c08(d,e){this.a=d
this.b=e}},D
J=c[1]
A=c[0]
B=c[2]
E=c[430]
C=a.updateHolder(c[151],C)
D=c[498]
C.zH.prototype={
R(){return new C.aJd(A.aM(y.N))}}
C.aJd.prototype={
t(a5){var x,w,v,u,t,s,r,q,p,o,n,m,l,k,j,i=this,h=null,g="id",f=i.a,e=f.e,d=f.d,a0=e>=d-0.005,a1=d<=0?1:e/d,a2=J.di(f.c,new C.c04(i)).bT(0,0,new C.c05()),a3=i.a.d+a2,a4=a0?a3:A.iP(B.j.a5(a3*a1,2))
f=i.a
e=f.r
f=e==null?"Aceitaste a proposta. "+f.f+" tem extras para o teu pedido.":e
e=A.V(22)
d=y.p
x=A.a([],d)
for(w=A.co(i.a.c,0,y.P),v=J.a9(w.a),u=w.b,w=new A.aN(v,u,A.v(w).i("aN<1>")),t=y.g,s=i.d,r=y.j;w.p();){q={}
p=w.c
p=p>=0?new A.R(u+p,v.gB(v)):A.ae(A.bl())
q.a=null
o=q.a=p.b
n=J.a6(o)
m=s.v(0,n.h(o,g))
p=p.a===0?h:B.qE
n=s.v(0,n.h(o,g))?$.aJ:B.u
if(s.v(0,J.h(q.a,g)))l=h
else{k=new A.ba(B.a1,1.5,B.K,-1)
l=new A.dv(k,k,k,k)}j=s.v(0,J.h(q.a,g))?E.Fi:h
l=A.t(h,j,B.m,h,h,new A.J(n,h,l,h,h,h,B.as),h,22,h,h,h,h,22)
n=A.a([A.f(A.a0(J.h(q.a,"name")),h,h,h,h,B.Q,h,h)],d)
j=t.a(J.h(q.a,"details"))
if(J.ef(j==null?B.ak:j))n.push(A.f(J.mW(r.a(J.h(q.a,"details")),", "),h,h,h,h,B.G,h,h))
p=A.t(h,A.y(A.a([l,B.a3,new A.b3(1,B.ad,A.u(n,B.A,B.h,B.I),h),B.af,A.f("+ "+A.ar(A.dt(J.h(q.a,"amount")),!1),h,h,h,h,B.Q,h,h)],d),B.r,h,B.h,B.i,0,h),B.m,h,B.iy,p,h,h,h,h,h,h,h)
x.push(new A.jB(new A.o5(h,h,h,h,h,m,!0,h,h,h,h,h,h,h,h,h,h,h,h,h,h,h,h,h,h,h,h,h,h,h,h,h,h,h,h,h,h,h,h,h,h,h,h,h,h,h,h,h,h,h,h,h,h,h,h,h,h,h,h,h,h,h,h,h,h,h,h,h,h,h,h,B.a9,h,h,h,h),!1,!1,h,!1,!1,new A.ey(p,new C.c06(q,i),h,h),h))}f=A.a([new A.O7(h,"Queres juntar alguma coisa?",f,h,h),B.Y,A.t(h,A.u(x,B.r,B.h,B.i),B.m,h,h,new A.J(B.ab,h,h,e,h,h,B.x),h,h,h,B.d1,h,h,h),B.Y],d)
if(!a0)f.push(A.y(A.a([D.aBB,A.f(A.ar(a3,!1),h,h,h,h,B.G,h,h)],d),B.r,h,B.h,B.i,0,h))
f.push(B.av)
f.push(A.y(A.a([A.S(A.f(a0?"A pagar agora":"Sinal ("+B.j.aq(a1*100)+" %) agora",h,h,h,h,B.G,h,h),1),A.f(A.ar(a4,!0),h,h,h,h,B.bZ,h,h)],d),B.r,h,B.h,B.i,0,h))
f.push(D.af7)
f.push(B.bc)
f.push(A.y(A.a([A.S(A.aq(A.t(B.E,D.clX,B.m,h,h,B.zJ,h,52,h,h,h,h,h),new C.c07(a5),h),1),B.a7,A.S(A.aq(A.t(B.E,A.f("Continuar "+A.ar(a4,!0),1,h,h,h,B.iZ,h,h),B.m,h,h,B.pW,h,52,h,h,h,h,h),new C.c08(i,a5),h),2)],d),B.r,h,B.h,B.i,0,h))
return A.dX(A.u(f,B.C,B.h,B.I),B.y,h,h,B.ar,h,B.ax)}}
var z=a.updateTypes([])
C.c04.prototype={
$1(d){return this.a.d.v(0,J.h(d,"id"))},
$S:54}
C.c05.prototype={
$2(d,e){return d+A.dt(J.h(e,"amount"))},
$S:172}
C.c06.prototype={
$0(){var x=this.b
return x.m(new C.c03(this.a,x))},
$S:0}
C.c03.prototype={
$0(){var x,w=this.b.d,v=this.a,u=w.v(0,J.h(v.a,"id"))
v=v.a
x=J.a6(v)
return u?w.L(0,x.h(v,"id")):w.D(0,A.a0(x.h(v,"id")))},
$S:0}
C.c07.prototype={
$0(){return A.ag(this.a,!1).ae(A.aM(y.N))},
$S:0}
C.c08.prototype={
$0(){return A.ag(this.b,!1).ae(A.eA(this.a.d,y.N))},
$S:0};(function inheritance(){var x=a.inherit,w=a.inheritMany
x(C.zH,A.I)
x(C.aJd,A.a_)
x(C.c04,A.bn)
x(C.c05,A.cd)
w(A.bL,[C.c06,C.c03,C.c07,C.c08])})()
A.bo(b.typeUniverse,JSON.parse('{"zH":{"I":[],"e":[]},"aJd":{"a_":["zH"]}}'))
var y=(function rtii(){var x=A.A
return{t:x("o<a4<c,@>>"),p:x("o<e>"),j:x("r<@>"),P:x("a4<c,@>"),f:x("a4<@,@>"),N:x("c"),q:x("dd"),z:x("@"),g:x("r<@>?"),a:x("+(T,T)?"),B:x("+(r<a4<c,@>>,T,T)?")}})();(function constants(){D.ch0=new A.z("+ taxa de servi\xe7o no passo seguinte",null,B.G,null,null,null,null,null,null,null)
D.af7=new A.cT(B.e1,null,null,D.ch0,null)
D.cmp=new A.z("Reserva + extras",null,B.G,null,null,null,null,null,null,null)
D.aBB=new A.b3(1,B.ad,D.cmp,null)
D.ciL=new A.z("N\xe3o foi poss\xedvel juntar os extras. Segue sem eles.",null,null,null,null,null,null,null,null,null)
D.c2J=new A.bJ(D.ciL,null,null,null,null,null,null,null,null,null,null,null,null,B.W,!1,null,null,null,B.y,null)
D.clX=new A.z("Sem extras",null,B.bV,null,null,null,null,null,null,null)})()};
(a=>{a["xv8fF2VcXupkmXyVmAMv5x+PyoM="]=a.current})($__dart_deferred_initializers__);