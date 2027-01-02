((a,b)=>{a[b]=a[b]||{}})(self,"$__dart_deferred_initializers__")
$__dart_deferred_initializers__.current=function(a,b,c,$){var J,A,C,B={
dIu(d){return new B.Ft(d,null)},
Ft:function Ft(d,e){this.d=d
this.a=e},
aLb:function aLb(){var _=this
_.w=$
_.x=null
_.y=!1
_.d=$
_.c=_.a=null},
cd5:function cd5(d){this.a=d},
ccY:function ccY(d){this.a=d},
ccZ:function ccZ(d){this.a=d},
cd_:function cd_(d,e){this.a=d
this.b=e},
cd3:function cd3(d){this.a=d},
cd4:function cd4(d){this.a=d},
cd0:function cd0(d){this.a=d},
cd1:function cd1(d,e){this.a=d
this.b=e},
cd2:function cd2(d,e){this.a=d
this.b=e},
cWC(d){var x=0,w=A.m(y.s),v,u,t,s,r,q,p,o,n,m
var $async$cWC=A.i(function(e,f){if(e===1)return A.j(f,w)
for(;;)switch(x){case 0:n=$.M().b
n===$&&A.b()
u=y.b
m=y.i
x=3
return A.d(n.az("get_partner_invite",A.U(["p_token",d],y.w,u),u),$async$cWC)
case 3:t=m.a(f)
n=J.a6(t)
if(n.ga1(t)){v=null
x=1
break}s=y.y.a(n.gI(t))
n=J.a6(s)
r=A.x(n.h(s,"partner_name_1"))
if(r==null)r=""
q=A.x(n.h(s,"partner_name_2"))
u=A.x(n.h(s,"inviter_name"))
p=u==null?null:C.f.C(u)
u=q==null||q.length===0?r:r+" & "+q
o=p==null||p.length===0?null:p
n=A.dF(n.h(s,"valid"))
v=new A.aPZ(o,u,n===!0)
x=1
break
case 1:return A.k(v,w)}})
return A.l($async$cWC,w)}},D,E,F
J=c[1]
A=c[0]
C=c[2]
B=a.updateHolder(c[8],B)
D=c[221]
E=c[223]
F=c[222]
B.Ft.prototype={
R(){return new B.aLb()}}
B.aLb.prototype={
ab(){this.am()
$.aC.ry$.push(new B.cd5(this))},
U4(){var x=0,w=A.m(y.r),v,u=2,t=[],s=this,r,q,p,o,n,m
var $async$U4=A.i(function(d,e){if(d===1){t.push(e)
x=u}for(;;)switch(x){case 0:if(s.y){x=1
break}q=s.gO()
p=q.Y(0,$.b8(),y.e)
if(p.a!==C.j5){q.Y(0,$.DQ().gaW(),y.v).sa3(0,s.a.d)
x=1
break}o=p.b
if((o==null?null:o.e)===C.dy){s.m(new B.ccY(s))
x=1
break}s.m(new B.ccZ(s))
u=4
x=7
return A.d(A.aY3(s.a.d),$async$U4)
case 7:q.a9($.cI())
q=s.c
if(q==null){x=1
break}A.aa(q).bK(0,"/evento",null)
u=2
x=6
break
case 4:u=3
m=t.pop()
r=A.ad(m)
if(s.c==null){x=1
break}s.m(new B.cd_(s,r))
x=6
break
case 3:x=2
break
case 6:case 1:return A.k(v,w)
case 2:return A.j(t.at(-1),w)}})
return A.l($async$U4,w)},
t(d){var x,w,v,u=this,t=null
if(u.gO().E($.b8(),y.e).a===C.j5){x=u.x
x=x==null?C.jZ:A.us(A.a([new A.fI("Voltar",new B.cd3(d),!1,t)],y.u),t,t,x,C.pp,"N\xe3o deu para entrar")}else{w=u.w
if(w===$){v=B.cWC(u.a.d)
u.w!==$&&A.aT()
u.w=v
w=v}x=A.aun(new B.cd4(u),w,y.s)}return A.cu(t,C.bt,A.bM(!0,new A.G(C.jl,A.bX(x,t,t),t),t,C.a4,!0),!0,t)}}
var z=a.updateTypes([])
B.cd5.prototype={
$1(d){return this.a.U4()},
$S:5}
B.ccY.prototype={
$0(){return this.a.x="Entra com a tua conta pessoal para organizar \u2014 a conta de parceiro \xe9 para o teu neg\xf3cio."},
$S:0}
B.ccZ.prototype={
$0(){return this.a.y=!0},
$S:0}
B.cd_.prototype={
$0(){var x,w,v=this.a
v.y=!1
x=this.b
w=x instanceof A.cK
if(w&&x.b==="P0002")x="Este link de convite n\xe3o \xe9 v\xe1lido."
else if(w&&x.b==="P0007")x="Este convite j\xe1 foi usado."
else x=w&&x.b==="P0008"?"Este convite expirou \u2014 pede um novo link.":"N\xe3o foi poss\xedvel aceitar o convite. Tenta novamente."
v.x=x},
$S:0}
B.cd3.prototype={
$0(){return A.aa(this.a).bK(0,"/home",null)},
$S:0}
B.cd4.prototype={
$2(d,e){var x,w,v,u,t,s,r,q=null
if(e.a!==C.oe)return C.jZ
x=e.b
if(x==null||!x.c)return A.us(A.a([new A.fI("Ir para o in\xedcio",new B.cd0(d),!1,q)],y.u),q,q,"Pode j\xe1 ter sido usado ou quem te convidou criou um novo. Pede-lhe um link novo para organizarem juntos.",C.pp,"Este convite j\xe1 n\xe3o \xe9 v\xe1lido")
w=x.b
v=x.a
u=v==null
t=!u?v+" convidou-te para organizarem o evento juntos.":"Convidam-te para organizar o evento com eles."
s=A.V(22)
r=y.u
s=A.t(q,A.u(A.a([D.cn0,C.O,A.f("Ficas com acesso ao evento para ajudarem a organizar, lado a lado. "+(u?"Quem te convidou":v)+" escolhe o que podes fazer.",q,q,q,q,D.c6p,q,q)],r),C.A,C.h,C.i),C.m,q,q,new A.J(C.u,q,q,s,C.d4,q,C.x),q,q,q,C.dd,q,q,q)
v=this.a
return A.us(A.a([new A.fI("Criar conta",new B.cd1(v,d),!1,q),new A.ao(A.fz(F.K5,new B.cd2(v,d),q),q)],r),s,"CONVITE PARA ORGANIZAR",t,C.a32,w)},
$S:1513}
B.cd0.prototype={
$0(){return A.aa(this.a).bK(0,"/welcome",null)},
$S:0}
B.cd1.prototype={
$0(){var x=this.a
x.gO().Y(0,$.DQ().gaW(),y.v).sa3(0,x.a.d)
A.aa(this.b).ad("/register?role=couple",null,y.q)},
$S:0}
B.cd2.prototype={
$0(){var x=this.a
x.gO().Y(0,$.DQ().gaW(),y.v).sa3(0,x.a.d)
A.aa(this.b).ad("/login",null,y.q)},
$S:0};(function inheritance(){var x=a.inherit,w=a.inheritMany
x(B.Ft,A.dB)
x(B.aLb,A.dw)
x(B.cd5,A.bn)
w(A.bL,[B.ccY,B.ccZ,B.cd_,B.cd3,B.cd0,B.cd1,B.cd2])
x(B.cd4,A.cd)})()
A.bo(b.typeUniverse,JSON.parse('{"Ft":{"I":[],"e":[]},"aLb":{"a_":["Ft"]}}'))
var y=(function rtii(){var x=A.A
return{e:x("cF"),u:x("o<e>"),i:x("r<@>"),y:x("a4<c,@>"),v:x("BR"),w:x("c"),b:x("@"),q:x("Q?"),s:x("+inviterName,names,valid(c?,c,B)?"),r:x("~")}})();(function constants(){D.c6p=new A.O(!0,C.z,null,null,null,null,17,null,null,null,null,null,1.5,null,null,null,null,null,null,null,null,null,null,null,null,null)
D.cn0=new A.z("O QUE ISTO SIGNIFICA",null,E.abU,null,null,null,null,null,null,null)})()};
(a=>{a["nccZZsBANKvdpY/S4Eu5Hft6xuQ="]=a.current})($__dart_deferred_initializers__);