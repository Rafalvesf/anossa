((a,b)=>{a[b]=a[b]||{}})(self,"$__dart_deferred_initializers__")
$__dart_deferred_initializers__.current=function(a,b,c,$){var J,A,B,H,I,K,L,M,E,N,O,P,F,Q,G,R,C={
dWH(){var x,w=$.IY(),v=J.nU(16,y.N)
for(x=0;x<16;++x)v[x]=B.f.aF(B.l.hF(w.oh(256),16),2,"0")
return B.e.hB(v)},
aY1(d,e,f){var x=0,w=A.m(y.N),v,u,t,s,r,q
var $async$aY1=A.i(function(g,h){if(g===1)return A.j(h,w)
for(;;)switch(x){case 0:r=$.M()
q=r.b
q===$&&A.b()
q=q.gbe().e.a
u=(q==null?null:q.r).a
t=B.f.v(e,".")?B.e.ga6(e.split(".")).toLowerCase():"bin"
s=u+"/"+C.dWH()+"."+t
q=r.b.ay
q===$&&A.b()
q=q.S("chat-attachments")
x=3
return A.d(q.yD(s,d,new A.ox("3600",!1,f)),$async$aY1)
case 3:r=r.b.ay
r===$&&A.b()
v=r.S("chat-attachments").tR(s)
x=1
break
case 1:return A.k(v,w)}})
return A.l($async$aY1,w)},
dsK(d){var x,w=B.e.ga6(d.split(".")).toLowerCase()
A:{if("jpg"===w||"jpeg"===w){x="image/jpeg"
break A}if("png"===w){x="image/png"
break A}if("gif"===w){x="image/gif"
break A}if("webp"===w){x="image/webp"
break A}if("heic"===w){x="image/heic"
break A}if("pdf"===w){x="application/pdf"
break A}if("doc"===w){x="application/msword"
break A}if("docx"===w){x="application/vnd.openxmlformats-officedocument.wordprocessingml.document"
break A}if("xls"===w){x="application/vnd.ms-excel"
break A}if("xlsx"===w){x="application/vnd.openxmlformats-officedocument.spreadsheetml.sheet"
break A}x="application/octet-stream"
break A}return x},
tj(d){var x=0,w=A.m(y.B),v,u,t,s,r,q,p,o,n,m,l,k,j
var $async$tj=A.i(function(e,f){if(e===1)return A.j(f,w)
for(;;)switch(x){case 0:l=y.N
x=3
return A.d(A.bx(null,new C.d0A(),!1,d,!0,!1,null,l),$async$tj)
case 3:k=f
if(k==null||d.e==null){v=null
x=1
break}case 4:switch(k){case"photo":x=6
break
case"file":x=7
break
case"sticker":x=8
break
case"gif":x=9
break
default:x=5
break}break
case 6:x=10
return A.d(new A.m1().aES(85,2048,B.fw),$async$tj)
case 10:u=f
if(u==null){v=null
x=1
break}x=11
return A.d(u.jw(),$async$tj)
case 11:t=f
s=u.b
if(s.length===0)s="foto.jpg"
r=B.f.fG(s.toLowerCase(),".gif")?"gif":"image"
j=C
x=12
return A.d(C.aY1(t,s,C.dsK(s)),$async$tj)
case 12:v=new j.Jz(f,r,s)
x=1
break
case 7:x=13
return A.d($.dxG().yi(D.bCi,null,null),$async$tj)
case 13:q=f
if(q==null){v=null
x=1
break}x=14
return A.d(q.jw(),$async$tj)
case 14:t=f
l=q.b
if(l.length===0)l="ficheiro"
if(t.length>15728640){if(d.e!=null)d.T(y.q).f.a2(D.c3e)
v=null
x=1
break}p=l.toLowerCase()
o=B.e.bL(A.a([".jpg",".jpeg",".png",".webp",".heic"],y.s),B.f.gbzU(p))
if(B.f.fG(p,".gif"))r="gif"
else r=o?"image":"file"
j=C
x=15
return A.d(C.aY1(t,l,C.dsK(l)),$async$tj)
case 15:v=new j.Jz(f,r,l)
x=1
break
case 8:x=16
return A.d(A.bx(null,new C.d0B(),!1,d,!0,!1,null,l),$async$tj)
case 16:n=f
v=n==null?null:new C.Jz("asset:"+n,"sticker",null)
x=1
break
case 9:x=17
return A.d(A.bx(null,new C.d0C(),!1,d,!0,!0,null,l),$async$tj)
case 17:m=f
v=m==null?null:new C.Jz(m,"gif","GIF")
x=1
break
case 5:v=null
x=1
break
case 1:return A.k(v,w)}})
return A.l($async$tj,w)},
Jz:function Jz(d,e,f){this.a=d
this.b=e
this.c=f},
d0A:function d0A(){},
d0B:function d0B(){},
d0C:function d0C(){},
P1:function P1(d,e,f,g){var _=this
_.c=d
_.d=e
_.e=f
_.a=g},
bMq:function bMq(d,e){this.a=d
this.b=e},
a_U:function a_U(d){this.a=d},
cJq:function cJq(d,e){this.a=d
this.b=e},
PH:function PH(d){this.a=d},
afP:function afP(d,e){var _=this
_.d=d
_.e=e
_.f=!1
_.c=_.a=_.r=null},
c2w:function c2w(d){this.a=d},
c2y:function c2y(d){this.a=d},
c2x:function c2x(d,e,f){this.a=d
this.b=e
this.c=f},
SG:function SG(d,e,f,g,h){var _=this
_.c=d
_.d=e
_.e=f
_.f=g
_.a=h},
b31:function b31(d,e){this.a=d
this.b=e},
b2Z:function b2Z(d){this.a=d},
b30:function b30(d){this.a=d},
b3_:function b3_(d){this.a=d},
b32:function b32(d){this.a=d},
dOG(d){return new C.wO(d,A.P(y.N,y.F),new A.a8(A.ls(0,0),0,!1))},
dfq(d){var x,w=J.a6(d)
if(w.ga1(d))return null
x=w.dH(d,new C.d7Q(),y.N).bk(0)
w=x.length
if(w===1)return x[0]+" est\xe1 a escrever\u2026"
if(w===2)return x[0]+" e "+x[1]+" est\xe3o a escrever\u2026"
return""+w+" pessoas est\xe3o a escrever\u2026"},
wO:function wO(d,e,f){var _=this
_.x=d
_.y=null
_.z=e
_.Q=null
_.as=f
_.b=null},
bHr:function bHr(){},
bHs:function bHs(d){this.a=d},
bHp:function bHp(){},
bHq:function bHq(){},
bHt:function bHt(d,e){this.a=d
this.b=e},
bHu:function bHu(d){this.a=d},
bHo:function bHo(d){this.a=d},
bHx:function bHx(){},
bHy:function bHy(){},
bHv:function bHv(){},
bHw:function bHw(){},
d7Q:function d7Q(){},
a10(d,e,f,g,h){var x=0,w=A.m(y.H),v,u,t
var $async$a10=A.i(function(i,j){if(i===1)return A.j(j,w)
for(;;)switch(x){case 0:if(h.length===0){d.T(y.q).f.a2(D.c3H)
x=1
break}x=3
return A.d(A.bx(null,new C.d73(A.cN(h,0,A.d9(12,"count",y.r),A.a7(h).c).bk(0)),!1,d,!0,!0,null,y.C),$async$a10)
case 3:u=j
if(u==null||d.e==null){x=1
break}t=u.a
x=4
return A.d(M.xl(d,e,f,u.c,u.d,g,t),$async$a10)
case 4:case 1:return A.k(v,w)}})
return A.l($async$a10,w)},
Cb:function Cb(d,e,f,g){var _=this
_.a=d
_.b=e
_.c=f
_.d=g},
d73:function d73(d){this.a=d},
d72:function d72(d,e){this.a=d
this.b=e},
d9I(d,e,f,g,h,i,j,k,l){return new C.ara(g,d,k,h,i,e,j,l,f,null)},
ara:function ara(d,e,f,g,h,i,j,k,l,m){var _=this
_.c=d
_.d=e
_.e=f
_.r=g
_.w=h
_.x=i
_.y=j
_.z=k
_.Q=l
_.a=m},
b3e:function b3e(){},
b3b:function b3b(d){this.a=d},
b3d:function b3d(d){this.a=d},
b3c:function b3c(d){this.a=d},
cTI(d){var x,w,v,u,t=null,s=y.p,r=A.a([],s)
for(x=0;x<3;++x){w=A.a([],s)
if(x>0)w.push(B.af)
v=new A.aY(16,16)
u=d[x]
w.push(new A.b3(1,B.ad,A.t(t,A.u(A.a([A.f(u.a,1,B.N,t,t,B.bZ,t,t),B.an,A.f(u.b,t,t,t,t,B.bJ,B.a5,t)],s),B.r,B.h,B.i),B.m,t,t,new A.J(B.ab,t,t,new A.ca(v,v,v,v),t,t,B.x),t,t,t,D.awd,t,t,t),t))
B.e.n(r,w)}return A.y(r,B.r,t,B.h,B.i,0,t)},
anD(d,e,f){var x,w=null
if(f){x=A.fo(w,w,w,w,w,w,w,w,w,B.z,w,w,w,w,B.al,B.b6,w,w,B.d5,w)
x=new A.ao(A.fz(A.f(d,w,w,w,w,w,w,w),e,x),w)}else{x=A.c8(B.P,w,w,B.u,w,w,B.al,w,w,B.d5)
x=new A.ao(A.bE(A.f(d,w,w,w,w,w,w,w),e,x),w)}return A.az(x,52,w)},
deb(d,e,f,g){var x=null,w=y.p,v=A.a([new A.cG(1,B.aR,A.f(d,x,x,x,x,B.bZ,B.a5,x),x)],w)
if(g)B.e.n(v,A.a([B.ca,D.R4],w))
v=A.a([new A.cl(d,76,e,!1,!0,x),B.av,A.y(v,B.r,x,B.h,B.I,0,x)],w)
if(f.length!==0)B.e.n(v,A.a([B.an,A.f(f,x,x,x,x,B.G,B.a5,x)],w))
return A.bj(B.aj,A.a([new A.G(B.hC,A.bX(A.u(v,B.r,B.h,B.i),x,x),x),D.bT9],w),B.y,B.aq,x)},
cTp(d,e){var x,w,v=null,u=A.aG(d,B.dK,y.w).w,t=y.p,s=A.a([],t)
for(x=0;x<e.length;++x){w=A.a([],t)
if(x>0)w.push(B.Y)
w.push(e[x])
B.e.n(s,w)}return A.bM(!0,new A.dZ(new A.aP(0,1/0,0,u.a.b*0.9),A.dX(A.u(s,B.C,B.h,B.i),B.y,v,v,B.ar,v,B.ax),v),v,B.a4,!1)},
aee:function aee(d){this.a=d},
dio(d){var x,w,v,u
for(x=new A.cm(d),w=y.V,x=new A.ab(x,x.gA(0),w.i("ab<X.E>")),w=w.i("X.E"),v=0;x.p();){u=x.d
if(u==null)u=w.a(u)
v=v*31+u&2147483647}return D.bGD[B.l.av(v,5)]},
d9H(d,e,f,g,h,i,j){return new C.ar9(d,i,f,e,g,j,h,null)},
Au:function Au(d,e,f,g){var _=this
_.c=d
_.d=e
_.e=f
_.a=g},
ar9:function ar9(d,e,f,g,h,i,j,k){var _=this
_.c=d
_.d=e
_.e=f
_.f=g
_.r=h
_.w=i
_.x=j
_.a=k},
b34:function b34(d,e){this.a=d
this.b=e},
b35:function b35(d,e){this.a=d
this.b=e},
b37:function b37(){},
b36:function b36(d){this.a=d},
b33:function b33(d,e){this.a=d
this.b=e},
SH:function SH(d,e){this.c=d
this.a=e},
Ly:function Ly(d,e,f,g){var _=this
_.c=d
_.d=e
_.e=f
_.a=g},
agH:function agH(){var _=this
_.d=!1
_.e=0
_.c=_.a=null},
cdp:function cdp(d,e){this.a=d
this.b=e},
bsb:function bsb(d,e){this.a=d
this.b=e},
b1_:function b1_(){},
b10:function b10(){},
aoH:function aoH(){},
JF:function JF(){},
b3L:function b3L(d,e){this.a=d
this.b=e},
aed:function aed(){},
dmf(d,e,f,g,h,i,j,k){return new C.a7c(A.e_G(C.e0x(),i,j),d,g,h,e,A.ao4(e),f,i.i("@<0>").b7(j).b7(k).i("a7c<1,2,3>"))},
bnk(d,e,f,g,h,i,j,k,l,m){return new A.yM(d,h,f,j,k,g,e,i,l.i("@<0>").b7(m).i("yM<1,2>"))},
a7c:function a7c(d,e,f,g,h,i,j,k){var _=this
_.as=d
_.at=e
_.b=f
_.c=g
_.d=h
_.e=i
_.f=j
_.$ti=k}},D,S,T,U
J=c[1]
A=c[0]
B=c[2]
H=c[439]
I=c[492]
K=c[212]
L=c[296]
M=c[178]
E=c[260]
N=c[195]
O=c[194]
P=c[284]
F=c[252]
Q=c[179]
G=c[250]
R=c[491]
C=a.updateHolder(c[135],C)
D=c[264]
S=c[435]
T=c[453]
U=c[462]
C.Jz.prototype={}
C.P1.prototype={
t(d){var x=null,w=A.V(18),v=A.V(18)
return A.fH(!1,w,!0,new A.G(B.fs,A.u(A.a([A.t(x,A.b_(this.c,$.aJ,x,x,26),B.m,x,x,new A.J(B.ab,x,x,v,x,x,B.x),x,58,x,x,x,x,58),B.av,A.f(this.d,x,x,x,x,B.hr,x,x)],y.p),B.r,B.h,B.I),x),x,!0,x,x,x,x,x,x,x,x,new C.bMq(this,d),x,x,x,x,x,x,x)}}
C.a_U.prototype={
t(d){var x,w,v,u=null,t=y.p,s=A.a([],t)
for(x=0;x<8;++x){w=D.bzJ[x]
v=new A.aY(14,14)
s.push(A.fH(!1,new A.ca(v,v,v,v),!0,new A.G(B.mu,A.a5f(w,B.j9,u,u,u),u),u,!0,u,u,u,u,u,u,u,u,new C.cJq(d,w),u,u,u,u,u,u,u))}return new A.G(D.auE,A.u(A.a([D.cdy,B.R,A.L2(1,s,4,8,8,u,B.er,!0)],t),B.A,B.h,B.I),u)}}
C.PH.prototype={
R(){return new C.afP(new A.aK(B.aw,$.ac()),F.he)}}
C.afP.prototype={
ab(){this.am()
this.RK("")},
q(){var x=this.d
x.U$=$.ac()
x.X$=0
this.a8()},
RK(d){return this.bn4(d)},
bn4(d){var x=0,w=A.m(y.H),v,u=this
var $async$RK=A.i(function(e,f){if(e===1)return A.j(f,w)
for(;;)switch(x){case 0:u.m(new C.c2w(u))
x=1
break
case 1:return A.k(v,w)}})
return A.l($async$RK,w)},
t(d){var x=this,w=null,v=A.aG(d,w,y.w).w,u=A.ct(w,B.ae,!1,w,!0,B.y,w,A.cw(),x.d,w,w,w,w,w,2,D.aHy,B.a2,!0,w,!0,w,!1,w,B.aF,w,w,w,w,w,w,w,w,1,w,w,!1,"\u2022",w,w,w,x.gaXT(),w,!1,w,w,!1,w,!0,w,B.ar,w,w,w,w,w,w,w,w,w,w,w,w,!0,B.aC,w,B.b2,w,B.u4,w,w),t=x.r
if(t!=null)t=A.bX(A.f(t,w,w,w,w,B.nu,B.a5,w),w,w)
else t=x.f?D.c1L:O.bd4(D.c29,new C.c2y(x),x.e.length,w,w,!1)
return A.az(new A.G(D.auC,A.u(A.a([u,B.ag,A.S(t,1),B.av,D.af4],y.p),B.A,B.h,B.i),w),v.a.b*0.62,w)}}
C.SG.prototype={
t(d){var x,w,v,u,t,s=this,r=null,q=A.aG(d,r,y.w).w.a.a*0.62,p=s.d
if(p==="sticker"&&B.f.aS(s.c,"asset:"))return A.a5f(B.f.b5(s.c,6),B.j9,120,r,120)
if(p==="image"||p==="gif")return A.cU(r,A.eT(A.V(16),new A.dZ(new A.aP(0,q,0,320),A.fZ(s.c,new C.b3_(q),B.b9,r,new C.b30(q),r,r),r)),B.a2,!1,r,r,r,r,r,r,r,r,r,r,r,r,r,r,r,r,r,new C.b31(s,d),r,r,r,r,r,r,!1,B.aS)
p=A.V(16)
x=s.f
w=x?$.aJ:B.ab
v=A.V(16)
u=A.b_(R.Qr,x?B.u:$.aJ,r,r,r)
t=s.e
if(t==null)t="Ficheiro"
t=A.f(t,2,B.N,r,r,A.aE(r,r,x?B.u:B.z,r,r,r,r,r,r,r,r,13,r,r,B.B,r,r,!0,r,r,r,r,r,r,r,r),r,r)
return A.fH(!1,p,!0,A.t(r,A.y(A.a([u,B.a7,new A.cG(1,B.aR,t,r),B.b1,A.b_(B.ry,x?B.u:B.a1,r,r,18)],y.p),B.r,r,B.h,B.I,0,r),B.m,r,new A.aP(0,q,0,1/0),new A.J(w,r,r,v,r,r,B.x),r,r,r,D.au6,r,r,r),r,!0,r,r,r,r,r,r,r,r,new C.b32(s),r,r,r,r,r,r,r)}}
C.wO.prototype={
cU(){var x=this,w=y.T,v=A.f3(x).E(A.cA($.b8(),new C.bHr(),y.D,w),w)
A.f3(x).Pa(new C.bHs(x))
if(v==null)return B.ae
w=$.M().b
w===$&&A.b()
w=w.ch
w===$&&A.b()
w=w.Ne(0,"typing:"+x.x,B.zp).bEO(new C.bHt(x,v),"typing")
w.QZ(0)
x.y=w
x.Q=A.qq(B.hB,new C.bHu(x))
return B.ae},
amP(){var x,w=this,v=w.z
v.ew(v,new C.bHo(new A.a8(Date.now(),0,!1)))
x=A.a([],y.s)
for(v=new A.c0(v,v.r,v.e,A.v(v).i("c0<2>"));v.p();)x.push(v.d.a)
if(x.length!==J.aZ(w.ga3(0))||!B.e.dS(x,J.dCC(w.ga3(0))))w.sa3(0,x)},
af3(d){var x,w=this,v=w.y,u=A.f3(w).Y(0,$.b8(),y.D).b,t=u==null?null:u.a
if(v==null||t==null)return
x=new A.a8(Date.now(),0,!1)
if(x.cm(w.as).a<2e6)return
w.as=x
v.agI(0,"typing",A.U(["id",t,"name",d],y.N,y.z),B.Io).cR(new C.bHx(),new C.bHy(),y.H)},
cN(d){var x=this.y,w=A.f3(this).Y(0,$.b8(),y.D).b,v=w==null?null:w.a
if(x==null||v==null)return
this.as=new A.a8(A.ls(0,0),0,!1)
x.agI(0,"typing",A.U(["id",v,"stop",!0],y.N,y.z),B.Io).cR(new C.bHv(),new C.bHw(),y.H)}}
C.Cb.prototype={}
C.ara.prototype={
t(d){var x,w,v,u,t,s=this,r=null,q=s.x
if(q==null)q=new A.cl(s.c,40,s.d,!1,!0,r)
x=y.p
w=A.a([new A.cG(1,B.aR,A.f(s.c,1,B.N,r,r,B.Q,r,r),r)],x)
if(s.z)B.e.n(w,A.a([B.ca,D.R4],x))
w=A.a([A.y(w,B.r,r,B.h,B.i,0,r)],x)
v=s.y
if(v!=null){u=A.V(999)
w.push(new A.G(B.vU,A.t(r,A.f(v,1,r,r,r,B.jJ,r,r),B.m,r,r,new A.J(B.e4,r,r,u,r,r,B.x),r,r,r,B.la,r,r,r),r))}else{v=s.e
if(v!=null)w.push(A.f(v,1,B.N,r,r,A.aE(r,r,B.a1,r,r,r,r,r,r,r,r,13,r,r,B.bb,r,r,!0,r,r,r,r,r,r,r,r),r,r))}t=A.y(A.a([q,B.a3,A.S(A.u(w,B.A,B.h,B.I),1)],x),B.r,r,B.h,B.i,0,r)
q=A.aG(d,B.aH,y.w).w
w=new C.b3e().$3(B.ic,"Voltar",new C.b3b(d))
v=s.r
w=A.a([w,B.a3,A.S(v==null?t:A.aq(t,v,r),1)],x)
B.e.n(w,A.a([B.a3,A.Lv(A.t(B.E,T.R_,B.m,r,r,r,r,44,r,r,r,r,44),r,new C.b3c(s),new C.b3d(s),r,D.bT6,"Mais op\xe7\xf5es",y.N)],x))
return A.t(r,A.u(A.a([A.y(w,B.r,r,B.h,B.i,0,r)],x),B.C,B.h,B.I),B.m,r,r,B.i0,r,r,r,new A.Z(20,q.r.b+20,20,14),r,r,r)}}
C.aee.prototype={
t(d){return B.ac}}
C.Au.prototype={
t(d){var x=null,w=A.aG(d,x,y.w).w,v=this.e,u=v==null,t=u?10:8,s=this.d,r=s?B.z:B.u,q=s?18:6,p=s?6:18,o=A.a([],y.p)
if(!u)o.push(new A.G(E.OP,A.f(v,x,x,x,x,A.aE(x,x,C.dio(v),x,x,x,x,x,x,x,x,12,x,x,B.B,x,x,!0,x,x,x,x,x,x,x,x),x,x),x))
o.push(A.f(this.c,x,x,x,x,A.aE(x,x,s?B.u:B.z,x,x,x,x,x,x,x,x,15,x,x,B.bl,x,1.4,!0,x,x,x,x,x,x,x,x),x,x))
return new A.dZ(new A.aP(0,w.a.a*0.78,0,1/0),A.t(x,A.u(o,B.A,B.h,B.I),B.m,x,x,new A.J(r,x,x,new A.ca(G.zh,G.zh,new A.aY(q,q),new A.aY(p,p)),x,x,B.x),x,x,x,new A.Z(14,t,14,10),x,x,x),x)}}
C.ar9.prototype={
akx(d){if(!Q.HL(this.c.a.a)){d.T(y.q).f.a2(D.c38)
return}this.d.$0()},
t(d){var x,w,v,u=this,t=null,s=y.p,r=A.a([],s)
B.e.n(r,A.a([A.aq(A.t(B.E,I.Fj,B.m,t,t,B.iz,t,44,t,t,t,t,44),u.e,t),B.a7],s))
x=A.V(24)
w=A.aO(B.z,B.K,1.5)
r.push(A.S(A.t(B.b8,A.ct(t,B.ae,!1,t,!0,B.y,t,A.cw(),u.c,t,t,t,t,t,2,A.iX(t,B.aK,t,B.a4,t,t,t,t,!0,B.aK,t,t,t,t,t,t,!1,t,t,t,t,B.aK,t,t,t,t,t,t,t,t,B.lR,u.f,t,t,t,t,t,!0,t,t,t,!0,!0,!1,t,t,t,t,t,t,t,t,t,t,t,t,t,t),B.a2,!0,t,!0,t,!1,t,B.aF,t,t,t,t,t,t,t,t,1,t,t,!1,"\u2022",t,u.r,t,new C.b34(u,d),t,!1,t,t,!1,t,!0,t,B.ar,t,t,t,t,t,t,t,t,t,t,t,B.dw,!0,B.aC,t,B.b2,t,B.abz,t,t),B.m,t,t,new A.J(B.u,t,w,x,t,t,B.x),t,48,t,B.cn,t,t,t),1))
r.push(B.a7)
r.push(A.bh(t,!0,t,A.aq(A.t(B.E,D.aFW,B.m,t,t,B.iz,t,44,t,t,t,t,44),new C.b35(u,d),t),!1,t,t,t,!1,t,!1,t,t,t,t,t,t,t,t,"Enviar",t,t,t,t,t,t,t,t,t,t,t,t,t,t,t,t,t,t,t,t,t,t,t,t,t,t,B.a9,t))
v=A.y(r,B.r,t,B.h,B.i,0,t)
r=A.a([new A.eL(0,B.cN,B.z.cs(0.12),B.kr,24)],y.E)
x=A.a([],s)
w=u.w.length
if(w!==0&&u.x!=null)B.e.n(x,A.a([A.az(A.FB(B.y,new C.b36(u),w,t,B.h3,B.bB,new C.b37()),34,t),B.ag],s))
x.push(v)
return A.t(t,A.bM(!0,new A.G(B.ez,A.u(x,B.C,B.h,B.I),t),t,D.aty,!1),B.m,t,t,new A.J(B.u,t,t,B.nP,r,t,B.x),t,t,t,t,t,t,t)}}
C.SH.prototype={
t(d){var x=null,w=this.c
return A.S8(B.fh,w==null?F.aai:new A.G(D.auH,A.bX(A.f(w,x,x,x,x,B.lU,x,x),x,x),x),B.c1,B.aO)}}
C.Ly.prototype={
R(){return new C.agH()}}
C.agH.prototype={
ab(){var x,w=this
w.am()
x=w.a
w.e=x.d
x.c.ak(0,w.ga37())},
bh(d){var x,w,v=this
v.by(d)
x=d.c
if(x!==v.a.c){w=v.ga37()
x.a0(0,w)
v.a.c.ak(0,w)}if(!v.d)v.e=v.a.d},
q(){this.a.c.a0(0,this.ga37())
this.a8()},
aXX(){var x,w=this,v=w.a.c.f
if(v.length===0)return
v=B.e.gcC(v).at
v.toString
x=v>300
if(x!==w.d)w.m(new C.cdp(w,x))},
bb2(){var x,w
if(this.a.c.f.length===0)return
x=this.c
x.toString
x=A.aG(x,null,y.w).w
w=this.a
if(x.ax)w.c.fX(0)
else w.c.i5(0,B.dN,U.DG)},
t(d){var x,w,v,u=this,t=null,s=B.l.a7(u.a.d-u.e,0,99),r=y.p,q=A.a([A.hr(0,u.a.e)],r)
if(u.d){x=s>0
w=x?"Descer at\xe9 \xe0s "+s+" mensagens novas":"Descer at\xe9 \xe0 \xfaltima mensagem"
r=A.a([A.t(B.E,D.aFR,B.m,t,t,D.ai5,t,44,t,t,t,t,44)],r)
if(x){x=A.V(10)
v=A.aO(B.z,B.K,2)
r.push(A.bN(t,A.t(B.E,A.f(""+s,t,t,t,t,B.hr,t,t),B.m,t,B.mb,new A.J(B.u,t,v,x,t,t,B.x),t,20,t,P.E6,t,t,t),t,t,t,-6,-6,t))}q.push(A.bN(16,A.bh(t,!0,t,A.aq(A.bj(B.aj,r,B.m,B.aq,t),u.gbb1(),t),!1,t,t,t,!1,t,!1,t,t,t,t,t,t,t,t,w,t,t,t,t,t,t,t,t,t,t,t,t,t,t,t,t,t,t,t,t,t,t,t,t,t,t,B.a9,t),t,t,t,20,t,t))}return A.bj(B.aj,q,B.y,B.aq,t)}}
C.bsb.prototype={
K(){return"PopupMenuPosition."+this.b}}
C.b1_.prototype={
$1(d){return A.m3(d,null,!0,null,null,y.S,y.z)},
gYU(d){return D.aj4},
aBm(d,e,f,g,h){return this.gYU(this).$3$1(e,f,g,h)}}
C.b10.prototype={
$3$1(d,e,f,g){return C.dmf(d,null,!0,null,null,e,f,g)},
$1(d){var x=y.z
return this.$3$1(d,y.S,x,x)}}
C.aoH.prototype={}
C.JF.prototype={
$1(d){var x=this
return x.as.$8$$allTransitiveDependencies$argument$dependencies$from$isAutoDispose$name$retry(new C.b3L(x,d),null,d,null,x,x.f,x.b,x.c)}}
C.aed.prototype={}
C.a7c.prototype={}
var z=a.updateTypes(["~()","a_U(L)","PH(L)","F<~>(c)","r<c>()","wO(c)","yM<0^,1^>(0^(){$allTransitiveDependencies!D<hh>?,argument!Q?,dependencies!D<hh>?,from!l4?,isAutoDispose!B,name!c?,retry!by?(w,Q)?})<fn<1^>,Q?>"])
C.d0A.prototype={
$1(d){var x=null,w=y.p
return new A.G(D.avc,A.u(A.a([A.y(A.a([new C.P1(B.iM,"Foto","photo",x),new C.P1(D.aEj,"Ficheiro","file",x),new C.P1(L.kj,"Sticker","sticker",x),new C.P1(D.aEc,"GIF","gif",x)],w),B.r,x,B.a2y,B.i,0,x)],w),B.r,B.h,B.I),x)},
$S:42}
C.d0B.prototype={
$1(d){return D.cx1},
$S:z+1}
C.d0C.prototype={
$1(d){return D.cuh},
$S:z+2}
C.bMq.prototype={
$0(){return A.ag(this.b,!1).ae(this.a.e)},
$S:0}
C.cJq.prototype={
$0(){return A.ag(this.a,!1).ae(this.b)},
$S:0}
C.c2w.prototype={
$0(){return this.a.r="A pesquisa de GIFs ainda n\xe3o est\xe1 configurada."},
$S:0}
C.c2y.prototype={
$2(d,e){var x=null,w=this.a
return A.fH(!1,x,!0,A.eT(A.V(10),A.fZ(w.e[e].a,x,B.b9,x,x,x,x)),x,!0,x,x,x,x,x,x,x,x,new C.c2x(w,d,e),x,x,x,x,x,x,x)},
$S:1324}
C.c2x.prototype={
$0(){return A.ag(this.b,!1).ae(this.a.e[this.c].b)},
$S:0}
C.b31.prototype={
$0(){var x=y.H
return A.ag(this.b,!1).ev(A.nj(new C.b2Z(this.a),null,x),x)},
$S:0}
C.b2Z.prototype={
$1(d){var x=null
return A.iJ(A.d9q(B.at,x,B.u,x),B.at,A.bX(K.daJ(B.a4,A.kG(this.a.c,x,x,!1,x,x,!1,x,x,x),2.5,0.8),x,x),x,!1,x,x)},
$S:1325}
C.b30.prototype={
$3(d,e,f){return f==null?e:A.zb(0,180,0,this.a)},
$C:"$3",
$R:3,
$S:1326}
C.b3_.prototype={
$3(d,e,f){var x=null
return A.t(x,D.aG7,B.m,B.ab,x,x,x,120,x,x,x,x,this.a)},
$S:45}
C.b32.prototype={
$0(){return A.mi(A.dR(this.a.c,0,null),B.hb,null)},
$S:0}
C.bHr.prototype={
$1(d){var x=d.b
return x==null?null:x.a},
$S:16}
C.bHs.prototype={
$0(){var x,w=this.a,v=w.Q
if(v!=null)v.aA(0)
x=w.y
w.y=null
if(x!=null){w=$.M().b
w===$&&A.b()
w=w.ch
w===$&&A.b()
w.yq(x).cR(new C.bHp(),new C.bHq(),y.H)}},
$S:0}
C.bHp.prototype={
$1(d){},
$S:100}
C.bHq.prototype={
$1(d){},
$S:14}
C.bHt.prototype={
$1(d){var x,w,v,u=y.f,t=u.b(d.h(0,"payload"))?A.f_(u.a(d.h(0,"payload")),y.N,y.z):d,s=A.x(t.h(0,"id"))
if(s==null||s===this.b)return
u=A.x(t.h(0,"name"))
x=u==null?null:B.f.C(u)
u=this.a
w=u.z
if(J.p(t.h(0,"stop"),!0))w.L(0,s)
else{v=x==null||x.length===0?"Algu\xe9m":x
w.k(0,s,new A.R(v,new A.a8(Date.now(),0,!1).cq(5e6)))}u.amP()},
$S:474}
C.bHu.prototype={
$1(d){return this.a.amP()},
$S:55}
C.bHo.prototype={
$2(d,e){return e.b.eo(this.a)},
$S:1327}
C.bHx.prototype={
$1(d){},
$S:217}
C.bHy.prototype={
$1(d){},
$S:14}
C.bHv.prototype={
$1(d){},
$S:217}
C.bHw.prototype={
$1(d){},
$S:14}
C.d7Q.prototype={
$1(d){return B.e.gI(d.split(" "))},
$S:22}
C.d73.prototype={
$1(d){var x,w,v,u,t,s,r=null,q=y.p,p=A.a([],q)
for(x=this.a,w=x.length,v=0;v<x.length;x.length===w||(0,A.H)(x),++v){u=x[v]
t=B.f.C(u.b)
t=A.f(t.length===0?"Anexo":t,2,B.N,r,r,B.K2,r,r)
s=u.d
s=s==null?r:A.f(s,r,r,r,r,r,r,r)
p.push(A.jV(!1,B.a4,r,r,!0,r,r,r,!0,r,D.aFQ,r,r,r,r,new C.d72(d,u),!1,r,r,r,r,r,s,r,t,r,E.QU,r))}return A.bM(!0,new A.G(D.auF,A.u(A.a([D.cgK,B.am,D.chW,B.O,new A.cG(1,B.aR,A.d3(p,r,r,r,!1,!0),r)],q),B.A,B.h,B.I),r),r,B.a4,!0)},
$S:30}
C.d72.prototype={
$0(){return A.ag(this.a,!1).ae(this.b)},
$S:0}
C.b3e.prototype={
$3(d,e,f){var x=null
return A.lG(A.aq(A.t(B.E,d,B.m,x,x,x,x,44,x,x,x,x,44),f,x),x,e)},
$S:1328}
C.b3b.prototype={
$0(){return A.hS(this.a,!1)},
$S:0}
C.b3d.prototype={
$1(d){var x,w,v,u
if(d==="report"){this.a.w.$0()
return}for(x=this.a.Q,w=x.length,v=0;v<x.length;x.length===w||(0,A.H)(x),++v){u=x[v]
if(u.a===d)u.b.$0()}},
$S:3}
C.b3c.prototype={
$1(d){var x,w,v,u,t,s=null,r=A.a([],y.X)
for(x=this.a.Q,w=x.length,v=y.N,u=0;u<x.length;x.length===w||(0,A.H)(x),++u){t=x[u].a
r.push(A.bsa(A.f(t,s,s,s,s,s,s,s),!0,t,v))}r.push(D.bSZ)
return r},
$S:81}
C.b34.prototype={
$1(d){return this.a.akx(this.b)},
$S:3}
C.b35.prototype={
$0(){return this.a.akx(this.b)},
$S:0}
C.b37.prototype={
$2(d,e){return B.a7},
$S:83}
C.b36.prototype={
$2(d,e){var x=null,w=this.a,v=A.V(17),u=A.aO(B.z,B.K,1.5)
return A.aq(A.t(B.E,A.f(w.w[e],x,x,x,x,B.d6,x,x),B.m,x,x,new A.J(B.u,x,u,v,x,x,B.x),x,34,x,B.c8,x,x,x),new C.b33(w,e),x)},
$S:149}
C.b33.prototype={
$0(){var x=this.a
return x.x.$1(x.w[this.b])},
$S:0}
C.cdp.prototype={
$0(){var x=this.a,w=this.b
x.d=w
if(!w)x.e=x.a.d},
$S:0}
C.b3L.prototype={
$0(){return this.a.at.$1(this.b)},
$S(){return this.a.$ti.i("JF.0()")}};(function installTearOffs(){var x=a._instance_1u,w=a._static_1,v=a._instance_0u,u=a.installStaticTearOff
x(C.afP.prototype,"gaXT","RK",3)
w(C,"e1y","dOG",5)
v(C.wO.prototype,"gi6","cU",4)
var t
v(t=C.agH.prototype,"ga37","aXX",0)
v(t,"gbb1","bb2",0)
u(C,"e0x",1,function(){return{$allTransitiveDependencies:B.d0,argument:B.d0,dependencies:B.d0,from:B.d0,isAutoDispose:B.d0,name:B.d0,retry:B.d0}},["$2$8$$allTransitiveDependencies$argument$dependencies$from$isAutoDispose$name$retry","$8$$allTransitiveDependencies$argument$dependencies$from$isAutoDispose$name$retry","$8$$allTransitiveDependencies$argument$dependencies$from$isAutoDispose$name$retry","$8$$allTransitiveDependencies$argument$dependencies$from$isAutoDispose$name$retry"],["bnk",function(d,e,f,g,h,i,j,k){return C.bnk(d,e,f,g,h,i,j,k,y.S,y.z)},function(d,e,f,g,h,i,j,k){return C.bnk(d,e,f,g,h,i,j,k,y.S,y.z)},function(d,e,f,g,h,i,j,k){return C.bnk(d,e,f,g,h,i,j,k,y.S,y.z)}],6,1)})();(function inheritance(){var x=a.mixin,w=a.inheritMany,v=a.inherit
w(A.Q,[C.Jz,C.Cb,C.b1_,C.b10,C.aoH])
w(A.bn,[C.d0A,C.d0B,C.d0C,C.b2Z,C.b30,C.b3_,C.bHr,C.bHp,C.bHq,C.bHt,C.bHu,C.bHx,C.bHy,C.bHv,C.bHw,C.d7Q,C.d73,C.b3e,C.b3d,C.b3c,C.b34])
w(A.C,[C.P1,C.a_U,C.SG,C.ara,C.aee,C.Au,C.ar9,C.SH])
w(A.bL,[C.bMq,C.cJq,C.c2w,C.c2x,C.b31,C.b32,C.bHs,C.d72,C.b3b,C.b35,C.b33,C.cdp,C.b3L])
w(A.I,[C.PH,C.Ly])
w(A.a_,[C.afP,C.agH])
w(A.cd,[C.c2y,C.bHo,C.b37,C.b36])
v(C.wO,A.fn)
v(C.bsb,A.f9)
v(C.aed,A.l4)
v(C.JF,C.aed)
v(C.a7c,C.JF)
x(C.aed,C.aoH)})()
A.bo(b.typeUniverse,JSON.parse('{"a_U":{"C":[],"e":[]},"PH":{"I":[],"e":[]},"P1":{"C":[],"e":[]},"afP":{"a_":["PH"]},"SG":{"C":[],"e":[]},"wO":{"fn":["r<c>"]},"ara":{"C":[],"e":[]},"aee":{"C":[],"e":[]},"Ly":{"I":[],"e":[]},"Au":{"C":[],"e":[]},"ar9":{"C":[],"e":[]},"SH":{"C":[],"e":[]},"agH":{"a_":["Ly"]},"JF":{"l4":[],"hh":[],"I9":[],"m5":[]},"a7c":{"JF":["1","2","2","3","2","yM<1,2>"],"l4":[],"hh":[],"I9":[],"m5":[],"JF.0":"1"}}'))
A.a09(b.typeUniverse,JSON.parse('{"aoH":5,"aed":6}'))
var y=(function rtii(){var x=A.A
return{D:x("cF"),V:x("cm"),E:x("o<eL>"),X:x("o<q9<c>>"),s:x("o<c>"),p:x("o<e>"),f:x("a4<@,@>"),w:x("dq"),S:x("fn<@>"),F:x("+(c,a8)"),C:x("Cb"),N:x("c"),q:x("dd"),z:x("@"),r:x("w"),B:x("Jz?"),T:x("c?"),H:x("~")}})();(function constants(){var x=a.makeConstList
D.chk=new A.z("Powered by GIPHY",null,H.K0,null,null,null,null,null,null,null)
D.af4=new A.cT(B.e1,null,null,D.chk,null)
D.ai5=new A.J(B.z,null,null,null,B.fx,null,B.as)
D.Mm=new C.b1_()
D.aj4=new C.b10()
D.aty=new A.Z(0,0,0,24)
D.au6=new A.Z(12,10,14,10)
D.auC=new A.Z(16,16,16,12)
D.auE=new A.Z(16,16,16,24)
D.auF=new A.Z(16,16,16,8)
D.auH=new A.Z(16,2,16,8)
D.avc=new A.Z(20,18,20,24)
D.awd=new A.Z(8,12,8,12)
D.aEc=new A.b4(57404,"HeroiconsSolid",null,!1)
D.aEj=new A.b4(57436,"HeroiconsSolid",null,!1)
D.aFQ=new A.aV(B.ft,null,B.a1,null,null,null)
D.aE2=new A.b4(57347,"HeroiconsSolid",null,!1)
D.aFR=new A.aV(D.aE2,20,B.u,null,null,null)
D.aFW=new A.aV(B.mH,20,B.u,null,null,null)
D.aG7=new A.aV(B.iM,null,B.a1,null,null,null)
D.R4=new A.aV(B.ia,18,B.P,null,"Verificado",null)
D.aES=new A.aV(B.wu,null,null,null,null,null)
D.aHy=new A.dD(null,null,null,null,null,null,null,null,null,null,"Pesquisar GIFs",null,null,null,null,null,!0,!0,!1,null,null,null,null,null,null,null,null,null,D.aES,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,!0,null,null,null,null)
D.bzJ=x(["assets/mascot/duo_clink.png","assets/mascot/duo_wave.png","assets/mascot/duo_chat.png","assets/mascot/duo_budget.png","assets/mascot/duo_sleep.png","assets/mascot/duo_sad.png","assets/mascot/glass_gold.png","assets/mascot/glass_rose.png"],y.s)
D.bCi=x([],A.A("o<dpy>"))
D.bCo=x([],A.A("o<+(c,~())>"))
D.aow=new A.a5(1,0.6039215686274509,0.30980392156862746,0.3411764705882353,B.J)
D.apd=new A.a5(1,0.5411764705882353,0.41568627450980394,0.1803921568627451,B.J)
D.aq7=new A.a5(1,0.30980392156862746,0.3686274509803922,0.5411764705882353,B.J)
D.aoT=new A.a5(1,0.47843137254901963,0.30980392156862746,0.5411764705882353,B.J)
D.bGD=x([D.aow,B.e6,D.apd,D.aq7,D.aoT],A.A("o<a5>"))
D.bSZ=new A.jX("report",!0,S.acG,null,A.A("jX<c>"))
D.bT6=new C.bsb(1,"under")
D.ctj=new C.aee(null)
D.bT9=new A.ek(null,0,0,null,null,null,D.ctj,null)
D.c1L=new N.Cr(12,3,null)
D.c29=new A.Cu(3,6,6,1,null)
D.ch1=new A.z("Esta palavra n\xe3o \xe9 permitida. Escolhe outra.",null,null,null,null,null,null,null,null,null)
D.c38=new A.bJ(D.ch1,null,null,null,null,null,null,null,null,null,null,null,null,B.W,!1,null,null,null,B.y,null)
D.cj4=new A.z("O ficheiro tem de ter at\xe9 15 MB.",null,null,null,null,null,null,null,null,null)
D.c3e=new A.bJ(D.cj4,null,null,null,null,null,null,null,null,null,null,null,null,B.W,!1,null,null,null,B.y,null)
D.cfD=new A.z("Ainda n\xe3o h\xe1 mensagens da outra pessoa para denunciar.",null,null,null,null,null,null,null,null,null)
D.c3H=new A.bJ(D.cfD,null,null,null,null,null,null,null,null,null,null,null,null,B.W,!1,null,null,null,B.y,null)
D.cdy=new A.z("Stickers",null,B.Q,null,null,null,null,null,null,null)
D.cgK=new A.z("Que mensagem queres denunciar?",null,B.hq,null,null,null,null,null,null,null)
D.chW=new A.z("Tamb\xe9m podes tocar sem largar numa mensagem.",null,B.G,null,null,null,null,null,null,null)
D.cuh=new C.PH(null)
D.cx1=new C.a_U(null)})();(function lazyInitializers(){var x=a.lazyFinal
x($,"efG","DS",()=>D.Mm.aBm(0,C.e1y(),A.A("wO"),A.A("r<c>"),y.N))})()};
(a=>{a["0Vqi9d8NNnzPsybXwoSZpdpjHow="]=a.current})($__dart_deferred_initializers__);