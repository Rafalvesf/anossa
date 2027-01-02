((a,b)=>{a[b]=a[b]||{}})(self,"$__dart_deferred_initializers__")
$__dart_deferred_initializers__.current=function(a,b,c,$){var J,A,C,B={
e0S(d){var x,w,v=A.b5("/(q|entrada|pagar)/([A-Za-z0-9.]+)",!0,!1,!1).kB(C.f.C(d))
if(v==null)return null
x=v.b
w=x[1]==="pagar"?"pay":"person"
x=x[2]
x.toString
return new A.aPD(w,x)},
cWD(){var x=0,w=A.m(y.u),v,u=2,t=[],s,r,q,p,o,n,m,l,k,j,i
var $async$cWD=A.i(function(d,e){if(d===1){t.push(e)
x=u}for(;;)switch(x){case 0:u=4
p=$.M().b
p===$&&A.b()
x=7
return A.d(p.hD("partner_today",y.z),$async$cWD)
case 7:s=e
p=y.f
if(!p.b(s)){v=null
x=1
break}r=A.a([],y.I)
o=y.g.a(J.h(s,"bookings"))
o=J.a9(o==null?C.ak:o)
while(o.p()){q=o.gB(o)
if(p.b(q)){n=J.h(q,"event")
n=A.n(n==null?"Evento":n)
m=A.x(J.h(q,"booking_number"))
l=A.ay(J.h(q,"people"))
l=l==null?null:C.j.G(l)
k=A.ay(J.h(q,"arrived"))
k=k==null?null:C.j.G(k)
if(k==null)k=0
J.b2(r,new A.aQ9([k,n,m,l]))}}p=A.ay(J.h(s,"charged_cents"))
p=p==null?null:C.j.G(p)
if(p==null)p=0
o=A.ay(J.h(s,"charged_count"))
o=o==null?null:C.j.G(o)
if(o==null)o=0
v=new B.ayn(r,p,o)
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
return A.l($async$cWD,w)},
ayn:function ayn(d,e,f){this.a=d
this.b=e
this.c=f},
dJy(d){var x,w,v,u,t,s,r,q,p,o,n,m,l,k=null,j=J.a6(d),i=j.h(d,"ticket"),h=A.n(j.h(d,"event_id")),g=j.h(d,"event")
g=A.n(g==null?"Evento":g)
x=j.h(d,"date")
x=A.cn(A.n(x==null?"":x))
w=A.x(j.h(d,"location"))
v=J.p(j.h(d,"role"),"organizer")
u=J.p(j.h(d,"is_paid"),!0)
t=y.f
s=t.b(i)
r=s?A.x(J.h(i,"status")):k
if(s){s=A.ay(J.h(i,"quantity"))
s=s==null?k:C.j.G(s)
if(s==null)s=1}else s=1
q=A.ay(j.h(d,"table"))
q=q==null?k:C.j.G(q)
p=j.h(d,"checked_in_at")
p=A.cn(A.n(p==null?"":p))
p=p==null?k:p.c1()
o=A.a([],y.S)
j=y.g.a(j.h(d,"arrivals"))
j=J.a9(j==null?C.ak:j)
while(j.p()){n=j.gB(j)
if(t.b(n)&&A.cn(A.n(J.h(n,"at")))!=null){m=J.a6(n)
l=m.h(n,"partner")
l=A.n(l==null?"Parceiro":l)
o.push(new A.aPp(A.dj(A.n(m.h(n,"at"))).c1(),l))}}return new B.Vh(h,g,x,w,v,u,r,s,q,p,o)},
cWB(){var x=0,w=A.m(y.t),v,u=2,t=[],s,r,q,p,o,n,m
var $async$cWB=A.i(function(d,e){if(d===1){t.push(e)
x=u}for(;;)switch(x){case 0:u=4
p=$.M().b
p===$&&A.b()
x=7
return A.d(p.hD("my_entries",y.z),$async$cWB)
case 7:s=e
if(!y.j.b(s)){v=null
x=1
break}r=A.a([],y.G)
for(p=J.a9(s),o=y.f;p.p();){q=p.gB(p)
if(o.b(q))J.b2(r,B.dJy(q))}v=r
x=1
break
u=2
x=6
break
case 4:u=3
m=t.pop()
v=null
x=1
break
x=6
break
case 3:x=2
break
case 6:case 1:return A.k(v,w)
case 2:return A.j(t.at(-1),w)}})
return A.l($async$cWB,w)},
e06(d){var x,w,v="public",u=$.M().b
u===$&&A.b()
x=u.gbe().e.a
x=x==null?null:x.r
w=x==null?null:x.a
if(w==null)return null
x=new B.cXQ(w)
u=u.ch
u===$&&A.b()
return u.Ne(0,"entries-"+w,C.zp).Pe(new B.cXN(d),C.Ih,x.$1("user_id"),v,"event_checkins").Pe(new B.cXO(d),C.Ih,x.$1("user_id"),v,"booking_arrivals").Pe(new B.cXP(d),C.Ii,x.$1("buyer_id"),v,"event_tickets").QZ(0)},
Vh:function Vh(d,e,f,g,h,i,j,k,l,m,n){var _=this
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
cXQ:function cXQ(d){this.a=d},
cXN:function cXN(d){this.a=d},
cXO:function cXO(d){this.a=d},
cXP:function cXP(d){this.a=d},
dGe(){return new B.Kp(null)},
dsl(d){return C.f.aF(C.l.j(A.f1(d)),2,"0")+":"+C.f.aF(C.l.j(A.eW(d)),2,"0")},
Kp:function Kp(d){this.a=d},
b8x:function b8x(){},
ahd:function ahd(d){this.a=d},
ahe:function ahe(){var _=this
_.d=!1
_.e=null
_.f=!1
_.c=_.a=_.w=_.r=null},
ch2:function ch2(d){this.a=d},
ch1:function ch1(d){this.a=d},
cgZ:function cgZ(d,e){this.a=d
this.b=e},
ch0:function ch0(d){this.a=d},
ch_:function ch_(d,e){this.a=d
this.b=e},
ahX:function ahX(d){this.a=d},
ahY:function ahY(){var _=this
_.d=null
_.e=!1
_.c=_.a=null},
cnW:function cnW(d,e){this.a=d
this.b=e},
cnX:function cnX(d){this.a=d},
afb:function afb(d,e,f,g,h,i){var _=this
_.c=d
_.d=e
_.e=f
_.f=g
_.r=h
_.a=i},
bXw:function bXw(d){this.a=d},
agc:function agc(d,e){this.c=d
this.a=e},
ajT:function ajT(d,e){this.c=d
this.a=e},
alH:function alH(d,e,f,g,h,i){var _=this
_.c=d
_.d=e
_.e=f
_.f=g
_.r=h
_.a=i},
aln:function aln(d,e,f){this.c=d
this.d=e
this.a=f},
aIW:function aIW(d,e){this.c=d
this.a=e},
adk:function adk(d){this.a=d},
adl:function adl(d,e){var _=this
_.w=null
_.x=!0
_.y=d
_.z=e
_.as=_.Q=null
_.d=$
_.c=_.a=null},
bKb:function bKb(d){this.a=d},
bKa:function bKa(){},
bK9:function bK9(d,e){this.a=d
this.b=e},
aW0:function aW0(){},
aWm:function aWm(){},
aWs:function aWs(){},
Wg:function Wg(d,e,f,g){var _=this
_.c=d
_.d=e
_.e=f
_.a=g},
aiV:function aiV(d,e,f){var _=this
_.d=d
_.e=$
_.f=!1
_.ei$=e
_.bz$=f
_.c=_.a=null},
czi:function czi(){},
czh:function czh(d,e){this.a=d
this.b=e},
czj:function czj(d){this.a=d},
Yz:function Yz(d){this.a=d},
aHn:function aHn(d){this.a=d},
aWw:function aWw(){},
anb:function anb(){},
asG:function asG(d,e,f){this.c=d
this.a=e
this.b=f},
dJo(d,e){},
a6D:function a6D(d,e,f,g){var _=this
_.c=d
_.d=e
_.f=f
_.a=g},
aM8:function aM8(){var _=this
_.d=$
_.c=_.a=_.f=_.e=null},
cgA:function cgA(d){this.a=d},
cgz:function cgz(d,e){this.a=d
this.b=e},
aWk:function aWk(){},
dJl(d,e){var x=null,w=d===D.ask?250:0
return new B.a6G(d,w,e,new A.kQ(x,x,y.J),new B.yK(x,C.Cm,x,!1,!1,C.aX,C.jN,1),$.ac())},
a6G:function a6G(d,e,f,g,h,i){var _=this
_.y=d
_.z=e
_.as=f
_.ch=g
_.cy=_.cx=_.CW=null
_.db=!1
_.a=h
_.X$=0
_.U$=i
_.ba$=_.b_$=0},
blM:function blM(d){this.a=d},
blN:function blN(d){this.a=d},
blO:function blO(d){this.a=d},
blP:function blP(d){this.a=d},
yK:function yK(d,e,f,g,h,i,j,k){var _=this
_.a=d
_.b=e
_.c=f
_.d=g
_.e=h
_.f=i
_.r=j
_.w=k},
aBe:function aBe(d){this.a=d},
bDF:function bDF(d,e,f,g,h,i,j,k){var _=this
_.a=d
_.b=e
_.c=f
_.d=g
_.e=h
_.f=i
_.r=j
_.w=k},
bDG:function bDG(){}},D,E,F,G,H,I,K,L,M,N,O,P
J=c[1]
A=c[0]
C=c[2]
B=a.updateHolder(c[13],B)
D=c[309]
E=c[94]
F=c[316]
G=c[300]
H=c[315]
I=c[311]
K=c[312]
L=c[137]
M=c[262]
N=c[313]
O=c[310]
P=c[314]
B.ayn.prototype={}
B.Vh.prototype={}
B.Kp.prototype={
b3(d,e){var x=y.E
return e.E(A.cA($.b8(),new B.b8x(),y.D,x),x)===C.dy?D.cvN:D.cvy}}
B.ahd.prototype={
R(){return new B.ahe()}}
B.ahe.prototype={
ab(){var x=this
x.am()
$.aC.d7$.push(x)
x.kp()
x.r=B.e06(new B.ch2(x))},
q(){var x,w,v=this
$.aC.iN(v)
x=v.w
if(x!=null)x.aA(0)
x=v.r
if(x!=null){w=$.M().b
w===$&&A.b()
w=w.ch
w===$&&A.b()
w.yq(x)}v.a8()},
nT(d){if(d===C.fj)this.kp()},
DQ(d){return this.bbA(d)},
kp(){return this.DQ(!1)},
bbA(d){var x=0,w=A.m(y.H),v,u=this,t,s,r,q,p,o
var $async$DQ=A.i(function(e,f){if(e===1)return A.j(f,w)
for(;;)switch(x){case 0:p=A.P(y.N,y.Y)
o=u.e
o=J.a9(o==null?D.bBQ:o)
while(o.p()){t=o.gB(o)
p.k(0,t.a,t)}x=3
return A.d(B.cWB(),$async$DQ)
case 3:s=f
if(u.c==null){x=1
break}u.m(new B.cgZ(u,s))
if(!d||s==null){x=1
break}for(o=J.a9(s);o.p();){t=o.gB(o)
r=p.h(0,t.a)
if(r==null)continue
if(r.y==null&&t.y!=null)q="Entrada registada em "+t.b
else{t=t.z
q=t.length>r.z.length?"Chegada registada: "+C.e.ga6(t).b:null}if(q!=null){p=u.c.T(y.q).f
o=A.f(q,null,null,null,null,null,null,null)
p.a2(new A.bJ(o,null,null,null,null,null,null,null,null,null,null,null,null,C.W,!1,null,null,null,C.y,null))
break}}case 1:return A.k(v,w)}})
return A.l($async$DQ,w)},
t(d){var x,w,v,u,t,s,r,q=this,p=q.e,o=q.gDP(),n=q.d,m=n?1:0
if(n)n=D.bhR
else{n=y.p
x=A.a([D.csl,C.jD,D.ag1,C.av],n)
w=p==null
if(w&&!q.f)x.push(O.aau)
else if(w)x.push(new B.ajT(o,null))
else if(J.dl(p))x.push(D.bNE)
else{w=A.a([],n)
for(v=A.co(p,0,y.Y),u=J.a9(v.a),t=v.b,v=new A.aN(u,t,A.v(v).i("aN<1>"));v.p();){s=v.c
s=s>=0?new A.R(t+s,u.gB(u)):A.ae(A.bl())
r=A.a([],n)
if(s.a>0)r.push(D.vN)
r.push(new B.aIW(s.b,null))
C.e.n(w,r)}C.e.n(x,w)}n=x}return new B.afb(o,D.bhx,m,new B.ch0(q),n,null)}}
B.ahX.prototype={
R(){return new B.ahY()}}
B.ahY.prototype={
ab(){this.am()
$.aC.d7$.push(this)
this.kp()},
q(){$.aC.iN(this)
this.a8()},
nT(d){if(d===C.fj)this.kp()},
kp(){var x=0,w=A.m(y.H),v,u=this,t
var $async$kp=A.i(function(d,e){if(d===1)return A.j(e,w)
for(;;)switch(x){case 0:x=3
return A.d(B.cWD(),$async$kp)
case 3:t=e
if(u.c==null){x=1
break}u.m(new B.cnW(u,t))
case 1:return A.k(v,w)}})
return A.l($async$kp,w)},
RJ(){var x=0,w=A.m(y.H),v=this,u
var $async$RJ=A.i(function(d,e){if(d===1)return A.j(e,w)
for(;;)switch(x){case 0:u=v.c
u.toString
x=2
return A.d(A.aa(u).ad("/cobrar",null,y.X),$async$RJ)
case 2:if(v.c!=null)v.kp()
return A.k(null,w)}})
return A.l($async$RJ,w)},
t(d){var x,w,v,u,t,s,r,q,p,o=this,n=null,m=o.d,l=o.gDP(),k=y.p,j=A.a([D.cup,C.R,new B.Wg(290,!1,l,n),C.jD,I.LG,C.av],k),i=m==null
if(i&&!o.e)j.push(K.aar)
else if(i)j.push(new B.ajT(l,n))
else{i=A.a([],k)
x=m.a
if(x.length===0)i.push(D.bOg)
for(w=x.length,v=y.s,u=0;u<x.length;x.length===w||(0,A.H)(x),++u){t=x[u].a
s=t[1]
r=A.a([],v)
q=t[2]
if(q!=null)r.push(q)
q=t[3]
if(q!=null)r.push(q===1?"1 pessoa":A.n(q)+" pessoas")
r=C.e.a_(r,", ")
q=t[3]
if(q!=null){t=t[0]
q=A.n(q)
q=t>0?""+t+" de "+q+" chegaram":"0 de "+q
p=q
q=t
t=p}else{t=t[0]
q=t===1?"1 chegou":""+t+" chegaram"
p=q
q=t
t=p}C.e.n(i,A.a([D.vN,new B.alH(s,r,t,q>0,n,n)],k))}i.push(D.vN)
k=m.c
k=k===1?"1 pagamento com QR":""+k+" pagamentos com QR"
i.push(new B.alH("Cobrado hoje",k,n,!1,E.cVX(m.b),n))
i.push(D.vN)
C.e.n(j,i)}return new B.afb(l,D.bG7,0,new B.cnX(o),j,n)}}
B.afb.prototype={
t(d){var x=this,w=null,v=A.aG(d,C.aH,y.w).w
return A.cu(w,C.bt,A.bM(!0,A.C7(A.d3(A.a([new A.G(C.iJ,new A.cT(C.b8,w,w,A.iL(C.e8,!1,new B.bXw(d),"Voltar"),w),w),D.bOq,C.ag,A.mt(!1,32,20,x.f,x.e,x.d),C.bc,new A.G(C.bs,A.u(x.r,C.C,C.h,C.i),w)],y.p),w,new A.Z(0,v.r.b+6,0,40),w,!1,!1),w,x.c),w,C.a4,!1),!0,w)}}
B.agc.prototype={
t(d){var x=null
return A.f(this.c,x,x,x,x,C.G,x,x)}}
B.ajT.prototype={
t(d){var x=null
return new A.G(C.rf,A.u(A.a([D.ce2,new A.ao(A.cY(C.uh,x,x,this.c,x,x),x)],y.p),C.r,C.h,C.i),x)}}
B.alH.prototype={
t(d){var x=this,w=null,v=y.p,u=A.a([A.f(x.c,w,w,w,w,C.Q,w,w)],v),t=x.d
if(t.length!==0)u.push(A.f(t,w,w,w,w,C.G,w,w))
v=A.a([A.S(A.u(u,C.A,C.h,C.i),1),C.af],v)
u=x.e
if(u!=null){t=x.f?$.aJ:C.z
v.push(A.t(w,A.f(u,w,w,w,w,C.q9,w,w),C.m,t,w,w,w,w,w,C.ek,w,w,w))}u=x.r
if(u!=null)v.push(A.f(u,w,w,w,w,C.Q,w,w))
return new A.G(C.bX,A.y(v,C.r,w,C.h,C.i,0,w),w)}}
B.aln.prototype={
t(d){var x=null,w=this.d?$.aJ:C.z
return A.t(x,A.f(this.c,x,x,x,x,C.q9,x,x),C.m,w,x,x,x,x,x,C.ek,x,x,x)}}
B.aIW.prototype={
t(d){var x,w,v,u,t,s,r,q,p,o,n=null,m=this.c,l=m.c,k=A.a([],y.s),j=l==null
if(!j)k.push(C.bY[A.d4(l)-1])
x=m.d
if(x!=null)k.push(x)
x=m.x
if(x!=null)k.push("Mesa "+A.n(x))
x=m.e
w=!x
if(w&&m.f&&m.r==="paid"){v=m.w
k.push(v===1?"bilhete para 1":"bilhete para "+v)}u=C.e.a_(k,", ")
k=m.z
t=k.length===0?n:C.e.ga6(k)
k=m.y
if(k!=null)s=new A.R("Entrou \xe0s "+B.dsl(k),!0)
else if(t!=null){k=new A.R("Chegou \xe0s "+B.dsl(t.a),!0)
s=k}else{if(w&&m.f&&m.r!=="paid")k=D.bWx
else if(x)k=D.bVh
else k=m.f?D.bUM:D.bW4
s=k}r=s.a
q=n
p=s.b
q=p
o=r
k=A.t(C.E,j?D.aFO:A.u(A.a([A.f(""+A.as(l),n,n,n,n,D.c7T,n,n),C.an,A.f(C.aJ[A.ah(l)-1].toUpperCase(),n,n,n,n,C.qh,n,n)],y.p),C.r,C.h,C.I),C.m,C.ab,n,n,n,52,n,n,n,n,52)
x=y.p
w=A.a([A.f(m.b,n,n,n,n,C.Q,n,n)],x)
if(u.length!==0)w.push(new A.G(N.DM,A.f(u,n,n,n,n,C.G,n,n),n))
return new A.G(C.bN,A.y(A.a([k,C.dv,A.S(A.u(w,C.A,C.h,C.i),1),C.af,new B.aln(o,q,n)],x),C.r,n,C.h,C.i,0,n),n)}}
B.adk.prototype={
R(){return new B.adl(new A.a8(Date.now(),0,!1),C.oj)}}
B.adl.prototype={
ab(){var x=this
x.am()
$.aC.d7$.push(x)
x.kp()
x.as=A.qq(C.hB,new B.bKb(x))},
q(){var x,w=this
$.aC.iN(w)
x=w.Q
if(x!=null)x.aA(0)
x=w.as
if(x!=null)x.aA(0)
w.a8()},
nT(d){var x
if(d===C.fj)this.kp()
else if(d===C.nK){x=this.Q
if(x!=null)x.aA(0)}},
kp(){var x=0,w=A.m(y.H),v,u=this,t,s
var $async$kp=A.i(function(d,e){if(d===1)return A.j(e,w)
for(;;)switch(x){case 0:s=u.Q
if(s!=null)s.aA(0)
x=3
return A.d(A.aYw(),$async$kp)
case 3:t=e
if(u.c==null){x=1
break}u.m(new B.bK9(u,t))
s=t==null?null:t.b
if(s==null)s=C.mm
u.Q=A.dz(s,u.gDP())
case 1:return A.k(v,w)}})
return A.l($async$kp,w)},
t(d){var x,w,v,u,t,s,r,q=this,p=null,o=q.gO().E($.b8(),y.D).b,n=q.w,m=n==null
if(m)x=p
else{x=n.c
x=x==null?p:C.f.C(x).length!==0}if(x===!0){x=n.c
x.toString
w=C.f.C(x)}else{x=o==null?p:o.b
w=x==null?"":x}x=q.y.cm(new A.a8(Date.now(),0,!1)).a
v=x<0?0:C.j.es(C.l.aM(x,1000)/1000)
u=C.j.a7(C.l.aM(x,1000)/C.l.aM(q.z.a,1000),0,1)
t=C.j.a7(A.aG(d,C.dK,y.w).w.a.a-40,0,300)
x=w.length===0?"?":w
s=o==null?p:o.go
r=y.p
s=A.y(A.a([new A.cl(x,52,s,!1,!0,p),C.a3,A.S(A.u(A.a([A.f(w,1,C.N,p,p,C.bZ,p,p),D.cov],r),C.A,C.h,C.i),1)],r),C.r,p,C.h,C.i,0,p)
m=!m
if(m)x=A.azt(C.u,A.jn("/q/"+n.a),C.tE,C.tF,C.a4,"C\xf3digo QR da conta",t)
else x=q.x?A.zb(0,t,0,t):A.bX(A.u(A.a([C.aFZ,C.av,D.cmo,new A.ao(A.cY(C.uh,p,p,q.gDP(),p,p),p)],r),C.r,C.h,C.I),p,p)
x=A.a([s,C.bc,A.bX(A.az(x,t,t),p,p)],r)
if(m)C.e.n(x,A.a([C.br,A.t(C.b8,A.aud(C.E,A.t(p,p,C.m,C.ob,p,p,p,p,p,p,p,p,p),u),C.m,C.be,p,p,p,4,p,p,p,p,p),C.O,A.y(A.a([A.S(A.f("Novo c\xf3digo em "+v+" s",p,p,p,p,D.cbq,p,p),1),D.cx7],r),C.r,p,C.h,C.i,0,p)],r))
return A.u(x,C.C,C.h,C.i)}}
B.aW0.prototype={}
B.aWm.prototype={}
B.aWs.prototype={}
B.Wg.prototype={
R(){return new B.aiV(B.dJl(D.asj,D.buD),null,null)}}
B.aiV.prototype={
gLz(){var x,w=this,v=w.e
if(v===$){x=A.cg(null,P.OD,null,null,w)
w.e!==$&&A.aT()
w.e=x
v=x}return v},
ab(){this.am()
$.aC.d7$.push(this)},
bX(){var x,w,v=this
v.dL()
x=v.c
x.toString
if(A.aG(x,null,y.w).w.ax)v.gLz().cN(0)
else{x=v.gLz()
w=x.r
if(!(w!=null&&w.a!=null))x.aFE(0,!0)}},
nT(d){if(this.f)return
if(d===C.fj)this.d.jA(0)
else if(d===C.nK)this.d.cN(0)},
q(){var x=this
$.aC.iN(x)
x.gLz().q()
x.d.q()
x.aTb()},
Es(d){return this.bdO(d)},
bdO(d){var x=0,w=A.m(y.H),v,u=this,t,s,r,q,p,o,n,m
var $async$Es=A.i(function(e,f){if(e===1)return A.j(f,w)
for(;;)switch(x){case 0:if(u.f){x=1
break}s=d.a
r=s.length
q=0
for(;;){if(!(q<r)){t=null
break}t=s[q].z
if(t!=null&&t.length!==0)break;++q}if(t==null){x=1
break}p=B.e0S(t)
if(p==null){s=u.c.T(y.q).f
s.Zw()
s.a2(D.c2S)
x=1
break}u.f=!0
s=u.d
x=3
return A.d(s.cN(0),$async$Es)
case 3:r=u.c
if(r==null){x=1
break}o=p.a
n=p.b
m=o==="pay"?"/pagar/"+n:"/q/"+n
x=4
return A.d(A.aa(r).ad(m,null,y.X),$async$Es)
case 4:if(u.c==null){x=1
break}u.f=!1
r=u.a.e
if(r!=null)r.$0()
x=5
return A.d(s.jA(0),$async$Es)
case 5:case 1:return A.k(v,w)}})
return A.l($async$Es,w)},
t(d){var x=this,w=null,v=x.a.c,u=v>=380?230:180,t=A.V(16),s=x.d,r=y.p,q=A.bX(A.az(A.bj(C.aj,A.a([D.bTa,A.en(x.gLz(),new B.czh(x,u),w)],r),C.y,C.aq,w),u,u),w,w),p=A.V(999)
r=A.a([A.eT(t,A.az(A.bj(C.aj,A.a([C.k1,new B.a6D(s,x.gbdN(),new B.czi(),w),q,A.bN(16,A.bX(A.t(w,D.cmQ,C.m,w,w,new A.J(C.u,w,A.aO(C.be,C.K,1),p,w,w,C.x),w,w,w,C.ek,w,w,w),w,w),w,w,0,0,w,w)],r),C.y,C.dl,w),v,w))],r)
if(x.a.d)r.push(new A.ii(s,new B.czj(x),w,w,y.n))
return A.u(r,C.C,C.h,C.i)}}
B.Yz.prototype={
t(d){return D.aqK}}
B.aHn.prototype={
aY(d,e){var x,w,v,u,t,s,r,q,p,o=null,n=$.aD(),m=A.bb()
m.r=C.u.gu(0)
m.b=C.bO
m.c=4
m.d=C.jF
x=e.a
w=e.b
n=n.r
v=y.v
u=new A.cO(n,C.aU,o,o,A.a([],v))
u.ar(new A.eU(2,44))
u.ar(new A.cP(2,16))
u.AQ(D.bMa,C.lE)
u.ar(new A.cP(44,2))
d.dD(u,m)
u=new A.cO(n,C.aU,o,o,A.a([],v))
t=x-44
u.ar(new A.eU(t,2))
s=x-16
u.ar(new A.cP(s,2))
r=x-2
u.AQ(new A.K(r,16),C.lE)
u.ar(new A.cP(r,44))
d.dD(u,m)
u=new A.cO(n,C.aU,o,o,A.a([],v))
q=w-44
u.ar(new A.eU(r,q))
p=w-16
u.ar(new A.cP(r,p))
r=w-2
u.AQ(new A.K(s,r),C.lE)
u.ar(new A.cP(t,r))
d.dD(u,m)
v=new A.cO(n,C.aU,o,o,A.a([],v))
v.ar(new A.eU(44,r))
v.ar(new A.cP(16,r))
v.AQ(new A.K(2,p),C.lE)
v.ar(new A.cP(2,q))
d.dD(v,m)},
ea(d){return!1}}
B.aWw.prototype={}
B.anb.prototype={
q(){var x=this,w=x.bz$
if(w!=null)w.a0(0,x.gfP())
x.bz$=null
x.a8()},
bQ(){this.ci()
this.cu()
this.fQ()}}
B.asG.prototype={
K(){return"DetectionSpeed."+this.b}}
B.a6D.prototype={
R(){return new B.aM8()}}
B.aM8.prototype={
bct(d,e){this.a.toString
return},
t(d){var x=this.d
x===$&&A.b()
return new A.ii(x,new B.cgA(this),null,null,y.n)},
ZG(){var x=0,w=A.m(y.H),v=this,u,t,s
var $async$ZG=A.i(function(d,e){if(d===1)return A.j(e,w)
for(;;)switch(x){case 0:s=v.a
s.toString
u=v.d
u===$&&A.b()
t=u.ch
v.f=new A.fL(t,A.v(t).i("fL<1>")).ZU(s.d,!1,B.e0q())
x=2
return A.d(u.jA(0),$async$ZG)
case 2:return A.k(null,w)}})
return A.l($async$ZG,w)},
NS(){var x=0,w=A.m(y.H),v=this,u
var $async$NS=A.i(function(d,e){if(d===1)return A.j(e,w)
for(;;)switch(x){case 0:v.a.toString
u=v.f
u=u==null?null:u.aA(0)
x=2
return A.d(y.r.b(u)?u:A.eK(u,y.H),$async$NS)
case 2:v.f=null
u=v.d
u===$&&A.b()
x=3
return A.d(u.cN(0),$async$NS)
case 3:v.a.toString
return A.k(null,w)}})
return A.l($async$NS,w)},
ab(){var x,w=this
w.am()
x=w.a.c
w.d!==$&&A.bH()
w.d=x
w.ZG()},
q(){this.a8()
this.NS()},
nT(d){var x,w=this.d
w===$&&A.b()
x=w.a
if(x.d){x=x.c
x=(x==null?null:x.a)!==C.yT}else x=!1
if(!x)return
switch(d.a){case 0:case 3:case 4:return
case 1:w.jA(0)
break
case 2:w.cN(0)
break}}}
B.aWk.prototype={}
B.a6G.prototype={
boh(){var x=this
x.CW=$.IX().gayw().ZU(new B.blM(x),!1,new B.blN(x))
x.cx=$.IX().gaGd().iv(new B.blO(x))
x.cy=$.IX().gaHi().iv(new B.blP(x))},
bcU(){var x=this,w=x.a
if(!w.d||!w.e||x.db)return!1
w=x.CW
if(w!=null)w.aA(0)
w=x.cx
if(w!=null)w.aA(0)
w=x.cy
if(w!=null)w.aA(0)
x.cy=x.cx=x.CW=null
w=x.a
x.su(0,w.bxi(!1,w.r===C.jN?C.jN:C.ad3))
return!0},
jA(d){var x=0,w=A.m(y.H),v,u=2,t=[],s=this,r,q,p,o,n,m,l
var $async$jA=A.i(function(e,f){if(e===1){t.push(f)
x=u}for(;;)switch(x){case 0:if(s.db)throw A.q(A.yJ(C.yS,A.yI(null,null,C.yS.geA(0))))
if(s.a.e){x=1
break}r=C.Cm
q=new B.bDF(r,null,s.y,s.z,s.as,!1,!1,!1)
u=4
s.boh()
x=7
return A.d($.IX().lo(0,q),$async$jA)
case 7:p=f
if(!s.db)s.su(0,s.a.bxE(p.b,r,!0,!0,p.c,p.a))
u=2
x=6
break
case 4:u=3
l=t.pop()
m=A.ad(l)
if(m instanceof A.ub){o=m
if(!s.db)s.su(0,s.a.bxG(C.Cm,o,!0,!1,C.aX,C.jN,1))}else throw l
x=6
break
case 3:x=2
break
case 6:case 1:return A.k(v,w)
case 2:return A.j(t.at(-1),w)}})
return A.l($async$jA,w)},
cN(d){var x=0,w=A.m(y.H),v=this
var $async$cN=A.i(function(e,f){if(e===1)return A.j(f,w)
for(;;)switch(x){case 0:x=v.bcU()?2:3
break
case 2:x=4
return A.d($.IX().cN(0),$async$cN)
case 4:case 3:return A.k(null,w)}})
return A.l($async$cN,w)},
tE(){var x=0,w=A.m(y.H),v,u=this,t
var $async$tE=A.i(function(d,e){if(d===1)return A.j(e,w)
for(;;)switch(x){case 0:t=u.a
if(!t.d)A.ae(A.yJ(C.a3d,A.yI(null,null,C.a3d.geA(0))))
if(u.db)A.ae(A.yJ(C.yS,A.yI(null,null,C.yS.geA(0))))
if(!t.e){x=1
break}if(t.r===C.jN){x=1
break}x=3
return A.d($.IX().tE(),$async$tE)
case 3:case 1:return A.k(v,w)}})
return A.l($async$tE,w)},
q(){var x=0,w=A.m(y.H),v,u=this
var $async$q=A.i(function(d,e){if(d===1)return A.j(e,w)
for(;;)switch(x){case 0:if(u.db){x=1
break}u.db=!0
u.ch.b0(0)
u.fB()
x=3
return A.d($.IX().q(),$async$q)
case 3:case 1:return A.k(v,w)}})
return A.l($async$q,w)}}
B.yK.prototype={
Nu(d,e,f,g,h,i,j,k){var x=this,w=d==null?x.a:d,v=e==null?x.b:e,u=g==null?x.d:g,t=h==null?x.e:h,s=i==null?x.f:i,r=j==null?x.r:j
return new B.yK(w,v,f,u,t,s,r,k==null?x.w:k)},
bxE(d,e,f,g,h,i){return this.Nu(d,e,null,f,g,h,i,null)},
bxG(d,e,f,g,h,i,j){return this.Nu(null,d,e,f,g,h,i,j)},
bx1(d){var x=null
return this.Nu(x,x,x,x,x,x,x,d)},
bwW(d){var x=null
return this.Nu(x,x,x,x,x,x,d,x)},
bxi(d,e){var x=null
return this.Nu(x,x,x,x,d,x,e,x)}}
B.aBe.prototype={
t(d){var x=null,w=A.a([D.bNg],y.p)
w.push(A.f(C.kq.geA(0),x,x,x,x,C.abK,x,x))
return A.hJ(A.bX(A.u(w,C.r,C.h,C.I),x,x),C.at,!0)}}
B.bDF.prototype={
a0r(){var x,w,v=this,u=A.P(y.N,y.X)
u.k(0,"facing",v.a.c)
x=v.e
if(x.length!==0){w=A.a7(x).i("av<1,w>")
x=A.Y(new A.av(x,new B.bDG(),w),w.i("aR.E"))
u.k(0,"formats",x)}u.k(0,"returnImage",!1)
u.k(0,"speed",v.c.c)
u.k(0,"timeout",v.d)
u.k(0,"torch",!1)
u.k(0,"useNewCameraSelector",!1)
return u}}
var z=a.updateTypes(["F<~>()","F<~>({announce:B})","F<~>(mY)","Yz(L,ub,e?)","cv(L,yK,e?)","e(L,yK,e?)","~(Q,ck)"])
B.cXQ.prototype={
$1(d){return new L.Gx(M.ze,d,this.a)},
$S:1396}
B.cXN.prototype={
$1(d){return this.a.$0()},
$S:155}
B.cXO.prototype={
$1(d){return this.a.$0()},
$S:155}
B.cXP.prototype={
$1(d){return this.a.$0()},
$S:155}
B.b8x.prototype={
$1(d){var x=d.b
return x==null?null:x.e},
$S:137}
B.ch2.prototype={
$0(){var x=this.a,w=x.w
if(w!=null)w.aA(0)
x.w=A.dz(C.ej,new B.ch1(x))},
$S:0}
B.ch1.prototype={
$0(){return this.a.DQ(!0)},
$S:0}
B.cgZ.prototype={
$0(){var x=this.a,w=this.b,v=w==null
x.f=v&&x.e==null
if(!v)x.e=w},
$S:0}
B.ch0.prototype={
$1(d){var x=this.a
return x.m(new B.ch_(x,d))},
$S:8}
B.ch_.prototype={
$0(){return this.a.d=this.b===1},
$S:0}
B.cnW.prototype={
$0(){var x=this.a,w=this.b,v=w==null
x.e=v&&x.d==null
if(!v)x.d=w},
$S:0}
B.cnX.prototype={
$1(d){if(d===1)this.a.RJ()},
$S:8}
B.bXw.prototype={
$0(){return A.hS(this.a,!1)},
$S:0}
B.bKb.prototype={
$1(d){var x=this.a
if(x.c!=null)x.m(new B.bKa())},
$S:55}
B.bKa.prototype={
$0(){},
$S:0}
B.bK9.prototype={
$0(){var x,w,v,u=this.a
u.x=!1
x=this.b
if(x!=null){u.w=x
w=Date.now()
x=x.b
v=x.a
u.y=new A.a8(w,0,!1).cq(v)
u.z=v>3e7?x:C.oj}},
$S:0}
B.czi.prototype={
$3(d,e,f){return D.csy},
$S:z+3}
B.czh.prototype={
$2(d,e){var x=null,w=this.a.gLz().x
w===$&&A.b()
return A.bN(x,A.t(x,x,C.m,C.ob,x,x,x,2,x,x,x,x,x),x,x,16,16,16+w*(this.b-34),x)},
$S:299}
B.czj.prototype={
$3(d,e,f){var x,w,v,u=null,t=e.r
if(t===C.jN)return C.ac
x=t===C.ad4
t=x?C.e4:C.f2
w=A.V(999)
v=x?"Ligada":"Desligada"
return new A.G(G.OQ,A.bh(u,!0,u,A.fH(!1,u,!0,A.t(u,A.y(A.a([D.aC8,A.t(u,A.f(v,u,u,u,u,A.aE(u,u,x?C.e6:C.ce,u,u,u,u,u,u,u,u,12,u,u,C.B,u,u,!0,u,u,u,u,u,u,u,u),u,u),C.m,u,u,new A.J(t,u,u,w,u,u,C.x),u,u,u,C.ek,u,u,u)],y.p),C.r,u,C.h,C.i,0,u),C.m,u,C.ix,H.uY,u,u,u,u,u,u,u),u,!0,u,u,u,u,u,u,u,u,this.a.d.gbJd(),u,u,u,u,u,u,u),!1,u,u,u,!1,u,!1,u,u,u,u,u,u,u,u,"Lanterna",u,u,u,u,u,u,u,u,u,u,u,u,u,u,u,u,u,u,u,u,u,u,u,x,u,u,C.a9,u),u)},
$S:z+4}
B.cgA.prototype={
$3(d,e,f){var x,w,v
if(!e.d){this.a.a.toString
return D.aqL}x=e.c
if(x!=null){w=new B.aBe(null)
v=this.a.a.f.$3(d,x,f)
return v==null?w:v}return A.j8(new B.cgz(this.a,e))},
$S:z+5}
B.cgz.prototype={
$2(d,e){var x,w,v=this.a,u=this.b
v.bct(u,e)
v.a.toString
x=u.f
v=A.an(1/0,e.a,e.b)
u=A.an(1/0,e.c,e.d)
w=A.r1(A.Hc(A.rb(C.E,A.az($.IX().ayC(),x.b,x.a),C.m,C.b9),new A.ai(v,u)),C.y,null)
return w},
$S:122}
B.blM.prototype={
$1(d){var x=this.a.ch
if((x.c&4)!==0||d==null)return
x.D(0,d)},
$S:1397}
B.blN.prototype={
$1(d){var x=this.a.ch
if((x.c&4)!==0)return
x.oV(d)},
$S:73}
B.blO.prototype={
$1(d){var x=this.a
if(x.db)return
x.su(0,x.a.bwW(d))},
$S:1398}
B.blP.prototype={
$1(d){var x=this.a
if(x.db)return
x.su(0,x.a.bx1(d))},
$S:75}
B.bDG.prototype={
$1(d){return d.c},
$S:1399};(function aliases(){var x=B.anb.prototype
x.aTb=x.q})();(function installTearOffs(){var x=a.installInstanceTearOff,w=a._instance_0u,v=a._instance_1u,u=a._static_2
x(B.ahe.prototype,"gDP",0,0,null,["$1$announce","$0"],["DQ","kp"],1,0,0)
w(B.ahY.prototype,"gDP","kp",0)
w(B.adl.prototype,"gDP","kp",0)
v(B.aiV.prototype,"gbdN","Es",2)
u(B,"e0q","dJo",6)
var t
w(t=B.a6G.prototype,"gbJd","tE",0)
w(t,"geG","q",0)})();(function inheritance(){var x=a.mixin,w=a.mixinHard,v=a.inheritMany,u=a.inherit
v(A.Q,[B.ayn,B.Vh,B.yK,B.bDF])
v(A.bn,[B.cXQ,B.cXN,B.cXO,B.cXP,B.b8x,B.ch0,B.cnX,B.bKb,B.czi,B.czj,B.cgA,B.blM,B.blN,B.blO,B.blP,B.bDG])
u(B.Kp,A.ep)
v(A.I,[B.ahd,B.ahX,B.Wg,B.a6D])
v(A.a_,[B.aWm,B.aWs,B.aWw,B.aWk])
u(B.ahe,B.aWm)
v(A.bL,[B.ch2,B.ch1,B.cgZ,B.ch_,B.cnW,B.bXw,B.bKa,B.bK9])
u(B.ahY,B.aWs)
v(A.C,[B.afb,B.agc,B.ajT,B.alH,B.aln,B.aIW,B.Yz,B.aBe])
u(B.adk,A.dB)
u(B.aW0,A.dw)
u(B.adl,B.aW0)
u(B.anb,B.aWw)
u(B.aiV,B.anb)
v(A.cd,[B.czh,B.cgz])
u(B.aHn,A.tI)
u(B.asG,A.f9)
u(B.aM8,B.aWk)
u(B.a6G,A.cQ)
x(B.aW0,A.eJ)
x(B.aWm,A.eJ)
x(B.aWs,A.eJ)
x(B.aWw,A.eJ)
w(B.anb,A.hP)
x(B.aWk,A.eJ)})()
A.bo(b.typeUniverse,JSON.parse('{"ahd":{"I":[],"e":[]},"ahX":{"I":[],"e":[]},"adk":{"I":[],"e":[]},"Kp":{"I":[],"e":[]},"ahe":{"a_":["ahd"],"eJ":[]},"ahY":{"a_":["ahX"],"eJ":[]},"afb":{"C":[],"e":[]},"agc":{"C":[],"e":[]},"ajT":{"C":[],"e":[]},"alH":{"C":[],"e":[]},"aln":{"C":[],"e":[]},"aIW":{"C":[],"e":[]},"adl":{"a_":["adk"],"eJ":[]},"Wg":{"I":[],"e":[]},"Yz":{"C":[],"e":[]},"aiV":{"a_":["Wg"],"eJ":[]},"aHn":{"aX":[]},"a6D":{"I":[],"e":[]},"aM8":{"a_":["a6D"],"eJ":[]},"a6G":{"cQ":["yK"],"aX":[]},"aBe":{"C":[],"e":[]}}'))
var y=(function rtii(){var x=A.A
return{D:x("cF"),r:x("F<~>"),k:x("o<l_>"),x:x("o<dU>"),G:x("o<Vh>"),v:x("o<fX>"),S:x("o<+at,partner(a8,c)>"),I:x("o<+arrived,event,number,people(w,c,c?,w?)>"),s:x("o<c>"),p:x("o<e>"),j:x("r<@>"),f:x("a4<@,@>"),w:x("dq"),Y:x("Vh"),N:x("c"),n:x("ii<yK>"),J:x("kQ<mY>"),q:x("dd"),z:x("@"),t:x("r<Vh>?"),g:x("r<@>?"),X:x("Q?"),u:x("ayn?"),E:x("t7?"),H:x("~")}})();(function constants(){var x=a.makeConstList
D.ag1=new A.lo("D\xe1 entrada em",null)
D.cat=new A.O(!0,C.u,null,null,null,null,14,null,null,null,null,null,1.4,null,null,null,null,null,null,null,null,null,null,null,null,null)
D.cha=new A.z("Sem acesso \xe0 c\xe2mara. D\xe1 permiss\xe3o \xe0 \xc0 Nossa! nas defini\xe7\xf5es do telem\xf3vel.",null,D.cat,C.a5,null,null,null,null,null,null)
D.bNN=new A.G(C.jl,D.cha,null)
D.alr=new A.e8(C.E,null,null,D.bNN,null)
D.aqK=new A.lT(C.ce,!0,D.alr,null)
D.aqL=new A.lT(C.at,!0,null,null)
D.asj=new B.asG(0,0,"noDuplicates")
D.ask=new B.asG(1,1,"normal")
D.vN=new A.k8(0.5,0.5,null,null,C.be,null)
D.cnP=new A.z("Lanterna",null,C.c0,null,null,null,null,null,null,null)
D.aC8=new A.b3(1,C.ad,D.cnP,null)
D.aFO=new A.aV(C.ll,22,C.z,null,null,null)
D.aKN=new A.dU("O meu QR",0,!1,!1)
D.RH=new A.dU("Scannear",0,!1,!1)
D.bhx=x([D.aKN,D.RH],y.x)
D.cuo=new B.agc("Aponta a c\xe2mara para o QR que o parceiro te mostra.",null)
D.bTK=new B.Wg(420,!0,null,null)
D.bhR=x([D.cuo,C.R,D.bTK],y.p)
D.buD=x([C.uQ],y.k)
D.cxS=x([],y.k)
D.bBQ=x([],y.G)
D.aKO=new A.dU("Cobrar",0,!1,!1)
D.bG7=x([D.RH,D.aKO],y.x)
D.bMa=new A.K(16,2)
D.aEA=new A.b4(57911,"MaterialIcons",null,!1)
D.aEY=new A.aV(D.aEA,null,C.u,null,null,null)
D.bNg=new A.G(C.OO,D.aEY,null)
D.cjS=new A.z("Ainda n\xe3o tens eventos. Quando entrares num, aparece aqui.",null,C.c0,null,null,null,null,null,null,null)
D.bNE=new A.G(C.rf,D.cjS,null)
D.coO=new A.z("Sem marca\xe7\xf5es para hoje.",null,C.c0,null,null,null,null,null,null,null)
D.bOg=new A.G(C.bN,D.coO,null)
D.chi=new A.z("Entrada",null,C.fJ,null,null,null,null,null,null,null)
D.bOq=new A.G(F.Pj,D.chi,null)
D.ctp=new B.aHn(null)
D.arR=new A.tH(D.ctp,null,C.aX,null,null)
D.bTa=new A.ek(0,0,0,0,null,null,D.arR,null)
D.bUM=new A.R("Bilhete",!1)
D.bVh=new A.R("Organizas",!1)
D.bW4=new A.R("Por entrar",!1)
D.bWx=new A.R("Sem bilhete pago",!1)
D.cfk=new A.z("Este QR n\xe3o \xe9 da \xc0 Nossa!",null,null,null,null,null,null,null,null,null)
D.c2S=new A.bJ(D.cfk,null,null,null,null,null,null,null,null,null,null,null,null,C.W,!1,null,null,null,C.y,null)
D.c7T=new A.O(!0,C.z,null,null,null,null,20,C.B,null,null,null,null,1,null,null,null,null,null,null,null,null,null,null,null,null,null)
D.cbq=new A.O(!0,C.a1,null,null,null,null,13,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,C.cp,null,null)
D.ce2=new A.z("Sem liga\xe7\xe3o. Puxa para baixo para tentar outra vez.",null,C.c0,C.a5,null,null,null,null,null,null)
D.cmo=new A.z("Sem liga\xe7\xe3o",null,C.G,null,null,null,null,null,null,null)
D.cmQ=new A.z("\xc0 procura de um QR\u2026",null,C.hr,null,null,null,null,null,null,null)
D.cov=new A.z("Um QR para todos os eventos",null,C.G,null,null,null,null,null,null,null)
D.csl=new B.adk(null)
D.csy=new B.Yz(null)
D.cup=new B.agc("L\xea o QR de um cliente para ver a marca\xe7\xe3o e registar a chegada.",null)
D.cvy=new B.ahd(null)
D.cvN=new B.ahX(null)
D.cx7=new B.aln("S\xf3 funciona na tua conta",!1,null)})()};
(a=>{a["pOsOvl5nCIAvMThhHfcVBnj/lwE="]=a.current})($__dart_deferred_initializers__);