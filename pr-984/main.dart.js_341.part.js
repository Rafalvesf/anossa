((a,b)=>{a[b]=a[b]||{}})(self,"$__dart_deferred_initializers__")
$__dart_deferred_initializers__.current=function(a,b,c,$){var J,A,C,E,B={
dXo(d){var x,w=d.as
A:{if("awaiting_deposit"===w){x=D.bXm
break A}if("confirmed"===w){x=new A.bU("Em vigor",C.k0,$.aJ)
break A}if("completed"===w){x=d.Q+0.009>=d.y?new A.bU("Conclu\xeddo",C.k0,$.aJ):D.bXA
break A}if("cancelled_by_couple"===w||"cancelled_by_partner"===w){x=D.bX3
break A}if("expired"===w){x=D.bXl
break A}x=D.bX_
break A}return x},
dVh(d){var x,w,v,u=J.bP(d),t=u.bI(d,new B.cRq())
t=A.Y(t,t.$ti.i("D.E"))
x=u.bI(d,new B.cRr())
x=A.Y(x,x.$ti.i("D.E"))
w=u.bI(d,new B.cRs())
w=A.Y(w,w.$ti.i("D.E"))
v=u.bI(d,new B.cRt())
v=A.Y(v,v.$ti.i("D.E"))
u=u.bI(d,new B.cRu())
u=A.Y(u,u.$ti.i("D.E"))
return A.a([new A.R("Aguardam o sinal",t),new A.R("Em vigor",x),new A.R("Conclu\xeddos",w),new A.R("Cancelados",v),new A.R("Outros",u)],y.D)},
dKi(){return new B.Mq(null)},
cRq:function cRq(){},
cRr:function cRr(){},
cRs:function cRs(){},
cRt:function cRt(){},
cRu:function cRu(){},
Mq:function Mq(d){this.a=d},
bq0:function bq0(){},
bq_:function bq_(d){this.a=d},
bpW:function bpW(d){this.a=d},
bpZ:function bpZ(d){this.a=d},
bpY:function bpY(d){this.a=d},
bpX:function bpX(d){this.a=d},
bpU:function bpU(){},
bpV:function bpV(){},
aH5:function aH5(d,e){this.c=d
this.a=e},
bTk:function bTk(d,e){this.a=d
this.b=e},
aIQ:function aIQ(d){this.a=d},
bXu:function bXu(d){this.a=d}},D,F,G
J=c[1]
A=c[0]
C=c[2]
E=c[103]
B=a.updateHolder(c[26],B)
D=c[402]
F=c[115]
G=c[254]
B.Mq.prototype={
b3(d,e){var x=null,w=e.E($.apf(),y.d)
return A.cu(x,C.bt,A.bM(!0,new A.p1(A.a([A.az(x,A.aG(d,C.aH,y.A).w.r.b,x),D.bP9],y.u),A.ix(w,new B.bpZ(e),new B.bq_(e),new B.bq0(),!1,!0,!1),x),x,C.a4,!1),!0,x)}}
B.aH5.prototype={
t(d){var x=null,w=this.c,v=B.dXo(w),u=w.y,t=u<=0?0:C.j.a7(w.Q/u,0,1),s=w.c,r=A.S(A.f(s,x,x,x,x,C.Q,x,x),1),q=A.V(999),p=y.u
q=A.y(A.a([new A.cl(s,44,w.d,!1,!0,x),C.a3,r,A.t(x,A.f(v.a,x,x,x,x,A.aE(x,x,v.c,x,x,x,x,x,x,x,x,12,x,x,C.B,x,x,!0,x,x,x,x,x,x,x,x),x,x),C.m,x,x,new A.J(v.b,x,x,q,x,x,C.x),x,x,x,C.hD,x,x,x)],p),C.r,x,C.h,C.i,0,x)
r=A.a([w.r],y.x)
s=w.e
if(s!=null)r.push(A.Rs(s))
return A.aq(A.t(x,A.u(A.a([q,C.an,A.f(C.e.a_(r,", "),x,x,x,x,C.G,x,x),C.R,new A.jo(t,5,x,C.bM,x),C.av,A.f("Recebido "+A.ar(w.Q,!0)+" de "+A.ar(u,!0),x,x,x,x,C.bJ,x,x)],p),C.A,C.h,C.i),C.m,C.az,x,x,x,x,x,x,x,x,x),new B.bTk(d,w),x)}}
B.aIQ.prototype={
t(d){return A.bX(new A.G(C.bs,A.u(A.a([D.c4F,C.ch,D.cmc,C.O,D.cel,C.bc,E.dpm("Ver pedidos",new B.bXu(d))],y.u),C.r,C.h,C.I),null),null,null)}}
var z=a.updateTypes(["B(hN)","T(T,hN)","e(r<hN>)"])
B.cRq.prototype={
$1(d){return d.as==="awaiting_deposit"},
$S:z+0}
B.cRr.prototype={
$1(d){var x=d.as
if(x!=="confirmed")x=x==="completed"&&d.Q+0.009<d.y
else x=!0
return x},
$S:z+0}
B.cRs.prototype={
$1(d){return d.as==="completed"&&d.Q+0.009>=d.y},
$S:z+0}
B.cRt.prototype={
$1(d){var x=d.as
return C.f.aS(x,"cancelled")||x==="expired"},
$S:z+0}
B.cRu.prototype={
$1(d){var x=d.as
return!C.e.v(D.bAy,x)&&!C.f.aS(x,"cancelled")},
$S:z+0}
B.bq0.prototype={
$0(){return C.hn},
$S:80}
B.bq_.prototype={
$2(d,e){return new A.jL("N\xe3o foi poss\xedvel carregar.",new B.bpW(this.a),null)},
$S:77}
B.bpW.prototype={
$0(){return this.a.a9($.apf())},
$S:0}
B.bpZ.prototype={
$1(d){var x,w,v,u,t,s,r,q,p,o,n,m,l,k,j=null
if(J.dl(d))x=D.ctT
else{x=y.u
w=A.a([new A.f2(new B.bpX(d),j)],x)
for(v=B.dVh(d),u=y.r,t=0;t<5;++t){s=v[t]
r=s.b
q=J.a6(r)
if(q.gbG(r)){q=q.gA(r)
p=A.a([],x)
for(o=A.co(r,0,u),n=J.a9(o.a),m=o.b,o=new A.aN(n,m,A.v(o).i("aN<1>"));o.p();){l=o.c
l=l>=0?new A.R(m+l,n.gB(n)):A.ae(A.bl())
k=A.a([],x)
if(l.a>0)k.push(D.asE)
k.push(new B.aH5(l.b,j))
C.e.n(p,k)}w.push(new A.cH(s.a+" ("+q+")",j,p,16,j))}}w.push(D.aDq)
x=A.C7(A.d3(w,j,D.av3,j,!1,!1),j,new B.bpY(this.a))}return x},
$S:z+2}
B.bpY.prototype={
$0(){var x=0,w=A.m(y.v),v,u=this
var $async$$0=A.i(function(d,e){if(d===1)return A.j(e,w)
for(;;)switch(x){case 0:v=u.a.a9($.apf())
x=1
break
case 1:return A.k(v,w)}})
return A.l($async$$0,w)},
$S:1}
B.bpX.prototype={
$1(d){var x=null,w=this.a,v=J.bP(w),u=v.bT(w,0,new B.bpU()),t=v.bT(w,0,new B.bpV()),s=A.V(22),r=A.aO(C.be,C.K,1),q=A.f(A.ar(u,!1),x,x,x,x,C.qc,x,x),p=v.gA(w)
w=v.gA(w)===1?"contrato":"contratos"
w=A.f(""+p+" "+w,x,x,x,x,C.G,x,x)
v=u<=0?0:t/u
p=y.u
return A.t(x,A.u(A.a([D.ck6,q,w,C.ag,new A.jo(v,10,x,x,x),C.ag,A.ex(C.bq,A.a([new A.eR("Recebido "+A.ar(t,!1),C.en,x),new A.eR("Falta "+A.ar(C.j.a7(u-t,0,1/0),!1),C.eo,x)],p),C.m,C.bE,6,6)],p),C.A,C.h,C.i),C.m,x,x,new A.J(C.u,x,r,s,x,x,C.x),x,x,x,C.dd,x,x,x)},
$S:1543}
B.bpU.prototype={
$2(d,e){return d+e.y},
$S:z+1}
B.bpV.prototype={
$2(d,e){return d+e.Q},
$S:z+1}
B.bTk.prototype={
$0(){return F.dx2(this.a,this.b)},
$S:0}
B.bXu.prototype={
$0(){return A.aa(this.a).bK(0,"/partner-requests",null)},
$S:0};(function inheritance(){var x=a.inheritMany,w=a.inherit
x(A.bn,[B.cRq,B.cRr,B.cRs,B.cRt,B.cRu,B.bpZ,B.bpX])
w(B.Mq,A.ep)
x(A.bL,[B.bq0,B.bpW,B.bpY,B.bTk,B.bXu])
x(A.cd,[B.bq_,B.bpU,B.bpV])
x(A.C,[B.aH5,B.aIQ])})()
A.bo(b.typeUniverse,JSON.parse('{"Mq":{"I":[],"e":[]},"aH5":{"C":[],"e":[]},"aIQ":{"C":[],"e":[]}}'))
var y={d:A.A("ap<r<hN>>"),D:A.A("o<+(c,r<hN>)>"),x:A.A("o<c>"),u:A.A("o<e>"),A:A.A("dq"),r:A.A("hN"),v:A.A("~")};(function constants(){var x=a.makeConstList
D.asE=new A.k8(20,null,null,null,C.be,null)
D.av3=new A.Z(20,12,20,40)
D.aDq=new A.iG("Toca num contrato para ver o valor, o sinal, as condi\xe7\xf5es e falar com o cliente.",16,null)
D.bAy=x(["awaiting_deposit","confirmed","completed","expired"],y.x)
D.bP9=new A.mz("Contratos",null,null,20,!0,null)
D.bX_=new A.bU("Em an\xe1lise",C.ab,C.a1)
D.bX3=new A.bU("Cancelado",C.ab,C.a1)
D.bXl=new A.bU("Expirado",C.ab,C.a1)
D.ND=new A.a5(1,0.984313725490196,0.9372549019607843,0.8274509803921568,C.J)
D.bXm=new A.bU("Aguarda sinal",D.ND,C.i3)
D.bXA=new A.bU("Falta o restante",D.ND,C.i3)
D.c4F=new A.Xl(C.oP,-0.016,96,null)
D.cel=new A.z("Quando um cliente aceitar uma proposta tua, o contrato aparece aqui com o valor, as condi\xe7\xf5es e os pagamentos.",null,G.JR,C.a5,null,null,null,null,null,null)
D.ck6=new A.z("CONTRATADO",null,C.aA,null,null,null,null,null,null,null)
D.cmc=new A.z("Ainda sem contratos",null,C.aP,C.a5,null,null,null,null,null,null)
D.ctT=new B.aIQ(null)})()};
(a=>{a["yi6ak7WyaFIXQlOsafSD4SNzHcw="]=a.current})($__dart_deferred_initializers__);