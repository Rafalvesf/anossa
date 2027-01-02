((a,b)=>{a[b]=a[b]||{}})(self,"$__dart_deferred_initializers__")
$__dart_deferred_initializers__.current=function(a,b,c,$){var C,D,B={
dn0(d){var x=C.b5('[,()"\\\\]',!0,!1,!1)
if(!(x.b.test(d)||d!==D.f.C(d)))return d
x=C.aU(d,"\\","\\\\")
return'"'+C.aU(x,'"','\\"')+'"'},
oS:function oS(d,e){this.a=d
this.b=e},
Gx:function Gx(d,e,f){this.a=d
this.b=e
this.c=f},
bse:function bse(){}},A
C=c[0]
D=c[2]
B=a.updateHolder(c[137],B)
A=c[262]
B.oS.prototype={
K(){return"PostgresChangeFilterType."+this.b},
gbJf(){var x,w=this
A:{if(A.a7E===w){x="in"
break A}if(A.bTu===w){x="is"
break A}if(A.bTn===w){x="isdistinct"
break A}if(A.ze===w||A.bTk===w||A.bTo===w||A.bTp===w||A.bTq===w||A.bTr===w||A.bTs===w||A.bTt===w||A.bTl===w||A.bTm===w){x=w.b
break A}x=null}return x}}
B.Gx.prototype={
j(d){var x=this,w=x.a
if(w===A.a7E)return x.b+"=in.("+C.n(y.h.a(x.c).dH(0,new B.bse(),y.g).a_(0,","))+")"
return x.b+"="+w.gbJf()+"."+B.dn0(x.c)}}
var z=a.updateTypes([])
B.bse.prototype={
$1(d){return B.dn0(d)},
$S:68};(function inheritance(){var x=a.inherit
x(B.oS,C.f9)
x(B.Gx,C.Q)
x(B.bse,C.bn)})()
var y={h:C.A("D<@>"),g:C.A("c")};(function constants(){A.ze=new B.oS(0,"eq")
A.bTk=new B.oS(1,"neq")
A.bTl=new B.oS(10,"match")
A.bTm=new B.oS(11,"imatch")
A.bTn=new B.oS(12,"isDistinct")
A.bTo=new B.oS(2,"lt")
A.bTp=new B.oS(3,"lte")
A.bTq=new B.oS(4,"gt")
A.bTr=new B.oS(5,"gte")
A.a7E=new B.oS(6,"inFilter")
A.bTs=new B.oS(7,"like")
A.bTt=new B.oS(8,"ilike")
A.bTu=new B.oS(9,"isFilter")})()};
(a=>{a["ivD8paFA2FvX3/8WN39lI4uziJc="]=a.current})($__dart_deferred_initializers__);