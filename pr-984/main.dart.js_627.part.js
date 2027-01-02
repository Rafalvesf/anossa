((a,b)=>{a[b]=a[b]||{}})(self,"$__dart_deferred_initializers__")
$__dart_deferred_initializers__.current=function(a,b,c,$){var J,A,B,E,F,G,H,I,K,C={MD:function MD(d,e,f,g,h,i,j,k,l,m,n,o,p,q){var _=this
_.b=d
_.c=e
_.d=f
_.e=g
_.r=h
_.w=i
_.x=j
_.y=k
_.z=l
_.Q=m
_.as=n
_.ay=o
_.ch=p
_.CW=q},d0v:function d0v(){},
dsn(d){return B.f.aF(B.l.j(A.f1(d)),2,"0")+":"+B.f.aF(B.l.j(A.eW(d)),2,"0")},
dvM(d,e){var x=B.bY[A.d4(d)-1],w=B.aJ[A.ah(d)-1],v=e?" "+A.aA(d):""
return x+" "+A.as(d)+" "+w+v},
dM7(d){return new C.Nk(d,null)},
Nk:function Nk(d,e){this.e=d
this.a=e},
bvv:function bvv(d,e,f){this.a=d
this.b=e
this.c=f},
bvu:function bvu(d){this.a=d},
aQU:function aQU(d,e){this.c=d
this.a=e},
cDW:function cDW(){},
agB:function agB(d,e,f,g,h){var _=this
_.c=d
_.d=e
_.e=f
_.f=g
_.a=h}},D
J=c[1]
A=c[0]
B=c[2]
E=c[409]
F=c[331]
G=c[238]
H=c[149]
I=c[449]
K=c[77]
C=a.updateHolder(c[64],C)
D=c[448]
C.MD.prototype={
gkl(d){var x=this.d
if(x==null)x=0
return this.c+x},
gaDF(){switch(this.b){case"deposit":var x="Sinal"
break
case"final_payment":x="O resto"
break
case"guest_share":x="A tua parte"
break
default:x="Pagamento"
break}return x}}
C.Nk.prototype={
b3(d,e){var x=null,w=e.E($.dC6().$1(this.e),y.l),v=w.gu(w),u=y.u,t=A.a([B.dr],u),s=v==null,r=!s
if(r)t.push(new C.aQU(v,x))
t.push(A.pZ("Comprovativo","O que pagaste na \xc0 Nossa!."))
if(w.gi_()!=null&&s)t.push(D.bOC)
else if(s)t.push(D.bO0)
else B.e.n(t,this.aWC(0,d,v))
u=A.a([A.ju(B.dk,120,t,x,!0,!1)],u)
if(r)u.push(new A.uE(A.wl("Descarregar PDF",new C.bvv(this,d,v),!1),x,x))
return A.cu(x,B.cF,A.bj(B.aj,u,B.y,B.aq,x),!0,x)},
aWC(d,e,f){var x,w,v,u,t=this,s=null,r=f.e,q=f.c,p=y.u
p=A.a([D.aIY,t.a5Z(f.gaDF(),A.ar(q,!0)),new A.G(B.f5,A.y(A.a([D.chX,B.cb,A.f(A.ar(q,!0),s,s,s,s,B.Q,s,s)],p),B.r,s,B.h,B.i,0,s),s),A.t(s,A.y(A.a([D.cdV,B.cb,A.f(A.ar(f.gkl(0),!0),s,s,s,s,B.bZ,s,s)],p),B.fO,s,B.h,B.i,0,B.aY),B.m,s,s,D.aim,s,s,B.iI,B.f5,s,s,s)],p)
x=f.d
w=x==null
if((w?0:x)>0){x.toString
p.push(new A.G(B.hC,new A.cT(B.e1,s,s,A.f("Inclui "+A.ar(x,!0)+" de taxa de servi\xe7o",s,s,s,s,B.cK,s,s),s),s))}v=f.r
if(v>0)p.push(new A.G(B.hC,new A.cT(B.e1,s,s,A.f("Devolvido: "+A.ar(v,!0),s,s,s,s,B.cK,s,s),s),s))
p.push(D.aJc)
if(r!=null)p.push(t.a5Z("Quando",C.dvM(r,!0)+", "+C.dsn(r)))
p.push(t.a5Z("Refer\xeancia",f.w))
v=f.x
u=v==null
p.push(t.aqn("NIF na fatura",u?"Sem NIF":H.deO(v),!0))
p.push(D.aJo)
v=f.z
if(v.length===0)v="O restaurante"
u=u?"":" com o teu NIF"
p.push(new C.agB("Fatura da refei\xe7\xe3o",v+" passa-a"+u+".",A.ar(q,!0),s,s))
if((w?0:x)>0){q=f.ay==="issued"
if(q){w=f.ch
w="Da \xc0 Nossa!"+(w==null?"":", "+w)}else w="Da \xc0 Nossa!, chega por email quando sair."
x.toString
x=A.ar(x,!0)
p.push(new C.agB("Fatura da taxa de servi\xe7o",w,x,q&&f.CW!=null?new C.bvu(f):s,s))}p.push(A.t(s,D.ar5,B.m,s,s,new A.J(B.Ne,s,s,A.V(6),s,s,B.x),s,s,B.iI,B.dD,s,s,s))
return p},
aqn(d,e,f){var x=null,w=f?x:B.di
return A.t(x,A.y(A.a([A.f(d,x,x,x,x,E.iX,x,x),B.a3,A.S(A.f(e,x,x,x,x,D.c8n,B.cJ,x),1)],y.u),B.r,x,B.h,B.i,0,x),B.m,x,B.nR,new A.J(x,x,w,x,x,x,B.x),x,x,x,x,x,x,x)},
a5Z(d,e){return this.aqn(d,e,!1)},
DJ(d,e){return this.b0U(d,e)},
b0U(d,e){var x=0,w=A.m(y.q),v=1,u=[],t,s,r,q
var $async$DJ=A.i(function(f,g){if(f===1){u.push(g)
x=v}for(;;)switch(x){case 0:r=d.T(y.v).f
v=3
x=6
return A.d(A.d_("xfiles",""),$async$DJ)
case 6:A.bV("xfiles")
x=7
return A.d(K.d0q(e),$async$DJ)
case 7:t=g
A.bV("xfiles")
A.bV("xfiles")
x=8
return A.d(A.DA(t,"comprovativo-"+e.w+".pdf","application/pdf"),$async$DJ)
case 8:v=1
x=5
break
case 3:v=2
q=u.pop()
r.a2(D.c3A)
x=5
break
case 2:x=1
break
case 5:return A.k(null,w)
case 1:return A.j(u.at(-1),w)}})
return A.l($async$DJ,w)}}
C.aQU.prototype={
t(d){var x=null,w=this.c,v=w.e,u=A.V(6),t=w.Q
u=A.eT(u,A.t(x,t==null?x:A.kG(t,x,new C.cDW(),!1,B.b9,x,!1,x,x,x),B.m,B.ab,x,x,x,52,x,x,x,x,52))
t=y.u
w=A.a([A.f(w.z,1,B.N,x,x,B.Q,x,x)],t)
if(v!=null)w.push(A.f(C.dvM(v,!1)+" "+C.dsn(v),x,x,x,x,B.cK,x,x))
return new A.G(B.hC,A.y(A.a([u,B.a3,A.S(A.u(w,B.A,B.h,B.i),1)],t),B.r,x,B.h,B.i,0,x),x)}}
C.agB.prototype={
t(d){var x,w=this,v=null,u=w.c,t=y.u,s=A.a([A.S(A.u(A.a([A.f(u,v,v,v,v,B.Q,v,v),B.an,A.f(w.d,v,v,v,v,B.cK,v,v)],t),B.A,B.h,B.i),1),B.a7,A.f(w.e,v,v,v,v,B.bo,v,v)],t),r=w.f,q=r==null
if(!q)B.e.n(s,A.a([B.af,D.aG8],t))
x=A.t(v,A.y(s,B.r,v,B.h,B.i,0,v),B.m,v,B.nQ,B.cZ,v,v,v,B.ey,v,v,v)
return q?x:A.aq(x,r,"Descarregar "+u)}}
var z=a.updateTypes(["F<MD?>(ak,c)"])
C.d0v.prototype={
$2(d,e){return this.aKw(d,e)},
aKw(d,a0){var x=0,w=A.m(y.a),v,u,t,s,r,q,p,o,n,m,l,k,j,i,h,g,f,e
var $async$$2=A.i(function(a1,a2){if(a1===1)return A.j(a2,w)
for(;;)switch(x){case 0:e=$.M().b
e===$&&A.b()
u=y.w
t=y.b
x=3
return A.d(e.az("my_payment_receipt",A.U(["p_payment_id",a0],u,t),t),$async$$2)
case 3:s=a2
if(!y.B.b(s)){v=null
x=1
break}e=A.f_(s,u,t)
r=y.m.a(e.h(0,"fee_invoice"))
q=A.x(e.h(0,"invoice_nif_choice"))
if(q==="none")p=null
else{u=A.x(e.h(0,"invoice_nif"))
if(u==null){u=q==null?A.x(e.h(0,"account_nif")):null
p=u}else p=u}A.a0(e.h(0,"id"))
u=e.h(0,"type")
u=A.n(u==null?"":u)
t=A.ay(e.h(0,"amount"))
if(t==null)t=null
if(t==null)t=0
o=A.ay(e.h(0,"service_fee"))
if(o==null)o=null
n=e.h(0,"paid_at")
n=A.cn(A.n(n==null?"":n))
n=n==null?null:n.c1()
m=e.h(0,"status")
A.n(m==null?"":m)
m=A.ay(e.h(0,"refunded_amount"))
if(m==null)m=null
if(m==null)m=0
l=e.h(0,"reference")
l=A.n(l==null?"":l)
k=e.h(0,"payer_name")
k=A.n(k==null?"":k)
j=e.h(0,"partner_name")
j=A.n(j==null?"":j)
i=A.x(e.h(0,"partner_logo"))
i=(i==null?null:B.f.C(i).length===0)===!0?null:A.x(e.h(0,"partner_logo"))
h=e.h(0,"partner_address")
h=A.n(h==null?"":h)
g=e.h(0,"event_date")
A.cn(A.n(g==null?"":g))
e=A.ay(e.h(0,"people"))
if(e!=null)B.j.G(e)
e=r==null
g=A.x(e?null:J.h(r,"status"))
f=A.x(e?null:J.h(r,"number"))
v=new C.MD(u,t,o,n,m,l,p,k,j,i,h,g,f,A.x(e?null:J.h(r,"url")))
x=1
break
case 1:return A.k(v,w)}})
return A.l($async$$2,w)},
$S:z+0}
C.bvv.prototype={
$0(){return this.a.DJ(this.b,this.c)},
$S:0}
C.bvu.prototype={
$0(){var x=this.a.CW
x.toString
return A.mi(A.dR(x,0,null),B.hb,null)},
$S:0}
C.cDW.prototype={
$3(d,e,f){return B.kz},
$S:105};(function inheritance(){var x=a.inherit,w=a.inheritMany
x(C.MD,A.Q)
x(C.d0v,A.cd)
x(C.Nk,A.ep)
w(A.bL,[C.bvv,C.bvu])
w(A.C,[C.aQU,C.agB])
x(C.cDW,A.bn)})()
A.bo(b.typeUniverse,JSON.parse('{"Nk":{"I":[],"e":[]},"aQU":{"C":[],"e":[]},"agB":{"C":[],"e":[]}}'))
var y={l:A.A("ap<MD?>"),u:A.A("o<e>"),B:A.A("a4<@,@>"),w:A.A("c"),v:A.A("dd"),b:A.A("@"),m:A.A("a4<@,@>?"),a:A.A("MD?"),q:A.A("~")};(function constants(){var x=a.makeConstList
D.ahE=new A.dv(B.LV,B.aa,B.aa,B.aa)
D.aim=new A.J(null,null,D.ahE,null,null,null,B.x)
D.c7E=new A.O(!0,B.D7,null,null,null,null,14,B.B,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null)
D.clm=new A.z("N\xe3o \xe9 uma fatura",null,D.c7E,null,null,null,null,null,null,null)
D.c7n=new A.O(!0,B.D7,null,null,null,null,13,B.bl,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null)
D.ciZ=new A.z("Serve para saberes o que pagaste. As faturas est\xe3o aqui em cima.",null,D.c7n,null,null,null,null,null,null,null)
D.bA6=x([D.clm,B.an,D.ciZ],y.u)
D.ar5=new A.fl(B.ax,B.h,B.i,B.A,null,B.bW,null,0,D.bA6,null)
D.aG8=new A.aV(B.ry,22,B.z,null,null,null)
D.aIY=new A.f6("O que pagaste",24,null,!0,null)
D.aJc=new A.f6("Pagamento",24,null,!0,null)
D.aJo=new A.f6("Faturas",24,null,!0,null)
D.cnr=new A.z("N\xe3o deu para abrir este comprovativo. Tenta outra vez.",null,B.cK,null,null,null,null,null,null,null)
D.bO0=new A.G(F.rg,D.cnr,null)
D.bOC=new A.G(G.k8,I.MS,null)
D.cku=new A.z("N\xe3o foi poss\xedvel criar o PDF. Tenta outra vez.",null,null,null,null,null,null,null,null,null)
D.c3A=new A.bJ(D.cku,null,null,null,null,null,null,null,null,null,null,null,null,B.W,!1,null,null,null,B.y,null)
D.c8n=new A.O(!0,B.z,null,null,null,null,14,B.B,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,B.cp,null,null)
D.cdV=new A.z("PAGASTE",null,B.aA,null,null,null,null,null,null,null)
D.chX=new A.z("Total da refei\xe7\xe3o",null,B.cK,null,null,null,null,null,null,null)})();(function lazyInitializers(){var x=a.lazyFinal
x($,"ef1","dC6",()=>B.bh.eh(0,new C.d0v(),y.a,y.w))})()};
(a=>{a["sfhZChZ4foJkooZ5vS1MleFKJps="]=a.current})($__dart_deferred_initializers__);