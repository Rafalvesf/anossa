((a,b)=>{a[b]=a[b]||{}})(self,"$__dart_deferred_initializers__")
$__dart_deferred_initializers__.current=function(a,b,c,$){var J,A,C,E,B={
dIv(d){return new B.a5H(d,null)},
ddg(d){var x,w=C.l.aM(new A.a8(Date.now(),0,!1).cm(d).a,864e8)
if(w<=0)x="pediu hoje"
else x=w===1?"pediu ontem":"pediu h\xe1 "+w+" dias"
return x},
a5H:function a5H(d,e){this.d=d
this.a=e},
aLc:function aLc(d){var _=this
_.w=$
_.x=d
_.y=null
_.z=!1
_.d=$
_.c=_.a=null},
cd6:function cd6(d,e){this.a=d
this.b=e},
cd7:function cd7(d,e){this.a=d
this.b=e},
cd8:function cd8(d){this.a=d},
cdb:function cdb(d){this.a=d},
cdc:function cdc(d){this.a=d},
cdd:function cdd(d){this.a=d},
cde:function cde(d){this.a=d},
cda:function cda(d,e){this.a=d
this.b=e},
cdf:function cdf(d,e,f){this.a=d
this.b=e
this.c=f},
cdg:function cdg(d,e){this.a=d
this.b=e},
cd9:function cd9(d,e){this.a=d
this.b=e},
aNQ:function aNQ(d,e,f){this.e=d
this.f=e
this.a=f},
aQS:function aQS(d,e,f,g,h,i){var _=this
_.e=d
_.f=e
_.r=f
_.w=g
_.x=h
_.a=i},
cC0:function cC0(){},
cBU:function cBU(){},
cBV:function cBV(d,e){this.a=d
this.b=e},
cBW:function cBW(d,e){this.a=d
this.b=e},
cBX:function cBX(){},
cBY:function cBY(d){this.a=d},
cBZ:function cBZ(){},
cC_:function cC_(d){this.a=d},
aZ2(d,e,f){var x=0,w=A.m(y.H),v,u,t,s
var $async$aZ2=A.i(function(g,h){if(g===1)return A.j(h,w)
for(;;)switch(x){case 0:t=$.M()
s=t.b
s===$&&A.b()
v=y.z
x=2
return A.d(s.az("review_join_request",A.U(["p_request",d,"p_approve",e],y.N,v),v),$async$aZ2)
case 2:u=h
x=e&&f!=null&&typeof u=="string"?3:4
break
case 3:x=5
return A.d(t.b.S("guests").bd(0,A.U(["group_label",f],v,v)).V("id",u),$async$aZ2)
case 5:case 4:return A.k(null,w)}})
return A.l($async$aZ2,w)}},D
J=c[1]
A=c[0]
C=c[2]
E=c[283]
B=a.updateHolder(c[50],B)
D=c[369]
B.a5H.prototype={
R(){return new B.aLc(A.aM(y.N))}}
B.aLc.prototype={
LV(d,e,f){return this.blS(d,e,f)},
blS(d,e,f){var x=0,w=A.m(y.H),v=1,u=[],t=[],s=this,r,q,p,o,n,m
var $async$LV=A.i(function(g,h){if(g===1){u.push(h)
x=v}for(;;)switch(x){case 0:p=s.c.T(y.q).f
o=s.gO()
n=o.Y(0,$.hU().gaW(),y.E)
s.m(new B.cd6(s,d))
r=e?s.y:null
s.y=null
v=3
x=6
return A.d(B.aZ2(d.a,e,r),$async$LV)
case 6:o.a9($.a1j().$1(f))
x=e?7:8
break
case 7:x=9
return A.d(J.dCM(n,f),$async$LV)
case 9:case 8:o=d.c
p.a2(A.c1(null,null,null,null,null,C.y,null,A.f(e?o+" est\xe1 na lista de convidados.":"Pedido de "+o+" recusado.",null,null,null,null,null,null,null),null,C.W,null,null,null,null,null,null,null,null,null,null))
t.push(5)
x=4
break
case 3:v=2
m=u.pop()
if(s.c!=null)s.m(new B.cd7(s,d))
p.a2(C.eE)
t.push(5)
x=4
break
case 2:t=[1]
case 4:v=1
if(s.c!=null)s.m(new B.cd8(s))
x=t.pop()
break
case 5:return A.k(null,w)
case 1:return A.j(u.at(-1),w)}})
return A.l($async$LV,w)},
t(a0){var x,w,v,u,t,s,r,q,p,o,n,m,l,k,j,i=this,h=null,g=i.gO(),f=g.E($.cI(),y.v).b,e=f==null,d=e?h:f.a
if(d==null)x=E.ly
else{g=g.E($.a1j().$1(d),y.b)
g=g.gu(g)
x=g==null?E.ly:g}g=J.di(x,new B.cdb(i))
w=A.Y(g,g.$ti.i("D.E"))
v=A.dx(new A.a2(w,new B.cdc(i),A.a7(w).i("a2<1>")))
if(v==null)v=A.dx(w)
g=A.a([],y.S)
for(u=w.length,t=v==null,s=0;s<w.length;w.length===u||(0,A.H)(w),++s){r=w[s]
q=t?h:v.a
if(r.a!==q)g.push(r)}p=e?"":A.fD(f.gcn())
e=w.length
if(e===0)e=p
else{u=e===1?"pessoa quer":"pessoas querem"
u=""+e+" "+u+" entrar no "+p
e=u}u=y.p
e=A.a([C.dr,A.pZ("Pedidos para entrar",e)],u)
if(t)e.push(new A.cH("Pedidos",h,A.a([A.U0(A.a([new A.fV("Ver convidados",new B.cdd(a0),!0,h)],u),C.fP,"Respondeste a todos os pedidos. Os novos aparecem aqui.","Est\xe1 tudo tratado")],u),16,h))
else{t=v.a
t=A.a([new B.aQS(v,i.y,i.z,new B.cde(i),new B.cdf(i,v,d),new A.dc(t,y.O))],u)
q=g.length
if(q!==0){o=A.a([],u)
for(n=g.length,m=y.s,s=0;s<g.length;g.length===n||(0,A.H)(g),++s){r=g[s]
l=r.f
k=C.l.aM(0-l.b+1000*(Date.now()-l.a),864e8)
if(k<=0)l="pediu hoje"
else l=k===1?"pediu ontem":"pediu h\xe1 "+k+" dias"
l=A.a([l],m)
j=r.gAW()
if((j==null?0:j)>0)l.push("traz "+A.n(r.gAW()))
o.push(new A.kd(new B.aNQ(r,44,h),r.c,C.e.a_(l,", "),new A.re("Ver",new B.cdg(i,r),!1,h),!1,h,!1,h))}t.push(new A.cH("Outros pedidos ("+q+")",h,A.a([A.hg(o,0)],u),16,h))}C.e.n(e,t)}return A.cu(h,C.cF,A.ju(C.dk,40,e,h,!0,!1),!0,h)}}
B.aNQ.prototype={
b3(d,e){var x,w=this.e,v=w.b
if(v==null)x=null
else{v=e.E($.py().$1(v),y.m)
x=v.gu(v)}v=x==null?null:x.d
return new A.cl(w.c,this.f,v,!1,!0,null)}}
B.aQS.prototype={
b3(a2,a3){var x,w,v,u,t,s,r,q,p,o,n,m,l,k,j,i,h,g,f=this,e=null,d=f.e,a0=d.b,a1=a0==null
if(a1)x=e
else{a0=a3.E($.py().$1(a0),y.m)
x=a0.gu(a0)}a0=x==null
w=a0?e:x.gaci()
if(w==null){v=d.d
if(v==null)v=d.e
w=v==null?"":v}u=new B.cC0()
t=d.gAW()
v=A.V(22)
s=A.aO(C.be,C.K,1)
r=d.c
q=y.p
r=A.a([A.bX(new A.cl(r,76,a0?e:x.d,!1,!0,e),e,e),C.O,A.f(r,e,e,e,e,C.bZ,C.a5,e)],q)
if(w.length!==0)r.push(A.f(w,e,e,e,e,C.G,C.a5,e))
if(!a0||t!=null){p=A.a([],q)
o=!a0
if(o){n=x.as
m=n===1?"evento":"eventos"
C.e.n(p,A.a([u.$2(""+n,m),D.aaf],q))}if(o)C.e.n(p,A.a([u.$2(""+x.ch,"em comum"),D.aaf],q))
if(t!=null){o=t===0
n=o?"S\xf3":"+"+A.n(t)
p.push(u.$2(n,o?"vem sozinho":"traz"))}C.e.n(r,A.a([C.ag,A.y(p,C.r,e,C.bC,C.i,0,e)],q))}if(!a0&&x.ay.length!==0){a0=x.ay
p=y.r
o=A.a7(a0)
n=o.c
m=A.cN(a0,0,A.d9(3,"count",p),n).gA(0)
l=A.a([],q)
o=o.i("bv<1>")
k=0
for(;;){j=new A.bv(a0,0,3,o)
j.ck(a0,0,3,n)
if(!(k<j.gA(0)))break
i=new A.ba(C.u,2,C.K,-1)
j=a0[k]
l.push(new A.ek(k*22,e,e,e,e,e,A.t(e,new A.cl(j.b,28,j.c,!1,!0,e),C.m,e,e,new A.J(e,e,new A.dv(i,i,i,i),e,e,e,C.as),e,e,e,e,e,e,e),e));++k}o=A.az(A.bj(C.aj,l,C.y,C.aq,e),32,32+(m-1)*22)
n=A.cN(a0,0,A.d9(2,"count",p),n)
n=new A.av(n,new B.cBU(),n.$ti.i("av<aR.E,c>")).a_(0,", ")
a0=x.ch
a0=a0>2?" e mais "+(a0-2):""
C.e.n(r,A.a([C.R,C.cv,C.ag,A.y(A.a([o,C.a7,A.S(A.f("Em comum: "+n+a0,2,e,e,e,C.G,e,e),1)],q),C.r,e,C.h,C.i,0,e)],q))}a0=d.f
if(d.gay_()!=null){p=d.gay_()
p.toString
r.push(new A.iG(p+", "+B.ddg(a0),10,e))}else r.push(new A.iG(B.ddg(a0)[0].toUpperCase()+C.f.b5(B.ddg(a0),1),10,e))
r.push(C.R)
r.push(D.chN)
r.push(C.O)
a0=A.a([],q)
for(p=f.f,h=0;h<6;++h){g=D.bEH[h]
o=p===g
n=o?$.aJ:C.ab
o=o?C.u:C.z
a0.push(new A.ey(A.eg(C.E,A.f(g,e,e,e,e,new A.O(!0,o,e,e,e,e,14,C.B,e,e,e,e,e,e,e,e,e,e,e,e,e,e,e,e,e,e),e,e),e,C.aI,new A.cE(n,e,e,e,C.al),C.eM,e,38,e,C.c8,e),new B.cBV(f,g),g,e))}r.push(A.ex(C.bq,a0,C.m,C.bE,8,8))
if(!a1)r.push(new A.fV("Ver perfil",new B.cBW(a2,d),!0,e))
r.push(C.ag)
a0=f.r
a1=A.S(new A.fV("Recusar",a0?new B.cBX():new B.cBY(f),!0,e),1)
r.push(A.y(A.a([a1,C.a7,A.S(new A.fV("Aceitar",a0?new B.cBZ():new B.cC_(f),!1,e),1)],q),C.r,e,C.h,C.i,0,e))
return A.t(e,A.u(r,C.C,C.h,C.i),C.m,e,e,new A.J(C.u,e,s,v,e,e,C.x),e,e,C.mp,C.dd,e,e,e)}}
var z=a.updateTypes(["B(pU)"])
B.cd6.prototype={
$0(){var x=this.a
x.z=!0
x.x.D(0,this.b.a)
x.w=null},
$S:0}
B.cd7.prototype={
$0(){return this.a.x.L(0,this.b.a)},
$S:0}
B.cd8.prototype={
$0(){return this.a.z=!1},
$S:0}
B.cdb.prototype={
$1(d){return!this.a.x.v(0,d.a)},
$S:z+0}
B.cdc.prototype={
$1(d){var x=this.a,w=x.w
if(w===$)w=x.w=x.a.d
return d.a===w},
$S:z+0}
B.cdd.prototype={
$0(){return A.hS(this.a,!0)},
$S:0}
B.cde.prototype={
$1(d){var x=this.a
return x.m(new B.cda(x,d))},
$S:3}
B.cda.prototype={
$0(){var x=this.a,w=this.b
return x.y=x.y===w?null:w},
$S:0}
B.cdf.prototype={
$1(d){var x=this.c
x.toString
return this.a.LV(this.b,d,x)},
$S:11}
B.cdg.prototype={
$0(){var x=this.a
return x.m(new B.cd9(x,this.b))},
$S:0}
B.cd9.prototype={
$0(){var x=this.a
x.w=this.b.a
x.y=null},
$S:0}
B.cC0.prototype={
$2(d,e){var x=null
return A.u(A.a([A.f(d,x,x,x,x,C.Q,x,x),A.f(e,x,x,x,x,C.bJ,x,x)],y.p),C.r,C.h,C.i)},
$S:131}
B.cBU.prototype={
$1(d){return C.e.gI(d.b.split(" "))},
$S:429}
B.cBV.prototype={
$0(){return this.a.w.$1(this.b)},
$S:0}
B.cBW.prototype={
$0(){return A.aa(this.a).ad("/u/"+A.n(this.b.b),null,y.X)},
$S:0}
B.cBX.prototype={
$0(){},
$S:0}
B.cBY.prototype={
$0(){return this.a.x.$1(!1)},
$S:0}
B.cBZ.prototype={
$0(){},
$S:0}
B.cC_.prototype={
$0(){return this.a.x.$1(!0)},
$S:0};(function inheritance(){var x=a.inherit,w=a.inheritMany
x(B.a5H,A.dB)
x(B.aLc,A.dw)
w(A.bL,[B.cd6,B.cd7,B.cd8,B.cdd,B.cda,B.cdg,B.cd9,B.cBV,B.cBW,B.cBX,B.cBY,B.cBZ,B.cC_])
w(A.bn,[B.cdb,B.cdc,B.cde,B.cdf,B.cBU])
w(A.ep,[B.aNQ,B.aQS])
x(B.cC0,A.cd)})()
A.bo(b.typeUniverse,JSON.parse('{"a5H":{"I":[],"e":[]},"aLc":{"a_":["a5H"]},"aNQ":{"I":[],"e":[]},"aQS":{"I":[],"e":[]}}'))
var y=(function rtii(){var x=A.A
return{b:x("ap<r<pU>>"),m:x("ap<ur?>"),v:x("eO"),E:x("oC"),S:x("o<pU>"),s:x("o<c>"),p:x("o<e>"),N:x("c"),O:x("dc<c>"),q:x("dd"),z:x("@"),r:x("w"),X:x("Q?"),H:x("~")}})();(function constants(){var x=a.makeConstList
D.bEH=x(["Fam\xedlia","Amigos","Trabalho","Vizinhos","Escola / Faculdade","Outro"],y.s)
D.aaf=new A.bC(22,null,null,null)
D.chN=new A.z("Quem \xe9 para voc\xeas?",null,C.G,null,null,null,null,null,null,null)})()};
(a=>{a["/gKFcW3SFyJXl+ccxd/Rrl9yGnY="]=a.current})($__dart_deferred_initializers__);