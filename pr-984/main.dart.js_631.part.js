((a,b)=>{a[b]=a[b]||{}})(self,"$__dart_deferred_initializers__")
$__dart_deferred_initializers__.current=function(a,b,c,$){var J,A,C,B={
aYt(d){return B.dZN(d)},
dZN(d){var x=0,w=A.m(y.l),v,u=2,t=[],s,r,q,p,o,n,m,l,k,j,i,h,g
var $async$aYt=A.i(function(e,f){if(e===1){t.push(f)
x=u}for(;;)switch(x){case 0:u=4
r=$.M().b
r===$&&A.b()
x=7
return A.d(r.S("chat_groups").ah(0,"*").V("id",d).c0(),$async$aYt)
case 7:s=f
if(s==null){v=null
x=1
break}r=A.a0(J.h(s,"id"))
q=A.x(J.h(s,"wedding_id"))
if(q==null)q=""
p=A.a0(J.h(s,"name"))
o=A.x(J.h(s,"last_message"))
n=J.h(s,"last_message_at")==null?null:A.dj(A.a0(J.h(s,"last_message_at")))
m=A.x(J.h(s,"created_by"))
l=J.p(J.h(s,"is_direct"),!0)
k=J.p(J.h(s,"is_event_all"),!0)
j=A.x(J.h(s,"photo_url"))
i=A.x(J.h(s,"description"))
v=new A.hx(r,q,p,o,n,!1,m,l,k,j,i)
x=1
break
u=2
x=6
break
case 4:u=3
g=t.pop()
v=null
x=1
break
x=6
break
case 3:x=2
break
case 6:case 1:return A.k(v,w)
case 2:return A.j(t.at(-1),w)}})
return A.l($async$aYt,w)},
h2:function h2(d,e,f,g){var _=this
_.a=d
_.b=e
_.c=f
_.d=g},
cYq:function cYq(){},
cYp:function cYp(d,e){this.a=d
this.b=e},
cWc:function cWc(){},
cXb:function cXb(){}},D
J=c[1]
A=c[0]
C=c[2]
B=a.updateHolder(c[90],B)
D=c[244]
B.h2.prototype={}
var z=a.updateTypes(["F<r<h2>>(ak,c)","F<a4<c,h2>>(ak,c)"])
B.cYq.prototype={
$1(d){return this.aJf(d)},
aJf(d){var x=0,w=A.m(y.W),v,u,t,s,r,q,p,o,n,m,l
var $async$$1=A.i(function(e,f){if(e===1)return A.j(f,w)
for(;;)switch(x){case 0:A.zf(d)
u=$.M()
t=u.b
t===$&&A.b()
s=t.gbe().e.a
if((s==null?null:s.r)==null){v=D.t0
x=1
break}x=3
return A.d(t.S("chat_groups").ah(0,"*").a_t(0,"last_message_at",!1,!1),$async$$1)
case 3:r=f
t=u.b.S("chat_group_members").ah(0,"group_id, last_read_at")
u=u.b.gbe().e.a
s=A.P(y.N,y.X)
m=q=y.P
l=J
x=4
return A.d(t.V("profile_id",(u==null?null:u.r).a),$async$$1)
case 4:m,u=l.b9(f,q),t=A.v(u),u=new A.ab(u,u.gA(u),t.i("ab<X.E>")),t=t.i("X.E")
case 5:if(!u.p()){x=6
break}p=u.d
if(p==null)p=t.a(p)
o=J.a6(p)
n=A.a0(o.h(p,"group_id"))
s.k(0,n,o.h(p,"last_read_at")==null?null:A.dj(A.a0(o.h(p,"last_read_at"))))
x=5
break
case 6:u=A.a([],y.R)
for(t=J.b9(r,q),q=A.v(t),t=new A.ab(t,t.gA(t),q.i("ab<X.E>")),q=q.i("X.E");t.p();){p=t.d
if(p==null)p=q.a(p)
if(s.aB(0,J.h(p,"id")))u.push(new B.cYp(p,s).$0())}v=u
x=1
break
case 1:return A.k(v,w)}})
return A.l($async$$1,w)},
$S:1347}
B.cYp.prototype={
$0(){var x,w,v,u="last_message_at",t=this.a,s=J.a6(t),r=s.h(t,u)==null?A.dj(A.a0(s.h(t,"created_at"))):A.dj(A.a0(s.h(t,u))),q=this.b.h(0,s.h(t,"id")),p=A.a0(s.h(t,"id")),o=A.x(s.h(t,"wedding_id"))
if(o==null)o=""
x=A.a0(s.h(t,"name"))
w=A.x(s.h(t,"last_message"))
if(s.h(t,u)!=null)v=q==null||r.fW(q)
else v=!1
return new A.hx(p,o,x,w,r,v,A.x(s.h(t,"created_by")),J.p(s.h(t,"is_direct"),!0),J.p(s.h(t,"is_event_all"),!0),A.x(s.h(t,"photo_url")),A.x(s.h(t,"description")))},
$S:466}
B.cWc.prototype={
$2(d,e){return this.aIL(d,e)},
aIL(d,e){var x=0,w=A.m(y.v),v,u,t,s,r,q,p,o
var $async$$2=A.i(function(f,g){if(f===1)return A.j(g,w)
for(;;)switch(x){case 0:p=$.M().b
p===$&&A.b()
u=y.z
o=y.j
x=3
return A.d(p.az("event_chat_people",A.U(["p_wedding_id",e],y.N,u),u),$async$$2)
case 3:t=o.a(g)
u=A.a([],y.b)
for(p=J.b9(t,y.P),s=A.v(p),p=new A.ab(p,p.gA(p),s.i("ab<X.E>")),s=s.i("X.E");p.p();){r=p.d
if(r==null)r=s.a(r)
q=J.a6(r)
u.push(new B.h2(A.a0(q.h(r,"profile_id")),A.a0(q.h(r,"full_name")),A.x(q.h(r,"avatar_url")),A.a0(q.h(r,"role"))))}v=u
x=1
break
case 1:return A.k(v,w)}})
return A.l($async$$2,w)},
$S:z+0}
B.cXb.prototype={
$2(d,e){return this.aJ1(d,e)},
aJ1(d,e){var x=0,w=A.m(y.Y),v,u,t,s,r,q,p,o
var $async$$2=A.i(function(f,g){if(f===1)return A.j(g,w)
for(;;)switch(x){case 0:q=$.M().b
q===$&&A.b()
u=y.N
t=y.z
s=A.P(u,y.w)
p=J
o=y.j
x=3
return A.d(q.az("chat_group_people",A.U(["p_group_id",e],u,t),t),$async$$2)
case 3:q=p.b9(o.a(g),y.P),u=A.v(q),q=new A.ab(q,q.gA(q),u.i("ab<X.E>")),u=u.i("X.E")
case 4:if(!q.p()){x=5
break}t=q.d
if(t==null)t=u.a(t)
r=J.a6(t)
s.k(0,A.a0(r.h(t,"profile_id")),new B.h2(A.a0(r.h(t,"profile_id")),A.a0(r.h(t,"full_name")),A.x(r.h(t,"avatar_url")),""))
x=4
break
case 5:v=s
x=1
break
case 1:return A.k(v,w)}})
return A.l($async$$2,w)},
$S:z+1};(function inheritance(){var x=a.inherit,w=a.inheritMany
x(B.h2,A.Q)
x(B.cYq,A.bn)
x(B.cYp,A.bL)
w(A.cd,[B.cWc,B.cXb])})()
var y=(function rtii(){var x=A.A
return{w:x("h2"),R:x("o<hx>"),b:x("o<h2>"),W:x("r<hx>"),v:x("r<h2>"),j:x("r<@>"),Y:x("a4<c,h2>"),P:x("a4<c,@>"),N:x("c"),z:x("@"),l:x("hx?"),X:x("a8?")}})();(function constants(){var x=a.makeConstList
D.t0=x([],y.R)
D.Gx=x([],y.b)})();(function lazyInitializers(){var x=a.lazyFinal
x($,"edx","RV",()=>C.bh.$1$2$retry(new B.cYq(),A.aYB(),y.W))
x($,"ecM","d8G",()=>C.bh.O6(0,new B.cWc(),A.aYB(),y.v,y.N))
x($,"ed7","RU",()=>C.bh.O6(0,new B.cXb(),A.aYB(),y.Y,y.N))})()};
(a=>{a["dJVeZSZrZ7NkSRrg6hz8vxM+jzk="]=a.current})($__dart_deferred_initializers__);