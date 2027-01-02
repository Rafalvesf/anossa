((a,b)=>{a[b]=a[b]||{}})(self,"$__dart_deferred_initializers__")
$__dart_deferred_initializers__.current=function(a,b,c,$){var J,A,C,B={pU:function pU(d,e,f,g,h,i,j){var _=this
_.a=d
_.b=e
_.c=f
_.d=g
_.e=h
_.f=i
_.r=j},bgR:function bgR(){},cXG:function cXG(){}},D
J=c[1]
A=c[0]
C=c[2]
B=a.updateHolder(c[161],B)
D=c[283]
B.pU.prototype={
gAW(){var x,w=this.r
if(w==null||J.p(w.h(0,"attending"),!1))return null
x=y.d.a(w.h(0,"companions"))
return J.aZ(x==null?C.ak:x)},
gay_(){var x,w,v,u=this.r
if(u==null)return null
if(J.p(u.h(0,"attending"),!1))return"Respondeu que n\xe3o vai"
x=y.d.a(u.h(0,"companions"))
if(x==null)x=C.ak
x=J.xu(x,y.B)
w=A.Y(x,x.$ti.i("D.E"))
x=A.x(u.h(0,"dietary"))
v=x==null?null:C.f.C(x)
x=A.a([w.length===0?"Vai sozinho/a":"Vai com "+new A.av(w,new B.bgR(),A.a7(w).i("av<1,@>")).a_(0,", ")],y.x)
if(u.h(0,"menu")!=null)x.push(A.a0(u.h(0,"menu")))
x.push(v==null||v.length===0?"sem alergias":v)
return C.e.a_(x,", ")}}
var z=a.updateTypes(["F<r<pU>>(ak,c)"])
B.bgR.prototype={
$1(d){return J.h(d,"name")},
$S:1400}
B.cXG.prototype={
$2(d,e){return this.aJa(d,e)},
aJa(a3,a4){var x=0,w=A.m(y.D),v,u=2,t=[],s,r,q,p,o,n,m,l,k,j,i,h,g,f,e,d,a0,a1,a2
var $async$$2=A.i(function(a5,a6){if(a5===1){t.push(a6)
x=u}for(;;)switch(x){case 0:u=4
s=null
u=8
p=$.M().b
p===$&&A.b()
x=11
return A.d(p.S("guest_join_requests").ah(0,"id, profile_id, full_name, email, phone, created_at, answers").V("wedding_id",a4).tp(0,"created_at"),$async$$2)
case 11:s=a6
u=4
x=10
break
case 8:u=7
a1=t.pop()
x=A.ad(a1) instanceof A.cK?12:14
break
case 12:p=$.M().b
p===$&&A.b()
x=15
return A.d(p.S("guest_join_requests").ah(0,"id, full_name, email, phone, created_at").V("wedding_id",a4).tp(0,"created_at"),$async$$2)
case 15:s=a6
x=13
break
case 14:throw a1
case 13:x=10
break
case 7:x=4
break
case 10:r=A.a([],y.n)
for(p=J.b9(s,y.y),n=A.v(p),p=new A.ab(p,p.gA(p),n.i("ab<X.E>")),m=y.w,l=y.b,k=y.u,n=n.i("X.E");p.p();){j=p.d
q=j==null?n.a(j):j
j=q
i=J.a6(j)
h=A.a0(i.h(j,"id"))
g=A.x(i.h(j,"profile_id"))
f=A.x(i.h(j,"full_name"))
f=(f==null?null:C.f.C(f).length!==0)===!0?A.a0(i.h(j,"full_name")):"Sem nome"
e=A.x(i.h(j,"email"))
d=A.x(i.h(j,"phone"))
a0=A.dj(A.a0(i.h(j,"created_at")))
j=k.a(i.h(j,"answers"))
j=j==null?null:J.h8(j,m,l)
J.b2(r,new B.pU(h,g,f,e,d,a0,j))}v=r
x=1
break
u=2
x=6
break
case 4:u=3
a2=t.pop()
if(A.ad(a2) instanceof A.cK){v=D.ly
x=1
break}else throw a2
x=6
break
case 3:x=2
break
case 6:case 1:return A.k(v,w)
case 2:return A.j(t.at(-1),w)}})
return A.l($async$$2,w)},
$S:z+0};(function inheritance(){var x=a.inherit
x(B.pU,A.Q)
x(B.bgR,A.bn)
x(B.cXG,A.cd)})()
var y={n:A.A("o<pU>"),x:A.A("o<c>"),D:A.A("r<pU>"),y:A.A("a4<c,@>"),B:A.A("a4<@,@>"),w:A.A("c"),b:A.A("@"),d:A.A("r<@>?"),u:A.A("a4<@,@>?")};(function constants(){var x=a.makeConstList
D.ly=x([],y.n)})();(function lazyInitializers(){var x=a.lazyFinal
x($,"edj","a1j",()=>C.bw.$2$1(new B.cXG(),y.D,y.w))})()};
(a=>{a["yPixFT0nEPAjL7+qy0WYswOjzaM="]=a.current})($__dart_deferred_initializers__);