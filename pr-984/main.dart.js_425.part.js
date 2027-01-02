((a,b)=>{a[b]=a[b]||{}})(self,"$__dart_deferred_initializers__")
$__dart_deferred_initializers__.current=function(a,b,c,$){var J,B,D,F,E,A={
aXM(){var x=0,w=B.m(y.H),v=1,u=[],t,s,r,q,p,o,n,m,l,k,j,i,h
var $async$aXM=B.i(function(d,e){if(d===1){u.push(e)
x=v}for(;;)switch(x){case 0:v=3
x=6
return B.d(B.RD(),$async$aXM)
case 6:t=e
$.cWk=B.dt(J.h(t,"platform_commission_percentage"))
$.det=B.atC(J.h(t,"organizer_fee_tiers"),$.cWk)
n=J.h(t,"partner_fee_tiers")
m=B.ay(J.h(t,"partner_fee_percentage"))
if(m==null)m=null
n=B.atC(n,m==null?0:m)
m=B.ay(J.h(t,"fixed_fee_cents"))
if(m==null)m=null
if(m==null)m=100
l=B.ay(J.h(t,"partner_small_order_cents"))
if(l==null)l=null
if(l==null)l=1500
k=B.ay(J.h(t,"partner_small_fixed_fee_cents"))
if(k==null)k=null
if(k==null)k=50
$.deu=n.aH3(new B.eq(D.GA,0,m/100,l/100,k/100))
s=J.h(t,"partner_fee_tiers")
r=new A.cS7()
if(y.j.b(s)&&J.ef(s)){q=B.a([],y.s)
for(n=J.b9(s,y.f),m=B.v(n),n=new B.ab(n,n.gA(n),m.i("ab<X.E>")),m=m.i("X.E");n.p();){l=n.d
p=l==null?m.a(l):l
l=J.h(p,"up_to")==null?B.n(r.$1(B.dt(J.h(p,"pct"))))+"% acima":B.n(r.$1(B.dt(J.h(p,"pct"))))+"% at\xe9 "+B.ar(B.dt(J.h(p,"up_to")),!1)
J.b2(q,l)}$.dev=J.mW(q,", ")}else{j=B.ay(J.h(t,"partner_fee_percentage"))
o=j==null?0:j
$.dev=o>0?B.n(r.$1(o))+"%":""}v=1
x=5
break
case 3:v=2
h=u.pop()
x=5
break
case 2:x=1
break
case 5:return B.k(null,w)
case 1:return B.j(u.at(-1),w)}})
return B.l($async$aXM,w)},
dnF(d,e,f,g){return new A.qc(g,e,d,f)},
dsV(d){var x
if(typeof d=="number")x=d
else{x=B.fA(B.n(d))
if(x==null)x=0}return x},
drI(d){var x
if(d==null)x=null
else{x=B.cn(B.n(d))
x=x==null?null:x.c1()}return x},
ddq(d){var x,w,v
if(d==null)return"Cliente"
x=J.a6(d)
w=x.h(d,"partner_name_1")
v=D.f.C(J.d0(w==null?"":w))
x=x.h(d,"partner_name_2")
x=new B.a2(B.a([v,D.f.C(J.d0(x==null?"":x))],y.s),new A.cQT(),y.U).a_(0," & ")
return x.length===0?"Cliente":x},
drl(d,e,a0,a1,a2){var x,w,v,u,t,s,r,q,p,o,n,m,l,k,j,i="status",h=null,g=y.N,f=B.P(g,y.a)
for(x=J.bP(a0),w=x.gW(a0);w.p();){v=w.gB(w)
f.k(0,B.a0(J.h(v,"id")),v)}u=new A.cQg(a2)
t=new A.cQh()
w=B.a([],y.P)
for(v=J.bP(a1),s=v.gW(a1);s.p();)w.push(new A.cQf(f,s.gB(s),a2,d,t).$0())
r=B.P(g,y.i)
for(g=v.gW(a1);g.p();){f=g.gB(g)
v=J.a6(f)
if(J.p(v.h(f,i),"paid")){q=B.a0(v.h(f,"booking_id"))
s=r.h(0,q)
if(s==null)s=0
f=v.h(f,"amount")
if(!(typeof f=="number")){f=B.fA(B.n(f))
if(f==null)f=0}r.k(0,q,s+f)}}g=B.a([],y.b)
for(f=x.gW(a0),x=y.Y;f.p();){v=f.gB(f)
s=J.a6(v)
p=s.h(v,"booking_number")
o=x.a(s.h(v,"partner_profiles"))
o=o==null?h:J.h(o,"business_name")
if(o==null)o=a2?d:""
o=F.cUm(p,J.d0(o),s.h(v,"reference"))
p=u.$1(v)
n=t.$1(v)
m=s.h(v,"event_date")
if(m==null)m=h
else{m=B.cn(B.n(m))
m=m==null?h:m.c1()}l=x.a(s.h(v,"events"))
l=l==null?h:J.h(l,"location")
l=J.d0(l==null?"":l)
k=C.bJh.h(0,s.h(v,i))
if(k==null)k=B.n(s.h(v,i))
j=s.h(v,"total_amount")
if(!(typeof j=="number")){j=B.fA(B.n(j))
if(j==null)j=0}v=r.h(0,s.h(v,"id"))
g.push(new A.z5(o,p,n,m,l,k,j,v==null?0:v))}return A.dnF(g,d,w,e)},
cS7:function cS7(){},
z5:function z5(d,e,f,g,h,i,j,k){var _=this
_.a=d
_.b=e
_.c=f
_.d=g
_.e=h
_.f=i
_.r=j
_.w=k},
rL:function rL(d,e,f,g,h,i,j,k,l,m,n){var _=this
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
qc:function qc(d,e,f,g){var _=this
_.a=d
_.b=e
_.c=f
_.d=g},
bxc:function bxc(){},
bxd:function bxd(){},
bx7:function bx7(){},
bxe:function bxe(){},
bxf:function bxf(){},
bx8:function bx8(){},
bxa:function bxa(){},
bxb:function bxb(){},
bx9:function bx9(){},
cQT:function cQT(){},
cQg:function cQg(d){this.a=d},
cQh:function cQh(){},
cQf:function cQf(d,e,f,g,h){var _=this
_.a=d
_.b=e
_.c=f
_.d=g
_.e=h}},C
J=c[1]
B=c[0]
D=c[2]
F=c[175]
E=c[186]
A=a.updateHolder(c[153],A)
C=c[219]
A.z5.prototype={
gGb(){var x=this.r-this.w
return x<0?0:x}}
A.rL.prototype={
gbD3(){return this.e==="Pago"},
gkl(d){var x=this.z
return x>0?x:this.f}}
A.qc.prototype={
gaEE(){var x=this.d
return new B.a2(x,new A.bxc(),B.a7(x).i("a2<1>")).bT(0,0,new A.bxd())},
gaB5(){return D.e.bT(this.c,0,new A.bx7())},
gaEF(){var x=this.d
return new B.a2(x,new A.bxe(),B.a7(x).i("a2<1>")).bT(0,0,new A.bxf())},
gaB6(){return D.e.bT(this.c,0,new A.bx8())},
gbGe(){var x=this.d
return new B.a2(x,new A.bxa(),B.a7(x).i("a2<1>")).bT(0,0,new A.bxb())},
gaBh(){return D.e.bT(C.GD,0,new A.bx9())}}
var z=a.updateTypes(["B(rL)","T(T,rL)","T(T,z5)","T(T,dnG)","rL()"])
A.cS7.prototype={
$1(d){return D.j.av(d,1)===0?D.j.a5(d,0):D.j.a5(d,1)},
$S:184}
A.bxc.prototype={
$1(d){return d.e==="Pago"},
$S:z+0}
A.bxd.prototype={
$2(d,e){var x=e.f,w=e.z
return d+E.dvv(x,w>0?w:x)},
$S:z+1}
A.bx7.prototype={
$2(d,e){return d+E.dvv(e.gGb(),e.r)},
$S:z+2}
A.bxe.prototype={
$1(d){return d.e==="Pago"},
$S:z+0}
A.bxf.prototype={
$2(d,e){var x=e.f,w=e.z
return d+(x+E.mT(x,w>0?w:x))},
$S:z+1}
A.bx8.prototype={
$2(d,e){var x=e.gGb()
return d+(x+E.mT(x,e.r))},
$S:z+2}
A.bxa.prototype={
$1(d){return d.e==="Pago"},
$S:z+0}
A.bxb.prototype={
$2(d,e){var x=e.f,w=e.z
return d+E.mT(x,w>0?w:x)},
$S:z+1}
A.bx9.prototype={
$2(d,e){return D.j.al(d,e.ga9K())},
$S:z+3}
A.cQT.prototype={
$1(d){return d.length!==0},
$S:7}
A.cQg.prototype={
$1(d){var x=J.a6(d),w=y.Y
if(this.a)x=A.ddq(w.a(x.h(d,"events")))
else{x=w.a(x.h(d,"partner_profiles"))
x=x==null?null:J.h(x,"business_name")
x=J.d0(x==null?"Parceiro":x)}return x},
$S:331}
A.cQh.prototype={
$1(d){var x=d==null?null:J.h(d,"proposals")
y.Y.a(x)
x=x==null?null:J.h(x,"title")
return J.d0(x==null?"":x)},
$S:331}
A.cQf.prototype={
$0(){var x,w,v,u,t,s,r,q=this,p=null,o=q.b,n=J.a6(o),m=q.a.h(0,n.h(o,"booking_id")),l=m==null,k=l?p:J.h(m,"events"),j=y.Y,i=A.ddq(j.a(k))
k=j.a(l?p:J.h(m,"partner_profiles"))
k=k==null?p:J.h(k,"business_name")
if(k==null)k=q.c?q.d:""
x=J.d0(k)
k=l?p:J.h(m,"booking_number")
k=F.cUm(k,x,l?p:J.h(m,"reference"))
j=q.c
w=j?i:q.d
j=j?q.d:x
v=C.bJN.h(0,n.h(o,"type"))
if(v==null)v=B.n(n.h(o,"type"))
u=C.bJV.h(0,n.h(o,"status"))
if(u==null)u=B.n(n.h(o,"status"))
t=A.dsV(n.h(o,"amount"))
s=A.drI(n.h(o,"paid_at"))
r=A.drI(n.h(o,"due_at"))
o=n.h(o,"provider")
o=J.d0(o==null?"":o)
n=q.e.$1(m)
return new A.rL(k,w,j,v,u,t,s,r,o,n,A.dsV(l?p:J.h(m,"total_amount")))},
$S:z+4};(function inheritance(){var x=a.inheritMany,w=a.inherit
x(B.bn,[A.cS7,A.bxc,A.bxe,A.bxa,A.cQT,A.cQg,A.cQh])
x(B.Q,[A.z5,A.rL,A.qc])
x(B.cd,[A.bxd,A.bx7,A.bxf,A.bx8,A.bxb,A.bx9])
w(A.cQf,B.bL)})()
var y=(function rtii(){var x=B.A
return{w:x("ce<c,c>"),b:x("o<z5>"),P:x("o<rL>"),s:x("o<c>"),j:x("r<@>"),a:x("a4<c,@>"),f:x("a4<@,@>"),N:x("c"),U:x("a2<c>"),i:x("T"),Y:x("a4<@,@>?"),H:x("~")}})();(function constants(){var x=a.makeConstList
C.bBS=x([],B.A("o<e7n>"))
C.GD=x([],B.A("o<dnG>"))
C.bLZ={awaiting_deposit:0,confirmed:1,completed:2,expired:3,cancelled_by_couple:4,cancelled_by_partner:5,payment_overdue:6,disputed:7}
C.bJh=new B.ce(C.bLZ,["A aguardar sinal","Confirmada","Conclu\xedda","Expirada","Cancelada pelo cliente","Cancelada pelo parceiro","Pagamento em atraso","Em disputa"],y.w)
C.bLz={deposit:0,final_payment:1,guest_share:2}
C.bJN=new B.ce(C.bLz,["Sinal","Pagamento final","Parte de convidado"],y.w)
C.bLQ={paid:0,pending:1,failed:2,refunded:3}
C.bJV=new B.ce(C.bLQ,["Pago","Pendente","Falhou","Reembolsado"],y.w)})()};
(a=>{a["gSgtp284yqSH33AzwWFyEVkcyK0="]=a.current})($__dart_deferred_initializers__);