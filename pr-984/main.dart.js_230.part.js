((a,b)=>{a[b]=a[b]||{}})(self,"$__dart_deferred_initializers__")
$__dart_deferred_initializers__.current=function(a,b,c,$){var A,C,B={
daJ(d,e,f,g){return new B.Lq(d,e,f,g,null)},
bgo(d,e,f){var x,w,v=f.a,u=e.a,t=Math.pow(v[0]-u[0],2)+Math.pow(v[1]-u[1],2)
if(t===0)return e
x=d.ao(0,e)
w=f.ao(0,e)
return e.al(0,w.rb(A.an(x.NT(w)/t,0,1)))},
dIi(d,e){var x,w,v,u,t,s,r,q=e.a,p=d.ao(0,q),o=e.b,n=o.ao(0,q),m=e.d,l=m.ao(0,q),k=p.NT(n),j=n.NT(n),i=p.NT(l),h=l.NT(l)
if(0<=k&&k<=j&&0<=i&&i<=h)return d
x=e.c
w=[B.bgo(d,q,o),B.bgo(d,o,x),B.bgo(d,x,m),B.bgo(d,m,q)]
v=A.dY()
for(q=d.a,u=1/0,t=0;t<4;++t){s=w[t]
o=s.a
r=Math.sqrt(Math.pow(q[0]-o[0],2)+Math.pow(q[1]-o[1],2))
if(r<u){v.b=s
u=r}}return v.bu()},
dOF(){var x=A.fW()
return new B.aDU(x,$.ac())},
dsc(d,e,f){return Math.log(f/d)/Math.log(e/100)},
dtO(d,e){var x,w,v,u,t,s,r=new A.dy(new Float64Array(16))
r.cd(d)
r.l7(r)
x=e.a
w=e.b
v=new A.ew(new Float64Array(3))
v.ha(x,w,0)
v=r.mL(v)
u=e.c
t=new A.ew(new Float64Array(3))
t.ha(u,w,0)
t=r.mL(t)
w=e.d
s=new A.ew(new Float64Array(3))
s.ha(u,w,0)
s=r.mL(s)
u=new A.ew(new Float64Array(3))
u.ha(x,w,0)
u=r.mL(u)
x=new A.ew(new Float64Array(3))
x.cd(v)
w=new A.ew(new Float64Array(3))
w.cd(t)
v=new A.ew(new Float64Array(3))
v.cd(s)
t=new A.ew(new Float64Array(3))
t.cd(u)
return new B.a8W(x,w,v,t)},
ds_(d,e){var x,w,v,u,t,s,r=[e.a,e.b,e.c,e.d]
for(x=C.U,w=0;w<4;++w){v=r[w]
u=B.dIi(v,d).a
t=v.a
s=u[0]-t[0]
t=u[1]-t[1]
if(Math.abs(s)>Math.abs(x.a))x=new A.K(s,x.b)
if(Math.abs(t)>Math.abs(x.b))x=new A.K(x.a,t)}return B.de_(x)},
de_(d){return new A.K(A.iP(C.j.a5(d.a,9)),A.iP(C.j.a5(d.b,9)))},
dVd(d,e){if(d.l(0,e))return null
return Math.abs(e.a-d.a)>Math.abs(e.b-d.b)?C.bB:C.ax},
Lq:function Lq(d,e,f,g,h){var _=this
_.f=d
_.w=e
_.at=f
_.ax=g
_.a=h},
agt:function agt(d,e,f,g){var _=this
_.d=$
_.e=d
_.f=e
_.w=_.r=null
_.z=_.y=_.x=$
_.at=_.as=_.Q=null
_.ay=_.ax=0
_.ch=null
_.dE$=f
_.bs$=g
_.c=_.a=null},
caK:function caK(){},
aL_:function aL_(d,e,f,g,h,i,j){var _=this
_.c=d
_.d=e
_.e=f
_.f=g
_.r=h
_.w=i
_.a=j},
aDU:function aDU(d,e){var _=this
_.a=d
_.X$=0
_.U$=e
_.ba$=_.b_$=0},
afO:function afO(d,e){this.a=d
this.b=e},
bpg:function bpg(d,e){this.a=d
this.b=e},
amY:function amY(){},
a8W:function a8W(d,e,f,g){var _=this
_.a=d
_.b=e
_.c=f
_.d=g}},D
A=c[0]
C=c[2]
B=a.updateHolder(c[212],B)
D=c[509]
B.Lq.prototype={
R(){var x=null,w=y.z
return new B.agt(new A.cf(x,w),new A.cf(x,w),x,x)}}
B.agt.prototype={
ge3(){var x=this.d
if(x===$){this.a.toString
x=B.dOF()
this.d=x}return x},
gRB(){var x,w=$.aC.aO$.x.h(0,this.e).gaG()
w.toString
x=y.g.a(w).gP(0)
return this.a.f.ZF(new A.af(0,0,0+x.a,0+x.b))},
gX3(){var x=$.aC.aO$.x.h(0,this.f).gaG()
x.toString
x=y.g.a(x).gP(0)
return new A.af(0,0,0+x.a,0+x.b)},
Ek(a0,a1){var x,w,v,u,t,s,r,q,p,o,n,m,l,k,j,i,h,g,f,e,d=this
if(a1.l(0,C.U)){x=new A.dy(new Float64Array(16))
x.cd(a0)
return x}if(d.Q!=null){d.a.toString
switch(3){case 3:break}}w=new A.dy(new Float64Array(16))
w.cd(a0)
w.e8(a1.a,a1.b,0,1)
v=B.dtO(w,d.gX3())
if(d.gRB().gaDl(0))return w
x=d.gRB()
u=d.ay
t=A.fW()
s=x.c
r=x.a
q=s-r
p=x.d
x=x.b
o=p-x
t.e8(q/2,o/2,0,1)
t.r1(u)
t.e8(-q/2,-o/2,0,1)
u=new A.ew(new Float64Array(3))
u.ha(r,x,0)
u=t.mL(u)
q=new A.ew(new Float64Array(3))
q.ha(s,x,0)
q=t.mL(q)
x=new A.ew(new Float64Array(3))
x.ha(s,p,0)
x=t.mL(x)
s=new A.ew(new Float64Array(3))
s.ha(r,p,0)
s=t.mL(s)
r=new Float64Array(3)
new A.ew(r).cd(u)
u=new Float64Array(3)
new A.ew(u).cd(q)
q=new Float64Array(3)
new A.ew(q).cd(x)
x=new Float64Array(3)
new A.ew(x).cd(s)
s=r[0]
p=u[0]
o=q[0]
n=x[0]
m=Math.min(s,Math.min(p,Math.min(o,n)))
r=r[1]
u=u[1]
q=q[1]
x=x[1]
l=Math.min(r,Math.min(u,Math.min(q,x)))
k=Math.max(s,Math.max(p,Math.max(o,n)))
j=Math.max(r,Math.max(u,Math.max(q,x)))
x=new A.ew(new Float64Array(3))
x.ha(m,l,0)
u=new A.ew(new Float64Array(3))
u.ha(k,l,0)
s=new A.ew(new Float64Array(3))
s.ha(k,j,0)
r=new A.ew(new Float64Array(3))
r.ha(m,j,0)
q=new A.ew(new Float64Array(3))
q.cd(x)
x=new A.ew(new Float64Array(3))
x.cd(u)
u=new A.ew(new Float64Array(3))
u.cd(s)
s=new A.ew(new Float64Array(3))
s.cd(r)
i=new B.a8W(q,x,u,s)
h=B.ds_(i,v)
if(h.l(0,C.U))return w
x=w.a1m().a
u=x[0]
x=x[1]
g=a0.CY()
u-=h.a*g
x-=h.b*g
f=new A.dy(new Float64Array(16))
f.cd(a0)
s=new A.ew(new Float64Array(3))
s.ha(u,x,0)
f.ah1(s)
e=B.ds_(i,B.dtO(f,d.gX3()))
if(e.l(0,C.U))return f
s=e.a===0
if(!s&&e.b!==0){x=new A.dy(new Float64Array(16))
x.cd(a0)
return x}u=s?u:0
x=e.b===0?x:0
s=new A.dy(new Float64Array(16))
s.cd(a0)
r=new A.ew(new Float64Array(3))
r.ha(u,x,0)
s.ah1(r)
return s},
a6b(d,e){var x,w,v,u,t,s,r,q=this
if(e===1){x=new A.dy(new Float64Array(16))
x.cd(d)
return x}w=q.ge3().a.CY()
x=q.gX3()
v=q.gRB()
u=q.gX3()
t=q.gRB()
s=Math.max(w*e,Math.max((x.c-x.a)/(v.c-v.a),(u.d-u.b)/(t.d-t.b)))
t=q.a
r=A.an(s,t.ax,t.at)/w
x=new A.dy(new Float64Array(16))
x.cd(d)
x.mQ(r,r,r,1)
return x},
bcf(d,e,f){var x,w,v,u
if(e===0){x=new A.dy(new Float64Array(16))
x.cd(d)
return x}w=this.ge3().nr(f)
x=new A.dy(new Float64Array(16))
x.cd(d)
v=w.a
u=w.b
x.e8(v,u,0,1)
x.r1(-e)
x.e8(-v,-u,0,1)
return x},
T8(d){var x
A:{x=!0
if(D.cug===d){x=!1
break A}if(D.B_===d){this.a.toString
break A}if(D.uA===d||d==null){this.a.toString
break A}x=null}return x},
ao_(d){this.a.toString
if(Math.abs(d.d-1)>Math.abs(0))return D.B_
else return D.uA},
beC(d){var x,w,v=this
v.a.toString
x=v.y
x===$&&A.b()
w=x.r
if(w!=null&&w.a!=null){x.cN(0)
x=v.y
x.su(0,x.a)
x=v.r
if(x!=null)x.a.a0(0,v.gTE())
v.r=null}x=v.z
x===$&&A.b()
w=x.r
if(w!=null&&w.a!=null){x.cN(0)
x=v.z
x.su(0,x.a)
x=v.w
if(x!=null)x.a.a0(0,v.gTK())
v.w=null}v.Q=v.ch=null
v.at=v.ge3().a.CY()
v.as=v.ge3().nr(d.b)
v.ax=v.ay},
beE(d){var x,w,v,u,t,s,r=this,q=r.ge3().a.CY(),p=r.x=d.c,o=r.ge3().nr(p),n=r.ch
if(n===D.uA)n=r.ch=r.ao_(d)
else if(n==null){n=r.ao_(d)
r.ch=n}if(!r.T8(n)){r.a.toString
return}switch(n.a){case 1:n=r.at
n.toString
r.ge3().su(0,r.a6b(r.ge3().a,n*d.d/q))
x=r.ge3().nr(p)
n=r.ge3()
w=r.ge3().a
v=r.as
v.toString
n.su(0,r.Ek(w,x.ao(0,v)))
u=r.ge3().nr(p)
p=r.as
p.toString
if(!B.de_(p).l(0,B.de_(u)))r.as=u
break
case 2:n=d.r
if(n===0){r.a.toString
return}w=r.ax
w.toString
t=w+n
r.ge3().su(0,r.bcf(r.ge3().a,r.ay-t,p))
r.ay=t
break
case 0:if(d.d!==1){r.a.toString
return}if(r.Q==null){n=r.as
n.toString
r.Q=B.dVd(n,o)}n=r.as
n.toString
s=o.ao(0,n)
r.ge3().su(0,r.Ek(r.ge3().a,s))
r.as=r.ge3().nr(p)
break}r.a.toString},
beA(d){var x,w,v,u,t,s,r,q,p,o,n,m,l=this
l.a.toString
l.as=l.ax=l.at=null
x=l.r
if(x!=null)x.a.a0(0,l.gTE())
x=l.w
if(x!=null)x.a.a0(0,l.gTK())
x=l.y
x===$&&A.b()
x.su(0,x.a)
x=l.z
x===$&&A.b()
x.su(0,x.a)
x=l.ch
if(!l.T8(x)){l.Q=null
return}A:{if(D.uA===x){x=d.a.a
if(x.geg()<50){l.Q=null
return}w=l.ge3().a.a1m().a
v=w[0]
w=w[1]
l.a.toString
u=A.aug(0.0000135,v,x.a,0,C.fZ)
l.a.toString
t=A.aug(0.0000135,w,x.b,0,C.fZ)
x=x.geg()
l.a.toString
s=B.dsc(x,0.0000135,10)
x=u.gGv()
r=t.gGv()
q=y.A
p=q.i("fe<bp.T>")
o=l.y
l.r=new A.bd(o,new A.fe(new A.jp(C.o2),new A.bk(new A.K(v,w),new A.K(x,r),q),p),p.i("bd<bp.T>"))
o.e=A.eM(0,0,0,C.j.aq(s*1000),0,0)
o.ak(0,l.gTE())
l.y.cr(0)
break A}if(D.B_===x){x=d.b
w=Math.abs(x)
if(w<0.1){l.Q=null
return}n=l.ge3().a.CY()
l.a.toString
m=A.aug(0.0026999999999999997,n,x/10,0,C.fZ)
l.a.toString
s=B.dsc(w,0.0000135,0.1)
x=m.iy(0,s)
w=y.f
v=w.i("fe<bp.T>")
r=l.z
l.w=new A.bd(r,new A.fe(new A.jp(C.o2),new A.bk(n,x,w),v),v.i("bd<bp.T>"))
r.e=A.eM(0,0,0,C.j.aq(s*1000),0,0)
r.ak(0,l.gTK())
l.z.cr(0)
break A}break A}},
bkE(d){var x,w,v,u,t,s,r,q=this,p=d.geZ(),o=d.gcg(d)
if(y.l.b(d)){x=d.gdN(d)===C.fC
if(x)q.a.toString
if(x){q.a.toString
x=o.al(0,d.gou())
w=d.gou()
v=A.N0(d.ge_(d),null,w,x)
if(!q.T8(D.uA)){q.a.toString
return}u=q.ge3().nr(p)
t=q.ge3().nr(p.ao(0,v))
q.ge3().su(0,q.Ek(q.ge3().a,t.ao(0,u)))
q.a.toString
return}if(d.gou().b===0)return
x=d.gou()
q.a.toString
s=Math.exp(-x.b/200)}else if(y.B.b(d))s=d.ghI(d)
else return
q.a.toString
if(!q.T8(D.B_))return
u=q.ge3().nr(p)
q.ge3().su(0,q.a6b(q.ge3().a,s))
r=q.ge3().nr(p)
q.ge3().su(0,q.Ek(q.ge3().a,r.ao(0,u)))
q.a.toString},
b6U(){var x,w,v,u,t,s,r=this,q=r.y
q===$&&A.b()
q=q.r
if(!(q!=null&&q.a!=null)){r.Q=null
q=r.r
if(q!=null)q.a.a0(0,r.gTE())
r.r=null
q=r.y
q.su(0,q.a)
return}q=r.ge3().a.a1m().a
x=q[0]
q=q[1]
w=r.ge3()
v=r.ge3().a
u=r.ge3()
t=r.r
s=t.b
t=t.a
w.su(0,r.Ek(v,u.nr(s.aD(0,t.gu(t))).ao(0,r.ge3().nr(new A.K(x,q)))))},
b8b(){var x,w,v,u,t,s=this,r=s.z
r===$&&A.b()
r=r.r
if(!(r!=null&&r.a!=null)){s.Q=null
r=s.w
if(r!=null)r.a.a0(0,s.gTK())
s.w=null
r=s.z
r.su(0,r.a)
return}r=s.w
x=r.b
r=r.a
w=x.aD(0,r.gu(r))
r=s.ge3().a.CY()
x=s.ge3()
v=s.x
v===$&&A.b()
u=x.nr(v)
s.ge3().su(0,s.a6b(s.ge3().a,w/r))
t=s.ge3().nr(s.x)
s.ge3().su(0,s.Ek(s.ge3().a,t.ao(0,u)))},
b9p(){this.m(new B.caK())},
ab(){var x=this,w=null
x.am()
x.y=A.cg(w,w,w,w,x)
x.z=A.cg(w,w,w,w,x)
x.ge3().ak(0,x.gapw())},
bh(d){this.by(d)
this.a.toString
return},
q(){var x=this,w=x.y
w===$&&A.b()
w.q()
w=x.z
w===$&&A.b()
w.q()
x.ge3().a0(0,x.gapw())
x.a.toString
w=x.ge3()
w.U$=$.ac()
w.X$=0
x.aT1()},
t(d){var x,w,v,u=this,t=null
u.a.toString
x=u.ge3().a
w=u.a.w
v=new B.aL_(w,u.e,C.y,!0,x,t,t)
return A.yE(C.fR,A.cU(C.bz,v,C.a2,!1,t,t,t,t,t,t,t,t,t,t,u.gbez(),u.gbeB(),u.gbeD(),t,t,t,t,t,t,t,t,t,t,t,!1,new A.K(0,-0.005)),u.f,t,t,t,t,t,u.gbkD(),t)}}
B.aL_.prototype={
t(d){var x=this,w=A.CN(x.w,new A.eZ(x.c,x.d),null,x.r,!0)
return A.r1(w,x.e,null)}}
B.aDU.prototype={
nr(d){var x=this.a,w=new A.dy(new Float64Array(16))
if(w.l7(x)===0)A.ae(A.ha(x,"other","Matrix cannot be inverted"))
x=new A.ew(new Float64Array(3))
x.ha(d.a,d.b,0)
x=w.mL(x).a
return new A.K(x[0],x[1])}}
B.afO.prototype={
K(){return"_GestureType."+this.b}}
B.bpg.prototype={
K(){return"PanAxis."+this.b}}
B.amY.prototype={
bQ(){this.ci()
this.cu()
this.fc()},
q(){var x=this,w=x.bs$
if(w!=null)w.a0(0,x.gf3())
x.bs$=null
x.a8()}}
B.a8W.prototype={
j(d){var x=this
return"[0] "+x.a.j(0)+"\n[1] "+x.b.j(0)+"\n[2] "+x.c.j(0)+"\n[3] "+x.d.j(0)+"\n"},
l(d,e){var x=this
if(e==null)return!1
return e instanceof B.a8W&&x.d.l(0,e.d)&&x.c.l(0,e.c)&&x.b.l(0,e.b)&&x.a.l(0,e.a)},
gF(d){var x=this
return A.ax(x.a,x.b,x.c,x.d,C.b,C.b,C.b,C.b,C.b,C.b,C.b,C.b,C.b,C.b,C.b,C.b,C.b,C.b,C.b,C.b)}}
var z=a.updateTypes(["~()","~(NE)","~(NF)","~(GX)","~(lB)"])
B.caK.prototype={
$0(){},
$S:0};(function aliases(){var x=B.amY.prototype
x.aT1=x.q})();(function installTearOffs(){var x=a._instance_1u,w=a._instance_0u
var v
x(v=B.agt.prototype,"gbeB","beC",1)
x(v,"gbeD","beE",2)
x(v,"gbez","beA",3)
x(v,"gbkD","bkE",4)
w(v,"gTE","b6U",0)
w(v,"gTK","b8b",0)
w(v,"gapw","b9p",0)})();(function inheritance(){var x=a.mixinHard,w=a.inherit,v=a.inheritMany
w(B.Lq,A.I)
w(B.amY,A.a_)
w(B.agt,B.amY)
w(B.caK,A.bL)
w(B.aL_,A.C)
w(B.aDU,A.cQ)
v(A.f9,[B.afO,B.bpg])
w(B.a8W,A.Q)
x(B.amY,A.h_)})()
A.bo(b.typeUniverse,JSON.parse('{"Lq":{"I":[],"e":[]},"agt":{"a_":["Lq"]},"aL_":{"C":[],"e":[]},"aDU":{"cQ":["dy"],"aX":[]}}'))
var y={z:A.A("cf<a_<I>>"),B:A.A("N4"),l:A.A("BW"),g:A.A("al"),A:A.A("bk<K>"),f:A.A("bk<T>")};(function constants(){D.cxX=new B.bpg(3,"free")
D.uA=new B.afO(0,"pan")
D.B_=new B.afO(1,"scale")
D.cug=new B.afO(2,"rotate")})()};
(a=>{a["260yHfdNUqfBZCEeQmM/1viXyiA="]=a.current})($__dart_deferred_initializers__);