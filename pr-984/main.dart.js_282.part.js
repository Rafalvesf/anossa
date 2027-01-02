((a,b)=>{a[b]=a[b]||{}})(self,"$__dart_deferred_initializers__")
$__dart_deferred_initializers__.current=function(a,b,c,$){var J,A,D,B={
dWJ(d){var x,w,v,u,t,s,r,q,p,o,n=null,m=J.a6(d),l=y.A,k=l.a(m.h(d,"partner_profiles")),j=l.a(m.h(d,"quote_requests")),i=k==null,h=i?n:J.h(k,"partner_profile_categories")
y.d.a(h)
x=h==null?D.ak:h
h=J.a6(x)
w=h.ga1(x)?n:l.a(J.h(y.y.a(h.gI(x)),"partner_categories"))
l=j==null
v=A.x(l?n:J.h(j,"event_date"))
h=A.a0(m.h(d,"id"))
u=A.a0(l?n:J.h(j,"wedding_id"))
l=A.x(i?n:J.h(k,"business_name"))
if(l==null)l="Parceiro"
i=A.x(m.h(d,"partner_id"))
t=A.x(w==null?n:J.h(w,"label_pt"))
s=A.a0(m.h(d,"title"))
A.x(m.h(d,"description"))
r=A.dt(m.h(d,"price"))
q=A.dt(m.h(d,"deposit_amount"))
p=v==null?n:A.dj(v)
o=A.dF(m.h(d,"deposit_refundable"))
m=m.h(d,"expires_at")
m=A.cn(A.n(m==null?"":m))
m=m==null?n:m.c1()
return new B.ma(h,u,l,i,t,s,r,q,p,o!==!1,m)},
d0y:function d0y(){},
d0x:function d0x(){},
ma:function ma(d,e,f,g,h,i,j,k,l,m,n){var _=this
_.a=d
_.b=e
_.c=f
_.d=g
_.e=h
_.f=i
_.w=j
_.x=k
_.y=l
_.z=m
_.Q=n}},C
J=c[1]
A=c[0]
D=c[2]
B=a.updateHolder(c[187],B)
C=c[230]
B.ma.prototype={}
var z=a.updateTypes(["F<r<ma>>(ak)","ma(a4<c,@>)"])
B.d0y.prototype={
$1(d){return this.aKx(d)},
aKx(d){var x=0,w=A.m(y.E),v,u,t,s
var $async$$1=A.i(function(e,f){if(e===1)return A.j(f,w)
for(;;)switch(x){case 0:u=y.w
t=d.E(A.cA($.b8(),new B.d0x(),y.e,u),u)
if(t==null){v=C.lu
x=1
break}u=$.M().b
u===$&&A.b()
s=J
x=3
return A.d(u.S("proposals").ah(0,"id, partner_id, title, description, price, deposit_amount, deposit_refundable, expires_at, quote_requests(wedding_id, event_date), partner_profiles(business_name, partner_profile_categories(partner_categories(label_pt)))").V("couple_id",t).V("status","sent").cj(0,"created_at",!1),$async$$1)
case 3:v=s.da(f,B.e_v(),y.F).bk(0)
x=1
break
case 1:return A.k(v,w)}})
return A.l($async$$1,w)},
$S:z+0}
B.d0x.prototype={
$1(d){var x=d.b
return x==null?null:x.a},
$S:16};(function installTearOffs(){var x=a._static_1
x(B,"e_v","dWJ",1)})();(function inheritance(){var x=a.inheritMany,w=a.inherit
x(A.bn,[B.d0y,B.d0x])
w(B.ma,A.Q)})()
var y={e:A.A("cF"),E:A.A("r<ma>"),y:A.A("a4<c,@>"),F:A.A("ma"),d:A.A("r<@>?"),A:A.A("a4<c,@>?"),w:A.A("c?")};(function constants(){var x=a.makeConstList
C.lu=x([],A.A("o<ma>"))})();(function lazyInitializers(){var x=a.lazyFinal
x($,"ef4","tq",()=>A.dL(new B.d0y(),null,!1,null,null,y.E))})()};
(a=>{a["Be4YrMKE8LWjw2KhDDYLOpFNDR4="]=a.current})($__dart_deferred_initializers__);