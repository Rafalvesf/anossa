((a,b)=>{a[b]=a[b]||{}})(self,"$__dart_deferred_initializers__")
$__dart_deferred_initializers__.current=function(a,b,c,$){var B,A,C={
cR_(d){return A.f.aF(A.l.j(B.as(d)),2,"0")+"/"+A.f.aF(A.l.j(B.ah(d)),2,"0")+"/"+B.aA(d)},
e1Z(d){var x,w,v=A.l.aM(new B.a8(Date.now(),0,!1).cm(d).a,864e8)
if(v<30)return"conta h\xe1 "+(v<1?1:v)+" dias"
if(v<365)return"conta h\xe1 "+A.j.en(v/30)+" meses"
x=A.j.en(v/365)
w=x===1?"ano":"anos"
return"conta h\xe1 "+x+" "+w},
a9X:function a9X(d,e,f,g,h,i,j,k){var _=this
_.c=d
_.d=e
_.e=f
_.f=g
_.r=h
_.w=i
_.x=j
_.a=k},
bxX:function bxX(d,e){this.a=d
this.b=e},
aPc:function aPc(d,e,f){this.c=d
this.d=e
this.a=f},
aQP:function aQP(d,e,f,g,h,i){var _=this
_.c=d
_.d=e
_.e=f
_.f=g
_.r=h
_.a=i},
aQQ:function aQQ(d,e,f,g,h){var _=this
_.c=d
_.d=e
_.e=f
_.f=g
_.a=h}},D,F,G,H,I,E
B=c[0]
A=c[2]
C=a.updateHolder(c[206],C)
D=c[433]
F=c[475]
G=c[439]
H=c[438]
I=c[259]
E=c[494]
C.a9X.prototype={
t(d){var x,w,v,u,t,s,r,q,p,o,n,m,l,k=this,j=null,i=k.c,h=k.f
if(h){x=B.a([C.e1Z(i.as)],y.h)
w=i.at
if(w!=null)x.push("evento a "+C.cR_(w))
w=i.ax
if(w!=null&&w.length!==0)x.push(w)
w=i.ay
if(w!=null)x.push("~"+B.n(w)+" convidados")
v=A.e.a_(x,", ")}else if(k.x){x=B.a([],y.h)
w=i.ax
if(w!=null&&w.length!==0)x.push(A.e.gI(w.split(", ")))
w=i.at
if(w==null)w=i.f
x.push(A.ep[B.ah(w)-1]+" "+B.aA(w))
x=A.e.a_(x,", ")
v=x}else{x=C.cR_(i.f)
v=x}x=k.x
w=x?A.iI:A.bn
if(x)u=A.qE
else{u=B.V(22)
u=new B.J(A.u,j,B.aO(A.be,A.K,1),u,j,j,A.x)}t=!h
s=t&&i.y!=null?new C.bxX(d,i):j
r=i.z
q=h?44:40
p=y.e
o=B.a([new B.cG(1,A.aR,B.f(r,1,A.N,j,j,A.Q,j,j),j)],p)
if(t&&i.y!=null)A.e.n(o,B.a([H.aag,D.QE],p))
s=B.a([B.S(B.aq(B.y(B.a([new B.cl(r,q,i.Q,!1,!0,j),A.af,B.S(B.u(B.a([B.y(o,A.r,j,A.h,A.i,0,j),B.f(v,j,j,j,j,A.G,j,j)],p),A.A,A.h,A.i),1)],p),A.r,j,A.h,A.i,0,j),s,j),1)],p)
if(t)A.e.n(s,B.a([A.a7,new C.aPc(i.d,x,j)],p))
s=B.a([B.y(s,A.r,j,A.h,A.i,0,j)],p)
if(!t||i.x!=="published"){r=B.a([],p)
for(q=i.d,n=1;n<=5;++n)r.push(B.b_(n<=q?A.dQ:A.fT,D.NV,j,j,18))
if(h)A.e.n(r,B.a([A.a7,B.f(C.cR_(i.f),j,j,j,j,A.G,j,j)],p))
q=i.x
if(q!=="published"){q=q==="flagged"
o=q?A.bK.cs(0.12):A.ab
m=B.V(99)
l=q?"Denunciada":"Removida"
A.e.n(r,B.a([A.a7,B.t(j,B.f(l,j,j,j,j,B.aE(j,j,q?A.bK:A.a1,j,j,j,j,j,j,j,j,10,j,j,A.B,j,j,!0,j,j,j,j,j,j,j,j),j,j),A.m,j,j,new B.J(o,j,j,m,j,j,A.x),j,j,j,I.E9,j,j,j)],p))}A.e.n(s,B.a([A.ag,B.y(r,A.r,j,A.h,A.i,0,j)],p))}r=i.e
if(r!=null&&A.f.C(r).length!==0){r=A.f.C(r)
q=x?A.hW:A.aC
A.e.n(s,B.a([A.ag,B.f(r,j,j,j,j,B.aE(j,j,x?A.z:A.ce,j,j,j,j,j,j,j,j,14,j,j,A.bl,j,1.45,!0,j,j,j,j,j,j,j,j),q,j)],p))}r=i.r
q=r==null
if(!q&&A.f.C(r).length!==0){o=B.a([A.R],p)
x=x&&t
t=k.d
m=k.e
l=i.w
if(x)o.push(new C.aQQ(t,m,A.f.C(r),l,j))
else o.push(new C.aQP(t,m,A.f.C(r),l,h,j))
A.e.n(s,o)}if(h)h=k.r!=null||k.w!=null
else h=!1
if(h){h=B.a([],p)
x=k.r
if(x!=null)h.push(new B.ND(q?"Responder":"Editar resposta",x,!0,j))
h.push(A.cb)
x=k.w
if(x!=null&&i.x==="published")h.push(B.aq(D.cmu,x,j))
A.e.n(s,B.a([A.R,B.y(h,A.r,j,A.h,A.i,0,j)],p))}return B.t(j,B.u(s,A.A,A.h,A.i),A.m,j,j,u,j,j,j,w,j,j,j)}}
C.aPc.prototype={
t(d){var x=null,w=this.d,v=B.b_(A.dQ,w?A.z:A.apQ,x,x,13),u=B.az(x,x,w?4:3)
return B.y(B.a([v,u,B.f(""+this.c+",0",x,x,x,x,B.aE(x,x,A.z,x,x,x,x,x,x,x,x,w?12:13,x,x,A.B,x,x,!0,x,x,x,x,x,x,x,x),x,x)],y.e),A.r,x,A.h,A.I,0,x)}}
C.aQP.prototype={
t(d){var x=this,w=null,v=B.t(w,w,A.m,w,w,new B.J(D.am8,w,w,B.V(2),w,w,A.x),w,w,D.avA,w,w,w,2),u=x.c,t=y.e,s=B.a([new B.cG(1,A.aR,B.f(x.r?"A tua resposta":u,1,A.N,w,w,A.hr,w,w),w),A.b1,B.b_(A.ia,$.aJ,w,w,14)],t),r=x.f
if(r!=null)A.e.n(s,B.a([A.b1,B.f(C.cR_(r),w,w,w,w,G.K0,w,w)],t))
return new B.mr(B.y(B.a([v,B.S(B.y(B.a([new B.cl(u,30,x.d,!1,!0,w),A.a7,B.S(B.t(w,B.u(B.a([B.y(s,A.r,w,A.h,A.i,0,w),A.ky,B.f(x.e,w,w,w,w,D.cd5,w,w)],t),A.A,A.h,A.i),A.m,w,w,D.aiw,w,w,w,D.auc,w,w,w),1)],t),A.A,w,A.h,A.i,0,w),1)],t),A.C,w,A.h,A.i,0,w),w)}}
C.aQQ.prototype={
t(d){var x,w=this,v=null,u=B.V(18),t=B.aO(A.be,A.K,1),s=w.c,r=y.e
s=B.a([B.y(B.a([new B.cl(s,24,w.d,!1,!0,v),A.a7,new B.cG(1,A.aR,B.f(s,1,A.N,v,v,A.d6,v,v),v),A.Ji,B.b_(A.ia,$.aJ,"Verificado",v,16),A.a7,B.t(v,D.chh,A.m,v,v,new B.J(A.e4,v,v,B.V(999),v,v,A.x),v,v,v,A.la,v,v,v)],r),A.r,v,A.h,A.i,0,v),A.av,B.f(w.e,v,v,v,v,F.Ag,A.hW,v)],r)
x=w.f
if(x!=null)A.e.n(s,B.a([A.av,B.f("Respondeu em "+A.ep[B.ah(x)-1]+" "+B.aA(x),v,v,v,v,A.bJ,v,v)],r))
return B.t(v,B.u(s,A.A,A.h,A.i),A.m,v,v,new B.J(A.u,v,t,u,v,v,A.x),v,v,v,A.dD,v,v,1/0)}}
var z=a.updateTypes([])
C.bxX.prototype={
$0(){return B.aa(this.a).ad("/u/"+B.n(this.b.y),null,y.a)},
$S:0};(function inheritance(){var x=a.inheritMany,w=a.inherit
x(B.C,[C.a9X,C.aPc,C.aQP,C.aQQ])
w(C.bxX,B.bL)})()
B.bo(b.typeUniverse,JSON.parse('{"a9X":{"C":[],"e":[]},"aPc":{"C":[],"e":[]},"aQP":{"C":[],"e":[]},"aQQ":{"C":[],"e":[]}}'))
var y={h:B.A("o<c>"),e:B.A("o<e>"),a:B.A("Q?")};(function constants(){D.ah3=new B.ca(A.fV,E.lF,E.lF,E.lF)
D.aiw=new B.J(A.ab,null,null,D.ah3,null,null,A.x)
D.am8=new B.a5(1,0.8941176470588236,0.8862745098039215,0.8627450980392157,A.J)
D.NV=new B.a5(1,0.9490196078431372,0.7019607843137254,0.23921568627450981,A.J)
D.auc=new B.Z(12,9,12,10)
D.avA=new B.Z(21,0,12,18)
D.QE=new B.aV(A.eB,14,A.a1,null,null,null)
D.cd5=new B.O(!0,A.z,null,null,null,null,12,null,null,null,null,null,1.4,null,null,null,null,null,null,null,null,null,null,null,null,null)
D.chh=new B.z("Parceiro",null,A.jJ,null,null,null,null,null,null,null)
D.cmu=new B.z("Denunciar",null,A.d6,null,null,null,null,null,null,null)})()};
(a=>{a["i+qmEiaTphlJlGaYbUOY0A3OdNo="]=a.current})($__dart_deferred_initializers__);