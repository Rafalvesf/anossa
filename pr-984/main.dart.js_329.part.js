((a,b)=>{a[b]=a[b]||{}})(self,"$__dart_deferred_initializers__")
$__dart_deferred_initializers__.current=function(a,b,c,$){var A,D,E,B={
dUO(d){var x
switch(d.a){case 0:x="gallery_photo"
break
case 1:x="gallery_comment"
break
case 2:x="group_message"
break
case 3:x="message"
break
default:x=null}return x},
ddz(d){var x
A:{if(C.a8B===d){x="fotografia"
break A}if(C.Ix===d){x="coment\xe1rio"
break A}if(C.Iy===d||C.tH===d){x="mensagem"
break A}x=null}return x},
xl(d,e,f,g,h,i,j){var x=0,w=A.m(y.v),v,u,t,s,r
var $async$xl=A.i(function(k,l){if(k===1)return A.j(l,w)
for(;;)switch(x){case 0:s=e.Y(0,$.b8(),y.e).b
r=s==null?null:s.a
s=g!=null
if(s&&g===r){x=1
break}u=h==null||D.f.C(h).length===0?"esta pessoa":D.f.C(h)
x=3
return A.d(A.bx(null,new B.d6H(i,f,g,u),!1,d,!0,!1,null,y.w),$async$xl)
case 3:t=l
if(d.e==null){x=1
break}x=t==="report"?4:5
break
case 4:x=6
return A.d(B.aXV(d,i,j),$async$xl)
case 6:case 5:x=t==="block"&&s&&d.e!=null?7:8
break
case 7:x=9
return A.d(G.aXy(d,e,g,u),$async$xl)
case 9:case 8:case 1:return A.k(v,w)}})
return A.l($async$xl,w)},
aXV(d,e,f){return B.dWO(d,e,f)},
dWO(d,e,f){var x=0,w=A.m(y.v),v,u=2,t=[],s,r,q,p,o,n,m
var $async$aXV=A.i(function(g,h){if(g===1){t.push(h)
x=u}for(;;)switch(x){case 0:o=y.w
x=3
return A.d(A.bx(null,new B.cT7(e),!1,d,!0,!1,null,o),$async$aXV)
case 3:n=h
if(n==null){x=1
break}s=null
u=5
r=$.M().b
r===$&&A.b()
q=y.b
x=8
return A.d(r.az("report_content",A.U(["p_kind",B.dUO(e),"p_target",f,"p_reason",n],o,q),q),$async$aXV)
case 8:s="Obrigado. A equipa vai rever esta "+B.ddz(e)+" em menos de 24 horas."
u=2
x=7
break
case 5:u=4
m=t.pop()
s="N\xe3o foi poss\xedvel enviar a den\xfancia. Tenta outra vez."
x=7
break
case 4:x=2
break
case 7:if(d.e!=null)d.T(y.q).f.a2(A.c1(null,null,null,null,null,D.y,null,A.f(s,null,null,null,null,null,null,null),null,D.W,null,null,null,null,null,null,null,null,null,null))
case 1:return A.k(v,w)
case 2:return A.j(t.at(-1),w)}})
return A.l($async$aXV,w)},
Wy:function Wy(d,e){this.a=d
this.b=e},
d6H:function d6H(d,e,f,g){var _=this
_.a=d
_.b=e
_.c=f
_.d=g},
d6E:function d6E(d){this.a=d},
d6F:function d6F(d){this.a=d},
d6G:function d6G(d){this.a=d},
cT7:function cT7(d){this.a=d},
cT6:function cT6(d,e){this.a=d
this.b=e}},C,F,G
A=c[0]
D=c[2]
E=c[469]
B=a.updateHolder(c[178],B)
C=c[260]
F=c[303]
G=c[188]
B.Wy.prototype={
K(){return"ReportKind."+this.b}}
var z=a.updateTypes([])
B.d6H.prototype={
$1(d){var x=this,w=null,v=A.a([A.jV(!1,w,w,w,!0,w,w,w,!0,w,C.QU,w,w,w,w,new B.d6E(d),!1,w,w,w,w,w,w,w,A.f("Denunciar "+B.ddz(x.a),w,w,w,w,C.cbv,w,w),w,w,w)],y.u)
if(x.b&&x.c!=null)v.push(A.jV(!1,w,w,w,!0,w,w,w,!0,w,C.aFM,w,w,w,w,new B.d6F(d),!1,w,w,w,w,w,C.cew,w,A.f("Bloquear "+x.d,w,w,w,w,D.hp,w,w),w,w,w))
v.push(A.jV(!1,w,w,w,!0,w,w,w,!0,w,C.aFq,w,w,w,w,new B.d6G(d),!1,w,w,w,w,w,w,w,D.dg,w,w,w))
return A.bM(!0,new A.G(D.bX,A.u(v,D.r,D.h,D.I),w),w,D.a4,!0)},
$S:30}
B.d6E.prototype={
$0(){return A.ag(this.a,!1).ae("report")},
$S:0}
B.d6F.prototype={
$0(){return A.ag(this.a,!1).ae("block")},
$S:0}
B.d6G.prototype={
$0(){return A.ag(this.a,!1).bb()},
$S:0}
B.cT7.prototype={
$1(d){var x,w,v=null,u=A.a([new A.G(C.avx,A.f("Porque queres denunciar esta "+B.ddz(this.a)+"?",v,v,v,v,F.acd,v,v),v),C.bP6],y.u)
for(x=0;x<6;++x){w=C.bxw[x]
u.push(A.jV(!1,v,v,v,!0,v,v,v,!0,v,v,v,v,v,v,new B.cT6(d,w),!1,v,v,v,v,v,v,v,A.f(w.b,v,v,v,v,v,v,v),v,v,v))}return A.bM(!0,new A.G(D.bX,A.u(u,D.C,D.h,D.I),v),v,D.a4,!0)},
$S:30}
B.cT6.prototype={
$0(){return A.ag(this.a,!1).ae(this.b.a)},
$S:0};(function inheritance(){var x=a.inherit,w=a.inheritMany
x(B.Wy,A.f9)
w(A.bn,[B.d6H,B.cT7])
w(A.bL,[B.d6E,B.d6F,B.d6G,B.cT6])})()
var y={e:A.A("cF"),u:A.A("o<e>"),w:A.A("c"),q:A.A("dd"),b:A.A("@"),v:A.A("~")};(function constants(){var x=a.makeConstList
C.OP=new A.Z(0,0,0,2)
C.avx=new A.Z(20,8,20,4)
C.QU=new A.aV(E.wt,null,D.hy,null,null,null)
C.aFq=new A.aV(D.ha,null,null,null,null,null)
C.aFM=new A.aV(D.oR,null,D.z,null,null,null)
C.bWJ=new A.R("offensive","Ofensivo ou \xf3dio")
C.bVD=new A.R("harassment","Ass\xe9dio ou amea\xe7as")
C.bV1=new A.R("sexual","Conte\xfado sexual")
C.bWz=new A.R("violence","Viol\xeancia")
C.bW7=new A.R("spam","Spam ou burla")
C.bVz=new A.R("other","Outro motivo")
C.bxw=x([C.bWJ,C.bVD,C.bV1,C.bWz,C.bW7,C.bVz],A.A("o<+(c,c)>"))
C.auX=new A.Z(20,0,20,6)
C.clp=new A.z("A equipa \xc0 Nossa! rev\xea todas as den\xfancias em menos de 24 horas. Quem publicou n\xe3o sabe que foste tu.",null,D.cx,null,null,null,null,null,null,null)
C.bP6=new A.G(C.auX,C.clp,null)
C.a8B=new B.Wy(0,"galleryPhoto")
C.Ix=new B.Wy(1,"galleryComment")
C.Iy=new B.Wy(2,"groupMessage")
C.tH=new B.Wy(3,"message")
C.cbv=new A.O(!0,D.hy,null,null,null,null,null,D.B,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null)
C.cew=new A.z("Deixas de ver as fotografias, coment\xe1rios e mensagens desta pessoa.",null,null,null,null,null,null,null,null,null)})()};
(a=>{a["nnrxeX/Ugqxywd1ISR8UhM9TPWo="]=a.current})($__dart_deferred_initializers__);