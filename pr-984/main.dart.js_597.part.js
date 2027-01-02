((a,b)=>{a[b]=a[b]||{}})(self,"$__dart_deferred_initializers__")
$__dart_deferred_initializers__.current=function(a,b,c,$){var J,B,C,G,K,L,E,F,H,M,N,O,P,Q,I,R,A={
dYD(d){var x=B.dx(new B.fc(new B.a2(P.YH,new A.cUP(d),y.A),new A.cUQ(),y.U))
return x},
cUP:function cUP(d){this.a=d},
cUQ:function cUQ(){},
dO_(){return new A.abQ(null)},
aTA:function aTA(d,e){this.a=d
this.b=e},
abQ:function abQ(d){this.a=d},
aTz:function aTz(d){var _=this
_.w=d
_.d=$
_.c=_.a=null},
cMl:function cMl(d){this.a=d},
cM9:function cM9(){},
cMa:function cMa(){},
cMb:function cMb(){},
cMk:function cMk(){},
cMc:function cMc(d,e){this.a=d
this.b=e},
cMd:function cMd(d){this.a=d},
cM8:function cM8(d){this.a=d},
cMe:function cMe(d){this.a=d},
cM7:function cM7(d){this.a=d},
cMf:function cMf(d,e){this.a=d
this.b=e},
cMg:function cMg(){},
cMh:function cMh(){},
cMi:function cMi(d,e){this.a=d
this.b=e},
cMj:function cMj(d,e){this.a=d
this.b=e},
cM6:function cM6(){},
aMB:function aMB(d,e,f,g){var _=this
_.a=d
_.b=e
_.c=f
_.d=g},
Qa:function Qa(d){this.a=d},
aMC:function aMC(d,e){var _=this
_.d=d
_.e=e
_.c=_.a=_.w=_.r=_.f=null},
chV:function chV(d){this.a=d},
chU:function chU(d,e){this.a=d
this.b=e},
chW:function chW(d){this.a=d},
chT:function chT(d,e){this.a=d
this.b=e},
chX:function chX(d,e){this.a=d
this.b=e},
chS:function chS(d){this.a=d},
aia:function aia(d){this.a=d},
crG:function crG(){},
crH:function crH(d,e,f,g){var _=this
_.a=d
_.b=e
_.c=f
_.d=g},
crF:function crF(d){this.a=d},
dTS(d){var x,w
A:{x="/partners"
if("orcamento"===d){x="/budget"
break A}if("convidados"===d){x="/guests"
break A}if("lugares"===d){x="/seating"
break A}if("parceiros"===d)break A
if("pagamentos"===d){x="/bookings"
break A}if("programa"===d){x="/guest-page"
break A}if(d!=null)w=A.dYD(d)!=null
else w=!1
if(w)break A
x=null
break A}return x},
dsh(d,e,f){var x,w=B.dR(e,0,null)
if(w.gdI(w)==="/partners"){x=w.gdJ().h(0,"category")
if(x==null)x=f==null?null:f.w
B.aa(d).ad("/partners",new Q.BJ(x,!1),y.X)
return}B.aa(d).ad(e,null,y.X)},
RB(d,e,f){return A.e0H(d,e,f)},
e0H(d,e,f){var x=0,w=B.m(y.H),v,u=2,t=[],s,r,q,p,o,n,m,l,k,j,i
var $async$RB=B.i(function(g,h){if(g===1){t.push(h)
x=u}for(;;)switch(x){case 0:j=e.Y(0,$.vo().gaW(),y.I)
if(!f.ax)j.OR(f.a)
q=f.r
x=q==="parceiros"&&C.f.aS(f.e,"Rever proposta")&&f.ay!=null?3:4
break
case 3:p=e.Y(0,$.cI(),y.v).b
s=p==null?null:p.a
x=s!=null?5:6
break
case 5:u=8
p=f.ay
p.toString
x=11
return B.d(A.aZ0(s,p),$async$RB)
case 11:r=h
if(d.e!=null){p=r.a
B.aa(d).ad("/chat/"+p,r,y.X)}x=1
break
u=2
x=10
break
case 8:u=7
i=t.pop()
x=10
break
case 7:x=2
break
case 10:case 6:case 4:p=f.ay
x=q==="pagamentos"&&p!=null?12:13
break
case 12:x=d.e!=null?14:15
break
case 14:x=16
return B.d(B.qN(d,e,p,null,null,null),$async$RB)
case 16:case 15:x=1
break
case 13:x=17
return B.d(e.Y(0,$.dCi().gbN(),y.e),$async$RB)
case 17:n=h
p=f.c
m=p==null?null:J.h(n,p)
l=m==null?null:m.x
if(l==null)l=A.dTS(q)
if(d.e==null){x=1
break}q=f.CW
x=q===C.abf||l==null?18:19
break
case 18:x=20
return B.d(B.bx(null,new A.cZl(f,l),!1,d,!0,!1,null,y.N),$async$RB)
case 20:k=h
if(d.e==null){x=1
break}x=k==="done"?21:23
break
case 21:x=24
return B.d(j.FL(f.a),$async$RB)
case 24:if(d.e!=null)d.T(y.q).f.a2(B.c1(null,null,null,null,null,C.y,null,B.f('"'+f.e+'" feita.',null,null,null,null,null,null,null),null,C.W,null,null,null,null,null,null,null,null,null,null))
x=22
break
case 23:if(k==="open"&&l!=null)A.dsh(d,l,m)
case 22:x=1
break
case 19:if(q===C.abe)j.Y2(f.a)
A.dsh(d,l,m)
case 1:return B.k(v,w)
case 2:return B.j(t.at(-1),w)}})
return B.l($async$RB,w)},
d7w:function d7w(){},
cZl:function cZl(d,e){this.a=d
this.b=e},
cZi:function cZi(d){this.a=d},
cZj:function cZj(d){this.a=d},
cZk:function cZk(d){this.a=d},
aZ0(d,e){var x=0,w=B.m(y.R),v,u,t,s,r,q,p
var $async$aZ0=B.i(function(f,g){if(f===1)return B.j(g,w)
for(;;)switch(x){case 0:p=$.M().b
p===$&&B.b()
x=3
return B.d(p.S("proposals").ah(0,"partner_id, partner_profiles(business_name, cover_photo_url)").V("id",e).e1(0),$async$aZ0)
case 3:u=g
p=J.a6(u)
t=B.a0(p.h(u,"partner_id"))
s=y.h.a(p.h(u,"partner_profiles"))
x=4
return B.d(B.og(d,t),$async$aZ0)
case 4:r=g
p=s==null
q=B.x(p?null:J.h(s,"business_name"))
if(q==null)q="Parceiro"
v=new B.eD(r,q,t,B.x(p?null:J.h(s,"cover_photo_url")),d,t,null,null,0,null,null,C.ii)
x=1
break
case 1:return B.k(v,w)}})
return B.l($async$aZ0,w)}},D
J=c[1]
B=c[0]
C=c[2]
G=c[181]
K=c[282]
L=c[196]
E=c[174]
F=c[200]
H=c[180]
M=c[384]
N=c[136]
O=c[126]
P=c[297]
Q=c[155]
I=c[93]
R=c[270]
A=a.updateHolder(c[54],A)
D=c[466]
A.aTA.prototype={
K(){return"_TasksTab."+this.b}}
A.abQ.prototype={
R(){return new A.aTz(D.Bq)}}
A.aTz.prototype={
ab(){this.am()
B.js(new A.cMl(this),y.H)},
t(a2){var x,w,v,u,t,s,r,q,p,o,n,m,l,k,j,i,h=this,g=null,f=h.gO().E($.vo(),y.z),e=B.Y(f.c,y.Z),d=f.d,a0=B.a7(d),a1=a0.i("a2<1>")
C.e.n(e,new B.a2(d,new A.cM9(),a1))
C.e.c3(e,new A.cMa())
x=f.b
w=x.length+new B.a2(d,new A.cMb(),a1).gA(0)
v=w+e.length
u=new A.cMk()
t=y.p
s=B.a([new B.u3(new A.cMc(h,a2),"Nova tarefa",g)],t)
r=h.w
r=F.Fw(B.a([new F.ib("Por fazer",r===D.Bq,w,new A.cMd(h),g),new F.ib("Feito",r===D.aeS,e.length,new A.cMe(h),g)],y.E),16)
q=e.length
p=v===0?0:q/v
q=B.a([new B.pY(s,g),D.aJZ,r,B.UU(g,g,"O vosso plano",C.mT,p,"de "+v+" feitas",""+q)],t)
if(h.w===D.Bq){e=B.a([D.cvS,D.aJB],t)
if(x.length===0)e.push(D.aJr)
else{s=B.a([],t)
for(r=x.length,p=y.s,o=0;o<x.length;x.length===r||(0,B.H)(x),++o){n=x[o]
m=n.cx
if(m==null)l=g
else l=m===C.abg?"Sugest\xe3o":"Para concluir"
k=n.f
j=k==null?g:C.f.C(C.e.gI(C.f.eM(k,B.b5("(?<=[.!?])\\s",!0,!1,!1))))
k=B.a([],p)
if(l!=null)k.push(l)
if(j!=null&&j.length!==0)k.push(j)
k=k.length===0?g:C.e.a_(k,", ")
i=n.ax?g:D.aJN
s.push(new B.kd(D.aJp,n.e,k,i,!0,new A.cMf(h,n),!1,g))}e.push(B.hg(s,0))}e.push(D.aJA)
e.push(D.bO_)
x=B.a([],t)
if(!new B.a2(d,new A.cMg(),a1).gW(0).p())x.push(D.aJs)
else for(d=C.e.gW(d),a0=new B.eI(d,new A.cMh(),a0.i("eI<1>"));a0.p();){a1=d.gB(0)
t=a1.e
s=a1.y
s=s==null?g:"At\xe9 "+B.n(u.$1(s))
x.push(new B.kd(new I.LA(!1,!1,new A.cMi(h,a1),g),t,s,g,!1,g,!1,g))}e.push(B.hg(x,0))
C.e.n(q,e)}else{d=B.a([],t)
a0=e.length
if(a0===0)d.push(D.aJx)
else for(o=0;o<e.length;e.length===a0||(0,B.H)(e),++o){n=e[o]
d.push(new B.kd(R.Rw,n.e,new A.cMj(n,u).$0(),g,!1,g,!0,g))}C.e.n(q,B.a([D.aJz,B.hg(d,0)],t))}return B.cu(g,C.cF,B.ju(D.c_m,40,q,g,!0,!1),!0,g)},
Me(d,e){return this.boH(d,e)},
boH(d,e){var x=0,w=B.m(y.H),v,u,t,s,r,q
var $async$Me=B.i(function(f,g){if(f===1)return B.j(g,w)
for(;;)switch(x){case 0:x=3
return B.d(B.bx(null,new A.cM6(),!1,d,!0,!0,null,y.g),$async$Me)
case 3:q=g
if(q==null){x=1
break}u=e.Y(0,$.vo().gaW(),y.I)
t=q.a
s=q.b
r=q.c
x=4
return B.d(u.NC(q.d,s,r,t),$async$Me)
case 4:case 1:return B.k(v,w)}})
return B.l($async$Me,w)}}
A.aMB.prototype={}
A.Qa.prototype={
R(){var x=$.ac()
return new A.aMC(new B.aK(C.aw,x),new B.aK(C.aw,x))}}
A.aMC.prototype={
q(){var x=this.d,w=$.ac()
x.U$=w
x.X$=0
x=this.e
x.U$=w
x.X$=0
this.a8()},
t(d){var x=this,w=null,v=B.aG(d,w,y.w).w
return B.dX(B.u(B.a([B.f("Nova tarefa",w,w,w,w,B.aF(d).ok.r,w,w),C.Y,H.Ak(x.d,x.w,"T\xedtulo"),C.R,H.Ak(x.e,w,"Descri\xe7\xe3o (opcional)"),C.R,N.dj0("Prazo (opcional)",new A.chV(x),x.f),C.aB,new O.a2Z(x.r,new A.chW(x),w),C.Y,new B.fI("Adicionar",new A.chX(x,d),!1,w)],y.p),C.C,C.h,C.I),C.y,w,w,new B.Z(20,20,20,v.f.d+20),w,C.ax)}}
A.aia.prototype={
Mr(d,e,f,g){return this.bfq(0,e,f,g)},
bfq(d,e,f,g){var x=0,w=B.m(y.H),v,u
var $async$Mr=B.i(function(h,i){if(h===1)return B.j(i,w)
for(;;)switch(x){case 0:if(g.f)G.d7O(g.a)
x=3
return B.d(f.Y(0,$.qV().$1(g.a).gbN(),y.B),$async$Mr)
case 3:u=i
if(u==null||e.e==null){x=1
break}x=4
return B.d(L.VK(e,u,!1),$async$Mr)
case 4:case 1:return B.k(v,w)}})
return B.l($async$Mr,w)},
b3(d,e){var x,w,v,u,t,s=null,r=y.T,q=e.E(B.cA($.cI(),new A.crG(),y.v,r),r)
r=e.E($.d8K().$1(new B.a_k(s,4,q)),y.F)
x=r.gu(r)
if(x==null||J.dl(x))return C.ac
r=B.a([],y.G)
for(w=J.bP(x),v=w.gW(x),u=y.D;v.p();){t=v.gB(v)
t=e.E($.qV().$1(t.a),u)
t=t.gu(t)
if(t!=null)r.push(t)}v=B.aM(y.N)
for(w=w.gW(x);w.p();){u=w.gB(w)
if(u.f)v.D(0,u.a)}return new B.G(C.DL,B.u(B.a([D.bNt,D.bNu,G.dbi(K.yN,s,v,s,new A.crH(this,d,e,x),r,C.v)],y.p),C.C,C.h,C.i),s)}}
var z=a.updateTypes(["Qa(L)","B(nN)"])
A.cUP.prototype={
$1(d){return d.a===this.a},
$S:97}
A.cUQ.prototype={
$1(d){return d.b},
$S:1557}
A.cMl.prototype={
$0(){return this.a.gO().Y(0,$.vo().gaW(),y.I).m_()},
$S:1}
A.cM9.prototype={
$1(d){return d.x===C.JJ},
$S:109}
A.cMa.prototype={
$2(d,e){var x,w=e.Q
if(w==null)w=e.ch
x=d.Q
return w.bj(0,x==null?d.ch:x)},
$S:408}
A.cMb.prototype={
$1(d){return d.x===C.lP},
$S:109}
A.cMk.prototype={
$1(d){return C.f.aF(C.l.j(B.as(d)),2,"0")+"/"+C.f.aF(C.l.j(B.ah(d)),2,"0")},
$S:132}
A.cMc.prototype={
$0(){var x=this.a
return x.Me(this.b,x.gO())},
$S:0}
A.cMd.prototype={
$0(){var x=this.a
return x.m(new A.cM8(x))},
$S:0}
A.cM8.prototype={
$0(){return this.a.w=D.Bq},
$S:0}
A.cMe.prototype={
$0(){var x=this.a
return x.m(new A.cM7(x))},
$S:0}
A.cM7.prototype={
$0(){return this.a.w=D.aeS},
$S:0}
A.cMf.prototype={
$0(){var x=this.a,w=x.c
w.toString
return A.RB(w,x.gO(),this.b)},
$S:0}
A.cMg.prototype={
$1(d){return d.x===C.lP},
$S:109}
A.cMh.prototype={
$1(d){return d.x===C.lP},
$S:109}
A.cMi.prototype={
$0(){return this.a.gO().Y(0,$.vo().gaW(),y.I).FL(this.b.a)},
$S:0}
A.cMj.prototype={
$0(){var x=this.a,w=x.at==="cta_opened"?"Explorada":"Conclu\xedda",v=x.Q
return v==null?w:w+" a "+B.n(this.b.$1(v))},
$S:39}
A.cM6.prototype={
$1(d){return D.cvD},
$S:z+0}
A.chV.prototype={
$1(d){var x=this.a
return x.m(new A.chU(x,d))},
$S:428}
A.chU.prototype={
$0(){return this.a.f=this.b},
$S:0}
A.chW.prototype={
$1(d){var x=this.a
return x.m(new A.chT(x,d))},
$S:96}
A.chT.prototype={
$0(){return this.a.r=this.b},
$S:0}
A.chX.prototype={
$0(){var x,w,v,u=this.a
u.m(new A.chS(u))
if(u.w!=null)return
x=B.ag(this.b,!1)
w=C.f.C(u.d.a.a)
v=C.f.C(u.e.a.a)
if(v.length===0)v=null
x.ae(new A.aMB(w,v,u.f,u.r))},
$S:0}
A.chS.prototype={
$0(){var x=this.a
x.w=C.f.C(x.d.a.a).length===0?"A tarefa precisa de um t\xedtulo":null},
$S:0}
A.crG.prototype={
$1(d){var x=d.b
return x==null?null:x.w},
$S:50}
A.crH.prototype={
$1(d){var x=this
return x.a.Mr(0,x.b,x.c,J.d9c(x.d,new A.crF(d)))},
$S:233}
A.crF.prototype={
$1(d){return d.a===this.a.a},
$S:z+1}
A.d7w.prototype={
$1(d){return this.aKP(d)},
aKP(d){var x=0,w=B.m(y.r),v,u=2,t=[],s,r,q,p,o,n,m
var $async$$1=B.i(function(e,f){if(e===1){t.push(f)
x=u}for(;;)switch(x){case 0:u=4
p=$.M().b
p===$&&B.b()
x=7
return B.d(p.S("task_templates").cc(0),$async$$1)
case 7:s=f
r=B.P(y.N,y.c)
for(p=J.a9(s),o=y.P;p.p();){q=p.gB(p)
J.bf(r,B.a0(J.h(o.a(q),"id")),B.dNZ(q))}v=r
x=1
break
u=2
x=6
break
case 4:u=3
m=t.pop()
v=D.bJH
x=1
break
x=6
break
case 3:x=2
break
case 6:case 1:return B.k(v,w)
case 2:return B.j(t.at(-1),w)}})
return B.l($async$$1,w)},
$S:1558}
A.cZl.prototype={
$1(d){var x=null,w=this.a,v=y.p,u=B.a([B.f(w.e,x,x,x,x,C.acj,x,x)],v)
w=w.f
if(C.f.C(w==null?"":w).length!==0){w.toString
C.e.n(u,B.a([C.O,B.f(C.f.C(w),x,x,x,x,D.cb1,x,x)],v))}u.push(C.br)
u.push(new B.ao(B.ER(D.aFX,D.cnK,new A.cZi(d),x),x))
if(this.b!=null)C.e.n(u,B.a([C.O,new B.ao(B.fz(M.acL,new A.cZj(d),x),x)],v))
u.push(C.am)
u.push(new B.ao(B.cY(C.nx,x,x,new A.cZk(d),x,x),x))
return B.bM(!0,new B.G(C.Pc,B.u(u,C.C,C.h,C.I),x),x,C.a4,!0)},
$S:30}
A.cZi.prototype={
$0(){return B.ag(this.a,!1).ae("done")},
$S:0}
A.cZj.prototype={
$0(){return B.ag(this.a,!1).ae("open")},
$S:0}
A.cZk.prototype={
$0(){return B.ag(this.a,!1).bb()},
$S:0};(function inheritance(){var x=a.inheritMany,w=a.inherit
x(B.bn,[A.cUP,A.cUQ,A.cM9,A.cMb,A.cMk,A.cMg,A.cMh,A.cM6,A.chV,A.chW,A.crG,A.crH,A.crF,A.d7w,A.cZl])
w(A.aTA,B.f9)
w(A.abQ,B.dB)
w(A.aTz,B.dw)
x(B.bL,[A.cMl,A.cMc,A.cMd,A.cM8,A.cMe,A.cM7,A.cMf,A.cMi,A.cMj,A.chU,A.chT,A.chX,A.chS,A.cZi,A.cZj,A.cZk])
w(A.cMa,B.cd)
w(A.aMB,B.Q)
w(A.Qa,B.I)
w(A.aMC,B.a_)
w(A.aia,B.ep)})()
B.bo(b.typeUniverse,JSON.parse('{"abQ":{"I":[],"e":[]},"Qa":{"I":[],"e":[]},"aTz":{"a_":["abQ"]},"aMC":{"a_":["Qa"]},"aia":{"I":[],"e":[]}}'))
var y=(function rtii(){var x=B.A
return{F:x("ap<r<nN>?>"),D:x("ap<du?>"),R:x("eD"),v:x("eO"),Z:x("pL"),e:x("F<a4<c,CE>>"),B:x("F<du?>"),E:x("o<ib>"),G:x("o<du>"),s:x("o<c>"),p:x("o<e>"),r:x("a4<c,CE>"),P:x("a4<c,@>"),U:x("fc<+(c,c),c>"),w:x("dq"),N:x("c"),I:x("qm"),z:x("CD"),c:x("CE"),A:x("a2<+(c,c)>"),g:x("aMB"),q:x("dd"),h:x("a4<c,@>?"),X:x("Q?"),T:x("c?"),H:x("~")}})();(function constants(){var x=a.makeConstList
D.aFX=new B.aV(C.cw,null,null,null,null,null)
D.aJp=new I.LA(!1,!1,null,null)
D.aJw=new B.kd(null,"Sem tarefas recomendadas por agora","Bom trabalho!",null,!1,null,!1,null)
D.bgb=x([D.aJw],y.p)
D.aJr=new B.UT(D.bgb,0,null)
D.aJs=new B.kd(null,"Ainda n\xe3o criaram nenhuma tarefa vossa.",null,null,!1,null,!1,null)
D.aJx=new B.kd(null,"Ainda n\xe3o conclu\xedram nenhuma tarefa.",null,null,!1,null,!1,null)
D.aJz=new E.Fx("Feito",null)
D.aJA=new E.Fx("As vossas tarefas",null)
D.aJB=new E.Fx("Pr\xf3ximas tarefas",null)
D.aJN=new B.eR("Nova",C.en,null)
D.aJZ=new B.jT("Tarefas","O plano guia-vos, voc\xeas executam.",null)
D.bJH=new B.ce(C.cQ,[],B.A("ce<c,CE>"))
D.bNt=new B.G(C.bs,C.acv,null)
D.avo=new B.Z(20,2,20,10)
D.cdQ=new B.z("Com base no que tens procurado.",null,C.G,null,null,null,null,null,null,null)
D.bNu=new B.G(D.avo,D.cdQ,null)
D.ciu=new B.z("Criadas por voc\xeas, sem limite.",null,C.G,null,null,null,null,null,null,null)
D.bO_=new B.G(C.k7,D.ciu,null)
D.crh=B.cx("aia")
D.c_m=new B.fO([D.crh],B.A("fO<kO>"))
D.cb1=new B.O(!0,null,null,null,null,null,14,null,null,null,null,null,1.45,null,null,null,null,null,null,null,null,null,null,null,null,null)
D.cnK=new B.z("Marcar como feita",null,null,null,null,null,null,null,null,null)
D.cvD=new A.Qa(null)
D.cvS=new A.aia(null)
D.Bq=new A.aTA(0,"todo")
D.aeS=new A.aTA(1,"done")})();(function lazyInitializers(){var x=a.lazyFinal
x($,"efy","dCi",()=>B.dL(new A.d7w(),null,!1,null,null,y.r))})()};
(a=>{a["2lTysJiIkzXikfc3IUNnQPPe6Jc="]=a.current})($__dart_deferred_initializers__);