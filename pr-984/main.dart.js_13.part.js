((a,b)=>{a[b]=a[b]||{}})(self,"$__dart_deferred_initializers__")
$__dart_deferred_initializers__.current=function(a,b,c,$){var J,A,C,B={
duL(d){if(D.bZT.v(0,d))return"no "+d
if(D.bZS.v(0,d))return"na "+d
if(D.c_o.v(0,d))return"nos "+d
return"em "+d},
e1d(d){var x,w,v,u,t,s,r,q,p,o,n,m,l,k,j="P\xf4r",i="Feito"
if(d.z)x="em todo o pa\xeds"
else{w=A.a([],y.s)
v=d.x
if(v.length!==0)w.push(B.duL(v))
v=d.y
if(v!=null)w.push("at\xe9 "+A.n(v)+" km")
x=C.e.a_(w,", ")}w=d.Q
u=w.length===0?"":C.e.gI(w)
w=d.c
v=d.a
t=v?new A.a2(A.a([u,x],y.s),new B.d02(),y.U).a_(0," "):"O nome, o que fazes e onde"
s=d.b
r=s?i:"O teu log\xf3tipo ou uma foto tua"
q=w>=3
if(q)w=""+w+" fotos"
else w=w===0?"A primeira \xe9 a capa do cart\xe3o":"Faltam "+(3-w)+" de 3 fotos"
p=d.d
o=p?i:"O que fazes, em 50 letras ou mais"
n=d.e
m=n?i:"Com pre\xe7o recebes mais pedidos"
l=d.f
if(l&&d.r)k=i
else k=l?"Falta o IBAN e ativar os pagamentos":"NIF e IBAN"
l=l&&d.r
return A.a([new A.lA("Nome, categoria e zona",t,v,j,C.z1),new A.lA("Foto de perfil",r,s,j,C.a3P),new A.lA("Fotos do teu trabalho",w,q,"Juntar",C.a3Q),new A.lA("Descri\xe7\xe3o",o,p,j,C.z1),new A.lA("Pre\xe7os",m,n,j,C.HO),new A.lA("Dados banc\xe1rios",k,l,j,C.HP)],y.S)},
d02:function d02(){},
dmF(d){return new B.BN(d,null)},
BN:function BN(d,e){this.d=d
this.a=e},
aib:function aib(d,e,f,g){var _=this
_.w=$
_.x=!1
_.y=d
_.z=e
_.Q=f
_.as=g
_.at=null
_.ax="50 km"
_.ch=_.ay=null
_.d=$
_.c=_.a=null},
cs1:function cs1(d,e,f){this.a=d
this.b=e
this.c=f},
cs0:function cs0(d,e){this.a=d
this.b=e},
csg:function csg(d){this.a=d},
csf:function csf(d,e){this.a=d
this.b=e},
csd:function csd(d){this.a=d},
cse:function cse(){},
cs6:function cs6(d,e,f){this.a=d
this.b=e
this.c=f},
crY:function crY(d){this.a=d},
crZ:function crZ(d){this.a=d},
cs_:function cs_(d){this.a=d},
cs3:function cs3(d){this.a=d},
cs2:function cs2(){},
cs4:function cs4(d){this.a=d},
csc:function csc(d){this.a=d},
cs9:function cs9(d){this.a=d},
cs8:function cs8(d,e){this.a=d
this.b=e},
csa:function csa(d){this.a=d},
cs7:function cs7(d,e){this.a=d
this.b=e},
csb:function csb(d){this.a=d},
cs5:function cs5(d){this.a=d},
aFg:function aFg(d){this.a=d},
bLF:function bLF(d){this.a=d},
bLG:function bLG(d){this.a=d},
atV:function atV(d,e){this.c=d
this.a=e},
pN:function pN(d,e,f){this.c=d
this.d=e
this.a=f},
TY:function TY(d,e,f,g,h){var _=this
_.c=d
_.d=e
_.e=f
_.r=g
_.a=h},
baE:function baE(d){this.a=d},
baD:function baD(d,e){this.a=d
this.b=e}},D,E,F,G,H
J=c[1]
A=c[0]
C=c[2]
B=a.updateHolder(c[4],B)
D=c[496]
E=c[445]
F=c[170]
G=c[497]
H=c[492]
B.BN.prototype={
R(){var x=$.ac()
return new B.aib(new A.aK(C.aw,x),new A.aK(C.aw,x),E.XY,A.a([],y.s))}}
B.aib.prototype={
ab(){var x,w,v,u=this
u.am()
x=u.gO().Y(0,$.b8(),y.D).b
w=x==null
v=w?null:x.r
u.w=v===!0?3:C.l.a7(u.a.d,0,3)
v=w?null:x.x
if(v==null)v=""
u.y.sbo(0,v)
if(!w&&J.ef(x.as))u.z.sbo(0,J.fk(x.as))
A.js(u.gbbE(),y.H)},
U9(){var x=0,w=A.m(y.H),v,u=2,t=[],s=this,r,q,p,o,n,m
var $async$U9=A.i(function(d,e){if(d===1){t.push(e)
x=u}for(;;)switch(x){case 0:u=4
p=s.gO()
x=7
return A.d(p.Y(0,$.tp().gaW(),y.r).OP(),$async$U9)
case 7:r=e
if(s.c==null){x=1
break}p=p.Y(0,$.b8(),y.D).b
o=p==null?null:p.Q
q=o==null?C.ae:o
s.m(new B.cs1(s,r,q))
u=2
x=6
break
case 4:u=3
m=t.pop()
x=6
break
case 3:x=2
break
case 6:case 1:return A.k(v,w)
case 2:return A.j(t.at(-1),w)}})
return A.l($async$U9,w)},
q(){var x=this.y,w=$.ac()
x.U$=w
x.X$=0
x=this.z
x.U$=w
x.X$=0
this.a8()},
Lg(d){return this.m(new B.cs0(this,d))},
bqD(d){this.m(new B.csf(this,J.d9c(this.Q,new B.csg(d))))},
gbjl(){if(this.as.length===0)return""
return J.d9d(this.Q,new B.csd(this),new B.cse()).b},
gDt(){var x,w=this.at
if(w!=null){x=w.f
return x.length!==0?x:w.a}return C.f.C(this.z.a.a)},
Lm(){var x=0,w=A.m(y.H),v,u=this,t,s
var $async$Lm=A.i(function(d,e){if(d===1)return A.j(e,w)
for(;;)switch(x){case 0:x=3
return A.d(new A.m1().pE(C.fw),$async$Lm)
case 3:s=e
if(s==null){x=1
break}x=4
return A.d(s.jw(),$async$Lm)
case 4:t=e
if(u.c==null){x=1
break}u.m(new B.cs6(u,s,t))
case 1:return A.k(v,w)}})
return A.l($async$Lm,w)},
rF(){var x=0,w=A.m(y.H),v,u=2,t=[],s=[],r=this,q,p,o,n,m,l,k,j,i,h,g,f,e,d,a0,a1
var $async$rF=A.i(function(a2,a3){if(a2===1){t.push(a3)
x=u}for(;;)switch(x){case 0:d=r.ay
if(d==null){x=1
break}r.m(new B.crY(r))
u=4
i=r.gO()
h=$.b8()
q=i.Y(0,h.gaW(),y.A)
x=q.x!=null?7:8
break
case 7:x=9
return A.d(q.pb(),$async$rF)
case 9:case 8:p=C.f.C(r.y.a.a)
o=i.Y(0,$.tp().gaW(),y.r)
g=y.D
f=i.Y(0,h,g).b
f=f==null?null:f.b
x=C.f.C(f==null?"":f).length===0?10:11
break
case 10:x=12
return A.d(q.HH(p),$async$rF)
case 12:case 11:f=J.di(r.Q,new B.crZ(r))
f=A.Y(f,f.$ti.i("D.E"))
x=13
return A.d(o.yU(f),$async$rF)
case 13:x=14
return A.d(o.yE(d),$async$rF)
case 14:n=r.ax==="Todo o pa\xeds"
m=A.a([],y.s)
if(r.gDt().length!==0)J.b2(m,r.gDt())
f=n?null:A.e2(C.e.gI(r.ax.split(" ")),null)
x=15
return A.d(o.bJA(p,f,m,n),$async$rF)
case 15:g=i.Y(0,h,g).b
l=g==null?null:g.a
k=r.at
x=l!=null&&k!=null?16:17
break
case 16:u=19
x=22
return A.d(F.aZc(l,k.aG7()),$async$rF)
case 22:i.a9($.b_a())
u=4
x=21
break
case 19:u=18
a0=t.pop()
x=21
break
case 18:x=4
break
case 21:case 17:x=23
return A.d(q.Y4(),$async$rF)
case 23:i.a9($.DN())
if(r.c!=null)r.Lg(3)
s.push(6)
x=5
break
case 4:u=3
a1=t.pop()
m=A.ad(a1)
if(m instanceof A.wC){j=m
m=r.c
if(m!=null)m.T(y.q).f.a2(A.c1(null,null,null,null,null,C.y,null,A.f(j.a,null,null,null,null,null,null,null),null,C.W,null,null,null,null,null,null,null,null,null,null))}else{m=r.c
if(m!=null)m.T(y.q).f.a2(D.c3p)}s.push(6)
x=5
break
case 3:s=[2]
case 5:u=2
if(r.c!=null)r.m(new B.cs_(r))
x=s.pop()
break
case 6:case 1:return A.k(v,w)
case 2:return A.j(t.at(-1),w)}})
return A.l($async$rF,w)},
t(d){var x,w=this,v=w.w
v===$&&A.b()
switch(v){case 0:x=w.bhB()
break
case 1:x=w.biY()
break
case 2:x=w.biw()
break
default:x=D.csr
break}return new A.rT(v,v,x,null)},
bhB(){var x,w,v,u=this,t=null,s=u.y,r=C.f.C(s.a.a).length!==0&&u.as.length!==0,q=A.aM(y.N)
for(x=J.a9(u.Q),w=u.as;x.p();){v=x.gB(x)
if(C.e.v(w,v.a))q.D(0,v.b)}s=A.yd(t,!1,s,t,"O nome que os clientes veem",t,!1,t,new B.cs3(u),t,t)
if(J.dl(u.Q))q=D.c1D
else{x=A.a([],y.s)
for(w=J.a9(u.Q);w.p();)x.push(w.gB(w).b)
q=new B.TY(x,q,3,u.gbqC(),t)}q=A.u(A.a([new B.pN("Nome do neg\xf3cio",s,t),C.hm,new B.pN("O que fazes (at\xe9 3)",q,t)],y.p),C.C,C.h,C.i)
return A.rc(t,"\xc0 Nossa!",!1,q,new A.nO("Continuar",r?new B.cs4(u):t,!1,t),3,0,t,t,t,t,C.u,"Como se chama o teu neg\xf3cio?",t)},
biY(){var x,w=this,v=null,u=w.at,t=A.a1t(!0,w.z,v,!1,"Cidade ou morada",v,new B.cs9(w),"Onde est\xe1s?"),s=A.V(22),r=u==null
if((r?v:u.w)!=null){x=(r?v:u.x)!=null
r=x}else r=!1
t=A.u(A.a([new B.pN("Onde est\xe1s",t,v),C.R,A.Ax(s,r?new A.uQ(w.gDt(),v,u.w,u.x,170,v):A.t(C.E,D.aFD,C.m,C.ab,v,v,v,170,v,v,v,v,v)),C.hm,new B.pN("Deslocas-te at\xe9",new B.TY(D.bFM,A.eF([w.ax],y.N),2,new B.csa(w),v),v)],y.p),C.C,C.h,C.i)
return A.rc(v,"\xc0 Nossa!",!1,t,new A.nO("Continuar",w.gDt().length!==0?new B.csb(w):v,!1,v),3,1,v,v,new B.csc(w),v,C.u,"Onde trabalhas?",v)},
biw(){var x,w,v,u,t,s=this,r=null,q=C.f.C(s.y.a.a),p=s.ch,o=s.gbjl(),n=A.a([],y.s)
if(o.length!==0)n.push(o)
if(s.gDt().length!==0)n.push(B.duL(s.gDt()))
x=C.e.a_(n," ")
n=A.aO(C.z,C.K,1.5)
w=p==null
v=w?r:A.dF2(C.b9,new A.By(p,1),r)
u=w?D.aG0:r
t=y.p
n=A.aq(A.az(A.bj(C.aj,A.a([A.t(C.E,u,C.m,r,r,new A.J(C.u,v,n,r,r,r,C.as),r,180,r,r,r,r,180),A.bN(4,A.t(C.E,H.Fj,C.m,r,r,C.iz,r,44,r,r,r,r,44),r,r,r,4,r,r)],t),C.y,C.aq,r),180,180),s.gbiF(),"Escolher foto de perfil")
v=A.ea(A.V(22),C.b6)
u=A.a([],t)
if(!w)u.push(A.a2L(A.avk(p,!1,C.b9,!1,44,44)))
else u.push(new A.cl(q.length===0?"?":q,44,r,!1,!0,r))
u.push(C.a3)
w=A.a([A.y(A.a([new A.cG(1,C.aR,A.f(q,1,C.N,r,r,C.Q,r,r),r),C.ca,A.b_(C.ia,$.aJ,r,r,18)],t),C.r,r,C.h,C.i,0,r)],t)
if(x.length!==0)w.push(A.f(x,1,C.N,r,r,C.G,r,r))
u.push(A.S(A.u(w,C.A,C.h,C.I),1))
n=A.u(A.a([n,C.br,A.t(r,A.y(u,C.r,r,C.h,C.i,0,r),C.m,r,r,new A.cE(C.u,r,r,r,v),r,r,r,C.dD,r,r,r)],t),C.r,C.h,C.I)
w=s.x
return A.rc(r,"\xc0 Nossa!",!0,n,new A.nO("Criar o meu perfil",s.ay==null?r:s.gbhA(),w,r),3,2,r,r,new B.cs5(s),r,C.u,"A tua foto de perfil",r)}}
B.aFg.prototype={
b3(d,e){var x,w,v,u,t,s,r,q,p,o,n,m=null,l=e.E($.DN(),y.i),k=l.gu(l)
if(k==null)x=D.bCE
else{l=A.a([],y.s)
for(w=B.e1d(k),v=0;v<6;++v){u=w[v]
if(!u.c)l.push(u.a)}x=l}t=x.length
l=t===0
if(l)w="O teu perfil est\xe1 criado e completo. J\xe1 podes pedir a verifica\xe7\xe3o."
else w="O teu perfil est\xe1 criado. Completa "+(t===1?"este passo":"estes "+t+" passos")+" e pede a verifica\xe7\xe3o."
s=y.p
r=A.a([],s)
if(t>0){q=A.ea(A.V(18),C.b6)
p=A.a([],s)
for(o=x.length,v=0;v<x.length;x.length===o||(0,A.H)(x),++v){u=x[v]
n=new A.ba(C.cm,2,C.K,-1)
p.push(new A.bC(m,40,A.y(A.a([A.t(m,m,C.m,m,m,new A.J(m,m,new A.dv(n,n,n,n),m,m,m,C.as),m,20,m,m,m,m,20),C.af,A.f(u,m,m,m,m,C.bV,m,m)],s),C.r,m,C.h,C.i,0,m),m))}C.e.n(r,A.a([A.t(m,A.u(p,C.r,C.h,C.i),C.m,m,m,new A.cE(C.u,m,m,m,q),m,m,m,G.P6,m,m,m),C.hm],s))}l=l?"Pedir a verifica\xe7\xe3o":"Completar o perfil"
r.push(new A.nO(l,new B.bLF(d),!1,m))
return A.rc(w,"\xc0 Nossa!",!0,D.aCW,A.u(r,C.C,C.h,C.I),3,2,new A.tT("Preferes fazer depois?","Ir para o In\xedcio",new B.bLG(d),m),m,m,m,C.u,"J\xe1 est\xe1 quase!",m)}}
B.atV.prototype={
t(d){var x=null
return A.f(this.c.toUpperCase(),x,x,x,x,C.aA,x,x)}}
B.pN.prototype={
t(d){return A.u(A.a([new B.atV(this.c,null),C.O,this.d],y.p),C.C,C.h,C.I)}}
B.TY.prototype={
t(d){return A.j8(new B.baE(this))}}
var z=a.updateTypes(["F<~>()","~(c)"])
B.d02.prototype={
$1(d){return d.length!==0},
$S:7}
B.cs1.prototype={
$0(){var x,w,v=this.a,u=this.b
v.Q=u
for(u=J.a9(u),w=this.c,v=v.as;u.p();){x=u.gB(u)
if(C.e.v(w,x.b)&&v.length<3)v.push(x.a)}},
$S:0}
B.cs0.prototype={
$0(){return this.a.w=this.b},
$S:0}
B.csg.prototype={
$1(d){return d.b===this.a},
$S:94}
B.csf.prototype={
$0(){var x=this.a,w=x.as,v=this.b.a
if(C.e.v(w,v))C.e.L(w,v)
else if(w.length<3)w.push(v)
else x.c.T(y.q).f.a2(D.c3h)},
$S:0}
B.csd.prototype={
$1(d){return d.a===C.e.gI(this.a.as)},
$S:94}
B.cse.prototype={
$0(){return D.bPC},
$S:1544}
B.cs6.prototype={
$0(){var x=this.a
x.ay=this.b
x.ch=this.c},
$S:0}
B.crY.prototype={
$0(){return this.a.x=!0},
$S:0}
B.crZ.prototype={
$1(d){return C.e.v(this.a.as,d.a)},
$S:94}
B.cs_.prototype={
$0(){return this.a.x=!1},
$S:0}
B.cs3.prototype={
$1(d){return this.a.m(new B.cs2())},
$S:3}
B.cs2.prototype={
$0(){},
$S:0}
B.cs4.prototype={
$0(){return this.a.Lg(1)},
$S:0}
B.csc.prototype={
$0(){return this.a.Lg(0)},
$S:0}
B.cs9.prototype={
$1(d){var x=this.a
return x.m(new B.cs8(x,d))},
$S:145}
B.cs8.prototype={
$0(){return this.a.at=this.b},
$S:0}
B.csa.prototype={
$1(d){var x=this.a
return x.m(new B.cs7(x,d))},
$S:3}
B.cs7.prototype={
$0(){return this.a.ax=this.b},
$S:0}
B.csb.prototype={
$0(){return this.a.Lg(2)},
$S:0}
B.cs5.prototype={
$0(){return this.a.Lg(1)},
$S:0}
B.bLF.prototype={
$0(){return A.aa(this.a).bK(0,"/partner-home",null)},
$S:0}
B.bLG.prototype={
$0(){return A.aa(this.a).bK(0,"/partner-home",null)},
$S:0}
B.baE.prototype={
$2(d,e){var x,w,v,u,t,s,r,q=null,p=this.a,o=p.e,n=(e.b-8*(o-1))/o
o=A.a([],y.p)
for(x=p.c,w=x.length,v=p.d,u=0;u<x.length;x.length===w||(0,A.H)(x),++u){t=x[u]
s=v.v(0,t)?C.z:C.u
r=v.v(0,t)?C.u:C.z
o.push(new A.bC(n,q,new A.ey(A.eg(C.E,A.f(t,1,C.N,q,q,new A.O(!0,r,q,q,q,q,14,C.B,q,q,q,q,q,q,q,q,q,q,q,q,q,q,q,q,q,q),C.a5,q),q,C.aI,new A.cE(s,q,q,q,C.pR),C.c7,q,44,q,C.l8,q),new B.baD(p,t),t,q),q))}return A.ex(C.bq,o,C.m,C.bE,8,8)},
$S:271}
B.baD.prototype={
$0(){return this.a.r.$1(this.b)},
$S:0};(function installTearOffs(){var x=a._instance_0u,w=a._instance_1u
var v
x(v=B.aib.prototype,"gbbE","U9",0)
w(v,"gbqC","bqD",1)
x(v,"gbiF","Lm",0)
x(v,"gbhA","rF",0)})();(function inheritance(){var x=a.inheritMany,w=a.inherit
x(A.bn,[B.d02,B.csg,B.csd,B.crZ,B.cs3,B.cs9,B.csa])
w(B.BN,A.dB)
w(B.aib,A.dw)
x(A.bL,[B.cs1,B.cs0,B.csf,B.cse,B.cs6,B.crY,B.cs_,B.cs2,B.cs4,B.csc,B.cs8,B.cs7,B.csb,B.cs5,B.bLF,B.bLG,B.baD])
w(B.aFg,A.ep)
x(A.C,[B.atV,B.pN,B.TY])
w(B.baE,A.cd)})()
A.bo(b.typeUniverse,JSON.parse('{"BN":{"I":[],"e":[]},"aib":{"a_":["BN"]},"aFg":{"I":[],"e":[]},"atV":{"C":[],"e":[]},"pN":{"C":[],"e":[]},"TY":{"C":[],"e":[]}}'))
var y=(function rtii(){var x=A.A
return{i:x("ap<yR?>"),A:x("om"),D:x("cF"),M:x("e0<c>"),S:x("o<lA>"),s:x("o<c>"),p:x("o<e>"),r:x("q7"),N:x("c"),U:x("a2<c>"),q:x("dd"),H:x("~")}})();(function constants(){var x=a.makeConstList
D.aCW=new A.B_(C.fP,200,null)
D.aFD=new A.aV(C.fu,32,C.a1,null,null,null)
D.aG0=new A.aV(C.i9,40,C.a1,null,null,null)
D.bCE=x(["Fotos do teu trabalho","Pre\xe7os","Dados banc\xe1rios"],y.s)
D.bFM=x(["10 km","25 km","50 km","Todo o pa\xeds"],y.s)
D.bPC=new A.ic("","","")
D.bLA={Maia:0,Amadora:1,"Figueira da Foz":2,"P\xf3voa de Varzim":3,"Covilh\xe3":4,Guarda:5,"Nazar\xe9":6,Ericeira:7,Madeira:8,Trofa:9,"Lourinh\xe3":10,Batalha:11,"Goleg\xe3":12}
D.bZS=new A.e0(D.bLA,13,y.M)
D.bLW={Porto:0,Funchal:1,Algarve:2,Cartaxo:3,Entroncamento:4,Montijo:5,Seixal:6,Barreiro:7}
D.bZT=new A.e0(D.bLW,8,y.M)
D.bLJ={"A\xe7ores":0}
D.c_o=new A.e0(D.bLJ,1,y.M)
D.c1D=new A.lf(null,148,20,C.hA,0,null)
D.chA=new A.z("Escolhe at\xe9 3.",null,null,null,null,null,null,null,null,null)
D.c3h=new A.bJ(D.chA,null,null,null,null,null,null,null,null,null,null,null,null,C.W,!1,null,null,null,C.y,null)
D.ce3=new A.z("N\xe3o foi poss\xedvel criar o perfil. Tenta novamente.",null,null,null,null,null,null,null,null,null)
D.c3p=new A.bJ(D.ce3,null,null,null,null,null,null,null,null,null,null,null,null,C.W,!1,null,null,null,C.y,null)
D.csr=new B.aFg(null)})()};
(a=>{a["/1QKe8jlPC6qo3eO5VgeeUH9lmo="]=a.current})($__dart_deferred_initializers__);