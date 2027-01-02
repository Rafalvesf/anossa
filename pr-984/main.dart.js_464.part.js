((a,b)=>{a[b]=a[b]||{}})(self,"$__dart_deferred_initializers__")
$__dart_deferred_initializers__.current=function(a,b,c,$){var J,A,B,G,H,I,K,L,E,C={
aY8(d){return C.dYf(d)},
dYf(a4){var w=0,v=A.m(x.R),u,t=2,s=[],r,q,p,o,n,m,l,k,j,i,h,g,f,e,d,a0,a1,a2,a3
var $async$aY8=A.i(function(a5,a6){if(a5===1){s.push(a6)
w=t}for(;;)switch(w){case 0:a0=30
a1=48
t=4
i=$.M().b
i===$&&A.b()
w=7
return A.d(i.S("platform_settings").cc(0).V("id",1).e1(0),$async$aY8)
case 7:r=a6
i=A.ay(J.h(r,"cancellation_penalty_days"))
h=i==null?null:B.j.G(i)
a0=h==null?30:h
i=A.ay(J.h(r,"deposit_refund_window_hours"))
g=i==null?null:B.j.G(i)
a1=g==null?48:g
t=2
w=6
break
case 4:t=3
a2=s.pop()
w=6
break
case 3:w=2
break
case 6:q=!0
p=null
o=!1
t=9
i=$.M().b
i===$&&A.b()
w=12
return A.d(i.S("bookings").ah(0,"proposals(deposit_refundable), payments(type, status, paid_at, updated_at)").V("id",a4).c0(),$async$aY8)
case 12:n=a6
i=n
m=i==null?null:J.h(i,"proposals")
if(x.j.b(m))e=J.dl(m)?null:J.fk(m)
else e=m
l=e
i=x.Y.a(l)
i=A.dF(i==null?null:J.h(i,"deposit_refundable"))
q=i!==!1
i=n
i=i==null?null:J.h(i,"payments")
x.g.a(i)
i=J.a9(i==null?B.ak:i)
while(i.p()){k=i.gB(i)
if(!J.p(J.h(k,"status"),"paid"))continue
if(J.p(J.h(k,"type"),"deposit")){d=J.h(k,"paid_at")
if(d==null)d=J.h(k,"updated_at")
j=A.cn(A.a0(d==null?"":d))
if(j!=null)p=j}else o=!0}t=2
w=11
break
case 9:t=8
a3=s.pop()
w=11
break
case 8:w=2
break
case 11:u=new C.azN(p,a1)
w=1
break
case 1:return A.k(u,v)
case 2:return A.j(s.at(-1),v)}})
return A.l($async$aY8,v)},
azN:function azN(d,e){this.b=d
this.e=e},
a0A(d,e){return C.dZM(d,e)},
dZM(d,a0){var w=0,v=A.m(x.D),u,t=2,s=[],r,q,p,o,n,m,l,k,j,i,h,g,f,e
var $async$a0A=A.i(function(a1,a2){if(a1===1){s.push(a2)
w=t}for(;;)switch(w){case 0:t=4
p=$.M()
o=p.b
o===$&&A.b()
n=x.N
m=x.z
w=7
return A.d(o.az("booking_cancel_state",A.U(["p_booking_id",d],n,m),m),$async$a0A)
case 7:r=a2
q=!1
t=9
e=J
w=12
return A.d(p.b.az("booking_cancel_locked",A.U(["p_booking_id",d],n,m),m),$async$a0A)
case 12:q=e.p(a2,!0)
t=4
w=11
break
case 9:t=8
g=s.pop()
w=11
break
case 8:w=4
break
case 11:if(x.f.b(r)){p=A.ay(J.h(r,"paid"))
if(p==null)p=0
o=J.h(r,"held_until")
o=A.cn(A.n(o==null?"":o))
o=o==null?null:o.c1()
n=q
m=J.p(J.h(r,"partial"),!0)
k=A.ay(J.h(r,"partner_keep_pct"))
if(k==null)k=0
j=J.p(J.h(r,"free_refund"),!0)
u=new C.a2c(p,o,n,m,k,j)
w=1
break}t=2
w=6
break
case 4:t=3
f=s.pop()
w=6
break
case 3:w=2
break
case 6:w=13
return A.d(C.aY8(d),$async$a0A)
case 13:i=a2
h=i.b
p=h==null
if(p)o=0
else o=a0==null?0:a0
u=new C.a2c(o,p?null:h.c1().cq(A.eM(0,i.e,0,0,0,0).a),!1,!1,0,!1)
w=1
break
case 1:return A.k(u,v)
case 2:return A.j(s.at(-1),v)}})
return A.l($async$a0A,v)},
dtT(d){return G.Yx[A.d4(d)-1]+" "+A.as(d)+" "+B.aJ[A.ah(d)-1]+" \xe0s "+B.f.aF(B.l.j(A.f1(d)),2,"0")+":"+B.f.aF(B.l.j(A.eW(d)),2,"0")},
dpM(d,e,f,g,h,i,j,k,l){return new C.CY(k,j,g,l,i,h,f,e,d,null)},
a2c:function a2c(d,e,f,g,h,i){var _=this
_.a=d
_.b=e
_.c=f
_.d=g
_.e=h
_.f=i},
CY:function CY(d,e,f,g,h,i,j,k,l,m){var _=this
_.c=d
_.d=e
_.e=f
_.f=g
_.r=h
_.w=i
_.x=j
_.y=k
_.z=l
_.a=m},
aGr:function aGr(d){this.d=d
this.c=this.a=null},
bPn:function bPn(d,e){this.a=d
this.b=e},
bPo:function bPo(d,e){this.a=d
this.b=e},
bPp:function bPp(d,e){this.a=d
this.b=e},
bPq:function bPq(d,e){this.a=d
this.b=e},
bPr:function bPr(d){this.a=d},
aeU:function aeU(d,e,f,g){var _=this
_.c=d
_.d=e
_.e=f
_.a=g},
aiu:function aiu(d,e,f,g){var _=this
_.c=d
_.d=e
_.e=f
_.a=g},
djh(d,e){return new C.asS(d,e,null)},
Pj:function Pj(d,e){this.a=d
this.b=e},
cR5:function cR5(){},
cR4:function cR4(){},
cR6:function cR6(){},
asS:function asS(d,e,f){this.e=d
this.f=e
this.a=f},
b6a:function b6a(d,e,f){this.a=d
this.b=e
this.c=f},
b69:function b69(d){this.a=d},
Qe:function Qe(d,e,f){this.c=d
this.d=e
this.a=f},
ahz:function ahz(d){var _=this
_.d="service_different"
_.e=d
_.f=!1
_.c=_.a=_.r=null},
ciW:function ciW(d){this.a=d},
ciX:function ciX(d){this.a=d},
ciY:function ciY(d,e){this.a=d
this.b=e},
ciZ:function ciZ(d){this.a=d},
cj0:function cj0(d,e){this.a=d
this.b=e},
cj_:function cj_(d,e){this.a=d
this.b=e},
a0H(d,e){var w=0,v=A.m(x.e),u,t,s,r,q,p,o
var $async$a0H=A.i(function(f,g){if(f===1)return A.j(g,v)
for(;;)switch(w){case 0:w=3
return A.d(E.aXM(),$async$a0H)
case 3:t=$.M()
s=t.b
s===$&&A.b()
w=4
return A.d(s.S("bookings").ah(0,"*, partner_profiles(business_name), events(partner_name_1, partner_name_2, location), proposals(title)").V("id",d),$async$a0H)
case 4:r=g
w=5
return A.d(t.b.S("payments").ah(0,"booking_id, type, status, amount, paid_at, due_at, provider").V("booking_id",d).tp(0,"created_at"),$async$a0H)
case 5:q=g
t=J.a6(r)
if(t.ga1(r))p=e?"Parceiro":"Organizador"
else{s=x.Y
if(e){s=s.a(J.h(t.gI(r),"partner_profiles"))
s=s==null?null:J.h(s,"business_name")
s=J.d0(s==null?"Parceiro":s)
p=s}else{s=E.ddq(s.a(J.h(t.gI(r),"events")))
p=s}}if(t.ga1(r))o=""
else{s=x.Y.a(J.h(t.gI(r),"partner_profiles"))
s=s==null?null:J.h(s,"business_name")
o=J.d0(s==null?"":s)}u=E.drl(p,"Reserva "+(t.ga1(r)?"":L.cUm(J.h(t.gI(r),"booking_number"),o,J.h(t.gI(r),"reference"))),r,q,e)
w=1
break
case 1:return A.k(u,v)}})
return A.l($async$a0H,v)}},D,F
J=c[1]
A=c[0]
B=c[2]
G=c[470]
H=c[247]
I=c[274]
K=c[469]
L=c[175]
E=c[153]
C=a.updateHolder(c[82],C)
D=c[468]
F=c[226]
C.azN.prototype={}
C.a2c.prototype={}
C.CY.prototype={
R(){return new C.aGr(new A.aK(B.aw,$.ac()))}}
C.aGr.prototype={
q(){var w=this.d
w.U$=$.ac()
w.X$=0
this.a8()},
t(b0){var w,v,u,t,s,r,q,p,o,n,m,l,k,j,i,h=this,g=null,f=h.a.r,e=f.a,d=f.b,a0=d!=null,a1=!a0||new A.a8(Date.now(),0,!1).eo(d),a2=f.c,a3=!a2,a4=!a3||h.a.e,a5=!h.a.e,a6=a5&&f.d&&e>0,a7=a5&&f.f&&!a1&&e>0,a8=!a4,a9=a8&&a5&&!a1&&e>0&&!a6&&!a7
a5=f.e
if(a5===B.j.dz(a5))w=B.j.a5(a5,0)
else{v=B.j.a5(a5,1)
w=A.aU(v,".",",")}u=a6?B.j.aq(e*a5)/100:0
if(a6)t=e-u
else t=a9?0:e
if(a2){s="J\xe1 est\xe1 pago"
r="Passaram 48 h desde o pagamento: esta reserva j\xe1 n\xe3o pode ser cancelada e o valor n\xe3o \xe9 devolvido. Se precisarem de mudar alguma coisa, falem na conversa."}else{a5=h.a
if(a5.e)if(a4){s="J\xe1 n\xe3o podes cancelar"
r="Depois de aceitares, a reserva s\xf3 pode ser cancelada pelo organizador. Podes propor outro dia ou pedir uma altera\xe7\xe3o."}else{r=e>0&&a0?"O sinal ainda est\xe1 cativo (at\xe9 "+C.dtT(d)+"). Se cancelares, o cliente recebe os "+A.ar(e,!0)+" de volta.":"O cliente ainda n\xe3o pagou nada. Se cancelares, a reserva fica sem efeito."
s="O cliente recebe tudo de volta"}else if(a6){s="Recebes "+A.ar(t,!0)+" de volta"
r="Pagaste h\xe1 mais de 48 h. Podes cancelar, mas a taxa de servi\xe7o n\xe3o \xe9 devolvida e "+w+" % do valor fica para "+h.a.f+" pelo cancelamento."}else if(a7){r="Cancelas dentro do prazo de "+a5.f+": recebes os "+A.ar(e,!0)+" de volta. A taxa de servi\xe7o n\xe3o \xe9 devolvida."
s="Ainda recebes o valor de volta"}else if(a9){s="Perdes o sinal de "+A.ar(e,!0)
r="Pagaste o sinal h\xe1 mais de 48 h: j\xe1 \xe9 de "+h.a.f+". Se cancelares, n\xe3o \xe9 devolvido."}else if(e>0&&a0){r="Pagaste h\xe1 menos de 48 h. Se cancelares at\xe9 "+C.dtT(d)+", recebes os "+A.ar(e,!0)+" de volta."
s="Ainda recebes tudo de volta"}else{r="Se cancelares, "+a5.f+" \xe9 avisado e a reserva fica sem efeito."
s="Ainda n\xe3o pagaste nada"}}q=!a8||a9?B.hu:B.fg
if(a4)p="Se n\xe3o conseguires mesmo fazer o evento, fala com a equipa \xc0 Nossa!."
else{d=h.a
if(d.e)p="O cliente \xe9 avisado na conversa. Esta a\xe7\xe3o n\xe3o pode ser desfeita."
else{d=e>0&&a1&&a0?"Depois dessa hora, o sinal deixa de ser devolvido. Esta a\xe7\xe3o n\xe3o pode ser desfeita.":d.f+" \xe9 avisado na conversa. Esta a\xe7\xe3o n\xe3o pode ser desfeita."
p=d}}d=A.a([],x.L)
a0=e>0
if(a0){if(!a3||a6||a7)a5="Pago"
else a5=h.a.e?"Sinal pago pelo cliente":"Sinal pago"
d.push(new A.R(a5,A.ar(e,!0)))}if(a6)d.push(new A.R("Para "+h.a.f+" ("+w+" %)","\u2212"+A.ar(u,!0)))
if(h.a.e&&a0)d.push(new A.R("Devolvido ao cliente",A.ar(e,!0)))
a5=h.a
if(!a5.e){v=a5.w
v=(v==null?0:v)>0}else v=!1
if(v){a5=a5.w
a5.toString
d.push(new A.R("Resto ("+A.ar(a5,!0)+")","J\xe1 n\xe3o pagas"))}a5=A.aG(b0,g,x.l).w
v=h.a
o=x.p
v=A.y(A.a([A.S(A.u(A.a([A.f(v.c,g,g,g,g,B.aP,g,g),B.an,A.f(v.d,g,g,g,g,B.G,g,g)],o),B.A,B.h,B.i),1),B.af,B.ac],o),B.r,g,B.h,B.i,0,g)
n=A.a([A.vs(A.y(A.a([A.t(g,g,B.m,g,g,new A.J(A.tg(q),g,g,g,g,g,B.as),g,8,B.dc,g,g,g,8),B.af,A.S(A.u(A.a([A.f(s,g,g,g,g,B.Q,g,g),B.an,A.f(r,g,g,g,g,B.c_,g,g)],o),B.A,B.h,B.i),1)],o),B.A,g,B.h,B.i,0,g),B.u,B.dD,16,q)],o)
m=h.a
if(m.e)m=m.y!=null||m.z!=null
else m=!1
if(m){m=A.V(22)
l=A.a([],o)
if(h.a.y!=null)l.push(new C.aeU("Propor outro dia","O sinal fica para o dia novo",new C.bPn(h,b0),g))
k=h.a
if(k.y!=null&&k.z!=null)l.push(B.l4)
if(h.a.z!=null)l.push(new C.aeU("Pedir altera\xe7\xe3o","Pessoas, hora ou o que est\xe1 inclu\xeddo",new C.bPo(h,b0),g))
B.e.n(n,A.a([B.Y,D.ckj,B.O,A.t(g,A.u(l,B.r,B.h,B.i),B.m,g,g,new A.J(B.ab,g,g,m,g,g,B.x),g,g,g,B.d1,g,g,g)],o))}if(d.length!==0&&a8){m=A.V(22)
l=A.a([],o)
for(j=0;k=d.length,j<k;++j){k=j===k-1?g:B.h2
i=d[j]
l.push(A.t(g,A.y(A.a([new A.b3(1,B.ad,A.f(i.a,g,g,g,g,B.G,g,g),g),A.f(i.b,g,g,g,g,B.bo,g,g)],o),B.r,g,B.h,B.i,0,g),B.m,g,g,new A.J(g,g,k,g,g,g,B.x),g,48,g,g,g,g,g))}d=A.a([B.Y,D.cjz,B.O,A.t(g,A.u(l,B.r,B.h,B.i),B.m,g,g,new A.J(B.ab,g,g,m,g,g,B.x),g,g,g,B.d1,g,g,g)],o)
if(!h.a.e&&a0&&a3)B.e.n(d,A.a([B.O,A.y(A.a([D.aBY,A.f(A.ar(t,!0),g,g,g,g,B.bZ,g,g)],o),B.fO,g,B.h,B.i,0,B.aY)],o))
B.e.n(n,d)}if(a8){d=h.a
a0=d.e
a3=A.f(a0?"PORQU\xca":"PORQU\xca (SE QUISERES)",g,g,g,g,B.aA,g,g)
a8=A.V(26)
m=A.aO(B.z,B.K,1.5)
B.e.n(n,A.a([B.Y,a3,B.O,A.t(B.b8,A.ct(g,B.ae,!1,g,!0,B.y,g,A.cw(),h.d,g,g,g,g,g,2,A.iX(g,B.aK,g,g,g,g,g,g,!0,B.aK,g,g,g,g,g,g,!1,g,g,g,g,B.aK,g,g,g,g,g,g,g,g,B.lR,a0?"Diz ao cliente porque cancelas":"Diz a "+d.f+" o que mudou",g,g,g,g,!0,g,g,g,g,!0,!0,!1,g,g,g,g,g,g,g,g,g,g,g,g,g,g),B.a2,!0,g,!0,g,!1,g,B.aF,g,g,g,g,g,g,g,g,1,g,g,!1,"\u2022",g,g,g,g,g,!1,g,g,!1,g,!0,g,B.ar,g,g,g,g,g,g,g,g,g,g,g,B.dw,!0,B.aC,g,B.b2,g,g,g,g),B.m,g,g,new A.J(B.u,g,m,a8,g,g,B.x),g,52,g,B.f6,g,g,g)],o))}n.push(B.Y)
n.push(A.f(p,g,g,g,g,B.c_,g,g))
d=A.dX(A.u(n,B.C,B.h,B.i),B.y,g,g,B.cW,g,B.ax)
if(a4)a0="Falar com a equipa"
else a0=a9?"Cancelar e perder o sinal":"Cancelar reserva"
a0=A.S(new C.aiu(a0,!0,a4?new C.bPp(h,b0):new C.bPq(h,b0),g),1)
a3=a4?"OK":"Manter reserva"
return A.bM(!0,new A.G(new A.Z(0,0,0,a5.f.d),A.u(A.a([new A.G(I.ka,v,g),new A.cG(1,B.aR,d,g),new A.G(H.l7,A.y(A.a([a0,B.a7,A.S(new C.aiu(a3,!1,new C.bPr(b0),g),1)],o),B.r,g,B.h,B.i,0,g),g)],o),B.C,B.h,B.I),g),g,B.a4,!1)}}
C.aeU.prototype={
t(d){var w=null,v=x.p
return A.fH(!1,w,!0,new A.dZ(B.nQ,A.y(A.a([A.S(A.u(A.a([A.f(this.c,w,w,w,w,B.Q,w,w),A.f(this.d,w,w,w,w,B.G,w,w)],v),B.A,B.h,B.I),1),B.wy],v),B.r,w,B.h,B.i,0,w),w),w,!0,w,w,w,w,w,w,w,w,this.e,w,w,w,w,w,w,w)}}
C.aiu.prototype={
t(d){var w,v=null,u=this.e,t=this.c
if(this.d){w=A.fo(v,v,B.u,v,v,v,v,v,v,B.z,v,v,B.iJ,v,B.al,B.b6,v,v,B.d5,v)
w=new A.ao(A.fz(A.f(t,2,v,v,v,v,B.a5,v),u,w),v)
u=w}else{w=A.c8(B.P,v,v,B.u,v,B.iJ,B.al,v,v,B.d5)
w=new A.ao(A.bE(A.f(t,2,v,v,v,v,B.a5,v),u,w),v)
u=w}return A.az(u,52,v)}}
C.Pj.prototype={
gPf(d){var w=this.b
return J.p(w==null?null:J.h(w,"status"),"open")}}
C.asS.prototype={
b3(d,e){var w,v,u,t,s,r=this,q=null,p="resolved",o="resolution",n="Disputa resolvida",m="admin_note",l=e.E($.dgg().$1(r.e),x.v),k=l.gu(l)
if(k==null)return B.ac
w=k.b
if(k.gPf(0)){l=D.a2J.h(0,w==null?q:J.h(w,"reason"))
return r.a2P("A equipa \xc0 Nossa! est\xe1 a analisar: "+(l==null?"disputa aberta":l)+". Recebes uma notifica\xe7\xe3o com a decis\xe3o.",B.hz,D.aEm,"Em disputa")}l=w!=null
v=!1
if(l)if(J.p(J.h(w,"status"),p))v=!(!k.gPf(0)&&D.a9m.v(0,k.a))
if(v){l=$.aJ
v=J.a6(w)
u=D.a2L.h(0,v.h(w,o))
if(u==null)u=n
v=A.x(v.h(w,m))
return r.a2P(v==null?"":v,l,B.ia,u)}if(!(!k.gPf(0)&&D.a9m.v(0,k.a)))return B.ac
v=x.p
u=A.a([],v)
if(l&&J.p(J.h(w,"status"),p)){l=$.aJ
t=J.a6(w)
s=D.a2L.h(0,t.h(w,o))
if(s==null)s=n
t=A.x(t.h(w,m))
B.e.n(u,A.a([r.a2P(t==null?"":t,l,B.ia,s),B.ag],v))}u.push(new A.ao(A.Ok(D.aF0,D.chG,new C.b6a(r,d,e),A.k1(q,q,q,q,q,q,q,q,q,B.a1,q,q,q,q,q,q,q,q,q,q,q)),q))
return A.u(u,B.C,B.h,B.i)},
a2P(d,e,f,g){var w=null,v=A.pv(22),u=A.b_(f,e,w,w,22),t=x.p,s=A.a([A.f(g,w,w,w,w,A.aE(w,w,e,w,w,w,w,w,w,w,w,14,w,w,B.B,w,w,!0,w,w,w,w,w,w,w,w),w,w)],t)
if(d.length!==0)B.e.n(s,A.a([B.am,A.f(d,w,w,w,w,F.Ak,w,w)],t))
return A.t(w,A.y(A.a([u,B.a3,A.S(A.u(s,B.A,B.h,B.i),1)],t),B.A,w,B.h,B.i,0,w),B.m,w,w,v,w,w,w,B.bn,w,w,w)}}
C.Qe.prototype={
R(){return new C.ahz(new A.aK(B.aw,$.ac()))}}
C.ahz.prototype={
q(){var w=this.e
w.U$=$.ac()
w.X$=0
this.a8()},
Sk(){var w=0,v=A.m(x.H),u,t=2,s=[],r=this,q,p,o,n,m,l
var $async$Sk=A.i(function(d,e){if(d===1){s.push(e)
w=t}for(;;)switch(w){case 0:m=r.e
if(B.f.C(m.a.a).length<10){r.m(new C.ciW(r))
w=1
break}r.m(new C.ciX(r))
t=4
p=$.M().b
p===$&&A.b()
o=x.z
w=7
return A.d(p.az("open_dispute",A.U(["p_booking_id",r.a.c,"p_reason",r.d,"p_description",B.f.C(m.a.a)],x.N,o),o),$async$Sk)
case 7:m=r.c
if(m!=null)A.ag(m,!1).ae(!0)
t=2
w=6
break
case 4:t=3
l=s.pop()
m=A.ad(l)
if(m instanceof A.cK){q=m
r.m(new C.ciY(r,q))}else r.m(new C.ciZ(r))
w=6
break
case 3:w=2
break
case 6:case 1:return A.k(u,v)
case 2:return A.j(s.at(-1),v)}})
return A.l($async$Sk,v)},
t(d){var w,v,u,t,s,r,q,p=this,o=null,n=x.N,m=A.db(D.a2J,n,n)
m.L(0,p.a.d?"partner_no_show":"couple_no_show")
n=x.p
w=A.a([],n)
for(v=new A.e9(m,A.v(m).i("e9<1,2>")).gW(0);v.p();){u=v.d
t=A.f(u.b,o,o,o,o,o,o,o)
s=p.d===u.a
r=$.aJ
q=s?B.u:B.z
w.push(A.tA(o,t,new A.O(!0,q,o,o,o,o,o,B.bl,o,o,o,o,o,o,o,o,o,o,o,o,o,o,o,o,o,o),o,new C.cj0(p,u),o,s,r,!1,o))}w=A.a([D.coP,B.av,D.clu,B.Y,A.ex(B.bq,w,B.m,B.bE,8,8),B.aB,A.ct(o,B.ae,!1,o,!0,B.y,o,A.cw(),p.e,o,o,o,o,o,2,B.Rn,B.a2,!0,o,!0,o,!1,o,B.aF,o,o,o,o,o,o,o,o,5,3,o,!1,"\u2022",o,o,o,o,o,!1,o,o,!1,o,!0,o,B.ar,o,o,o,o,o,o,o,o,o,o,o,o,!0,B.aC,o,B.b2,o,o,o,o)],n)
v=p.r
if(v!=null)B.e.n(w,A.a([B.O,A.f(v,o,o,o,o,D.cab,o,o)],n))
w.push(B.Y)
n=p.f?o:p.gb0D()
v=A.c8(B.P,o,o,o,B.f8,o,B.al,o,o,o)
w.push(new A.ao(A.bE(A.f(p.f?"A enviar\u2026":"Enviar disputa",o,o,o,o,o,o,o),n,v),o))
return A.dX(A.u(w,B.C,B.h,B.I),B.y,o,o,B.Po,o,B.ax)}}
var z=a.updateTypes(["F<Pj?>(ak,c)","Qe(L)","F<~>()"])
C.bPn.prototype={
$0(){A.ag(this.b,!1).bb()
this.a.a.y.$0()},
$S:0}
C.bPo.prototype={
$0(){A.ag(this.b,!1).bb()
this.a.a.z.$0()},
$S:0}
C.bPp.prototype={
$0(){A.ag(this.b,!1).bb()
this.a.a.x.$0()},
$S:0}
C.bPq.prototype={
$0(){return A.ag(this.b,!1).ae(B.f.C(this.a.d.a.a))},
$S:0}
C.bPr.prototype={
$0(){return A.ag(this.a,!1).bb()},
$S:0}
C.cR5.prototype={
$2(d,e){return this.aI3(d,e)},
aI3(d,e){var w=0,v=A.m(x.q),u,t=2,s=[],r,q,p,o,n,m
var $async$$2=A.i(function(f,g){if(f===1){s.push(g)
w=t}for(;;)switch(w){case 0:t=4
p=$.M().b
p===$&&A.b()
w=7
return A.d(p.S("bookings").ah(0,"status, disputes(id, status, reason, resolution, refund_amount, admin_note, created_at)").V("id",e).c0(),$async$$2)
case 7:r=g
if(r==null){u=null
w=1
break}p=x.g.a(J.h(r,"disputes"))
if(p==null)p=B.ak
o=J.b9(p,x.P)
o.c3(0,new C.cR4())
q=o
o=A.a0(J.h(r,"status"))
p=J.aZ(q)===0?null:J.fk(q)
u=new C.Pj(o,p)
w=1
break
t=2
w=6
break
case 4:t=3
m=s.pop()
u=null
w=1
break
w=6
break
case 3:w=2
break
case 6:case 1:return A.k(u,v)
case 2:return A.j(s.at(-1),v)}})
return A.l($async$$2,v)},
$S:z+0}
C.cR4.prototype={
$2(d,e){var w="created_at"
return B.f.bj(A.a0(J.h(e,w)),A.a0(J.h(d,w)))},
$S:352}
C.cR6.prototype={
$2(d,e){return null},
$S:1507}
C.b6a.prototype={
$0(){var w=0,v=A.m(x.H),u=this,t
var $async$$0=A.i(function(d,e){if(d===1)return A.j(e,v)
for(;;)switch(w){case 0:t=u.a
w=2
return A.d(A.bx(null,new C.b69(t),!1,u.b,!0,!0,null,x.y),$async$$0)
case 2:if(e===!0)u.c.a9($.dgg().$1(t.e))
return A.k(null,v)}})
return A.l($async$$0,v)},
$S:1}
C.b69.prototype={
$1(d){var w=this.a
return new C.Qe(w.e,w.f,null)},
$S:z+1}
C.ciW.prototype={
$0(){return this.a.r="Explica o que aconteceu (m\xedn. 10 caracteres)."},
$S:0}
C.ciX.prototype={
$0(){var w=this.a
w.f=!0
w.r=null},
$S:0}
C.ciY.prototype={
$0(){var w=this.a
w.f=!1
w.r=this.b.b==="P0001"?"Esta reserva j\xe1 n\xe3o permite abrir disputa (ou j\xe1 tem uma aberta).":y.d},
$S:0}
C.ciZ.prototype={
$0(){var w=this.a
w.f=!1
w.r=y.d},
$S:0}
C.cj0.prototype={
$1(d){var w=this.a
return w.m(new C.cj_(w,this.b))},
$S:11}
C.cj_.prototype={
$0(){return this.a.d=this.b.a},
$S:0};(function installTearOffs(){var w=a._instance_0u
w(C.ahz.prototype,"gb0D","Sk",2)})();(function inheritance(){var w=a.inheritMany,v=a.inherit
w(A.Q,[C.azN,C.a2c,C.Pj])
w(A.I,[C.CY,C.Qe])
w(A.a_,[C.aGr,C.ahz])
w(A.bL,[C.bPn,C.bPo,C.bPp,C.bPq,C.bPr,C.b6a,C.ciW,C.ciX,C.ciY,C.ciZ,C.cj_])
w(A.C,[C.aeU,C.aiu])
w(A.cd,[C.cR5,C.cR4,C.cR6])
v(C.asS,A.ep)
w(A.bn,[C.b69,C.cj0])})()
A.bo(b.typeUniverse,JSON.parse('{"CY":{"I":[],"e":[]},"aGr":{"a_":["CY"]},"aeU":{"C":[],"e":[]},"aiu":{"C":[],"e":[]},"Qe":{"I":[],"e":[]},"asS":{"I":[],"e":[]},"ahz":{"a_":["Qe"]}}'))
var y={d:"N\xe3o foi poss\xedvel abrir a disputa. Tenta novamente."}
var x=(function rtii(){var w=A.A
return{v:w("ap<Pj?>"),D:w("a2c"),w:w("ce<c,c>"),L:w("o<+(c,c)>"),p:w("o<e>"),j:w("r<@>"),P:w("a4<c,@>"),f:w("a4<@,@>"),l:w("dq"),R:w("azN"),e:w("qc"),N:w("c"),y:w("B"),z:w("@"),g:w("r<@>?"),Y:w("a4<@,@>?"),q:w("Pj?"),H:w("~")}})();(function constants(){D.ckv=new A.z("Recebes de volta",null,B.G,null,null,null,null,null,null,null)
D.aBY=new A.b3(1,B.ad,D.ckv,null)
D.aEm=new A.b4(57450,"HeroiconsSolid",null,!1)
D.aF0=new A.aV(K.wt,18,null,null,null,null)
D.bLb={service_not_provided:0,service_different:1,partner_no_show:2,couple_no_show:3,payment_issue:4,other:5}
D.a2J=new A.ce(D.bLb,["Servi\xe7o n\xe3o prestado","Servi\xe7o diferente do combinado","O parceiro n\xe3o apareceu","O organizador n\xe3o apareceu","Problema com pagamento","Outro"],x.w)
D.bL5={refund_full:0,refund_partial:1,partner_favor:2}
D.a2L=new A.ce(D.bL5,["Reembolso total ao organizador","Reembolso parcial ao organizador","Decidido a favor do parceiro"],x.w)
D.bLg={confirmed:0,completed:1,payment_overdue:2}
D.a9m=new A.e0(D.bLg,3,A.A("e0<c>"))
D.cab=new A.O(!0,B.hz,null,null,null,null,12,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null)
D.chG=new A.z("H\xe1 um problema com esta reserva? Abrir disputa",null,null,null,null,null,null,null,null,null)
D.cjz=new A.z("AS CONTAS",null,B.aA,null,null,null,null,null,null,null)
D.ckj=new A.z("O QUE PODES FAZER",null,B.aA,null,null,null,null,null,null,null)
D.clu=new A.z("A equipa \xc0 Nossa! analisa e decide em poucos dias \xfateis. Enquanto isso, a reserva fica em disputa.",null,F.Ak,null,null,null,null,null,null,null)
D.coP=new A.z("Abrir disputa",null,B.Am,null,null,null,null,null,null,null)})();(function lazyInitializers(){var w=a.lazyFinal
w($,"e9T","dgg",()=>B.bh.O6(0,new C.cR5(),new C.cR6(),x.q,x.N))})()};
(a=>{a["tzz+TFargzADsKYOjgl1X4WlCfA="]=a.current})($__dart_deferred_initializers__);