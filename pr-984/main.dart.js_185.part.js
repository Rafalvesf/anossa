((a,b)=>{a[b]=a[b]||{}})(self,"$__dart_deferred_initializers__")
$__dart_deferred_initializers__.current=function(a,b,c,$){var B,C,A={
dKn(d){return new A.G8(d,null)},
G8:function G8(d,e){this.d=d
this.a=e},
aNj:function aNj(){var _=this
_.x=_.w=null
_.y=!1
_.d=$
_.c=_.a=null},
cor:function cor(d){this.a=d},
coj:function coj(d){this.a=d},
cok:function cok(d,e){this.a=d
this.b=e},
col:function col(d,e){this.a=d
this.b=e},
com:function com(d){this.a=d},
con:function con(d){this.a=d},
coo:function coo(d){this.a=d},
cop:function cop(d,e){this.a=d
this.b=e},
coq:function coq(d,e){this.a=d
this.b=e}},D,E,F
B=c[0]
C=c[2]
A=a.updateHolder(c[18],A)
D=c[379]
E=c[222]
F=c[214]
A.G8.prototype={
R(){return new A.aNj()}}
A.aNj.prototype={
ab(){this.am()
$.aC.ry$.push(new A.cor(this))},
K7(){var x=0,w=B.m(y.f),v,u=2,t=[],s=this,r,q,p,o,n
var $async$K7=B.i(function(d,e){if(d===1){t.push(e)
x=u}for(;;)switch(x){case 0:B.vT("partner_invite_open",s.a.d.toUpperCase())
x=s.gO().Y(0,$.b8(),y.e).a!==C.j5?3:4
break
case 3:x=5
return B.d(B.aZd(s.a.d),$async$K7)
case 5:x=1
break
case 4:s.m(new A.coj(s))
u=7
x=10
return B.d(B.ao1(s.a.d),$async$K7)
case 10:r=e
if(s.c==null){x=1
break}s.m(new A.cok(s,r))
u=2
x=9
break
case 7:u=6
n=t.pop()
o=B.ad(n)
if(o instanceof B.a7L){q=o
if(s.c==null){x=1
break}s.m(new A.col(s,q))}else throw n
x=9
break
case 6:x=2
break
case 9:case 1:return B.k(v,w)
case 2:return B.j(t.at(-1),w)}})
return B.l($async$K7,w)},
gapK(){var x=this.gO().Y(0,$.b8(),y.e).b
switch(x==null?null:x.e){case C.dI:x="/home"
break
case C.dy:x="/partner-home"
break
default:x="/eventos"
break}return x},
t(d){var x,w,v,u,t=this,s=null,r="Continuar",q=t.gO().E($.b8(),y.e),p=t.w
if(q.a!==C.j5){x=B.a([new B.fI("Criar conta",new A.com(d),!1,s),new B.ao(B.cY(E.K5,s,s,new A.con(d),s,s),s)],y.l)
x.push(new B.ao(B.cY(D.acw,s,s,new A.coo(d),s,s),s))
w=B.us(x,s,s,"Organiza o teu evento na \xc0 Nossa!: or\xe7amento, convidados, contratos e pagamentos seguros num s\xf3 s\xedtio. Cria conta (ou entra) e o convite fica ligado a ti. Contas novas t\xeam 50 % de desconto na taxa de servi\xe7o da primeira transa\xe7\xe3o.",C.Ho,"Foste convidado para a \xc0 Nossa!")}else{if(!t.y)x=p==null&&t.x==null
else x=!0
if(x)w=C.jZ
else{x=t.x
if(x!=null)w=B.us(B.a([new B.fI(r,new A.cop(t,d),!1,s)],y.l),s,s,x,C.pp,"N\xe3o deu para abrir o convite")
else{x=p.c
v=p.b
u=x?"Convite de "+v:"J\xe1 est\xe1s ligado a "+v
if(!p.d)x=x?v+" convidou-te para a \xc0 Nossa!. Tens 50 % de desconto na taxa de servi\xe7o da tua primeira transa\xe7\xe3o.":"Este convite j\xe1 n\xe3o conta para ti, mas podes usar a app normalmente."
else x=x?v+" convidou-te para a \xc0 Nossa!. Faz as reservas e os pagamentos com eles pela app: fica tudo com contrato, recibo e pagamento protegido.":"J\xe1 tinhas falado com "+v+" pela app \u2014 continua tudo como estava."
w=B.us(B.a([new B.fI(r,new A.coq(t,d),!1,s)],y.l),s,s,x,C.a32,u)}}}return B.cu(s,C.bt,B.bM(!0,new B.G(C.jl,B.bX(w,s,s),s),s,C.a4,!0),!0,s)}}
var z=a.updateTypes([])
A.cor.prototype={
$1(d){return this.a.K7()},
$S:5}
A.coj.prototype={
$0(){return this.a.y=!0},
$S:0}
A.cok.prototype={
$0(){var x=this.a
x.y=!1
x.w=this.b},
$S:0}
A.col.prototype={
$0(){var x=this.a
x.y=!1
x.x=this.b.geA(0)},
$S:0}
A.com.prototype={
$0(){return B.aa(this.a).ad("/comecar",null,y.a)},
$S:0}
A.con.prototype={
$0(){return B.aa(this.a).ad("/login",null,y.a)},
$S:0}
A.coo.prototype={
$0(){return F.a0Z(this.a,null)},
$S:0}
A.cop.prototype={
$0(){var x=this.a.gapK()
return B.aa(this.b).bK(0,x,null)},
$S:0}
A.coq.prototype={
$0(){var x=this.a.gapK()
return B.aa(this.b).bK(0,x,null)},
$S:0};(function inheritance(){var x=a.inherit,w=a.inheritMany
x(A.G8,B.dB)
x(A.aNj,B.dw)
x(A.cor,B.bn)
w(B.bL,[A.coj,A.cok,A.col,A.com,A.con,A.coo,A.cop,A.coq])})()
B.bo(b.typeUniverse,JSON.parse('{"G8":{"I":[],"e":[]},"aNj":{"a_":["G8"]}}'))
var y={e:B.A("cF"),l:B.A("o<e>"),a:B.A("Q?"),f:B.A("~")}};
(a=>{a["zX88ZApNs1QDkFFaB07geKVzFFY="]=a.current})($__dart_deferred_initializers__);