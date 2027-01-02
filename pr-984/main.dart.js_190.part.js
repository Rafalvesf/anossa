((a,b)=>{a[b]=a[b]||{}})(self,"$__dart_deferred_initializers__")
$__dart_deferred_initializers__.current=function(a,b,c,$){var J,A,D,B={oK:function oK(d,e){this.a=d
this.b=e},d_Z:function d_Z(){},d_Y:function d_Y(){}},C
J=c[1]
A=c[0]
D=c[2]
B=a.updateHolder(c[202],B)
C=c[430]
B.oK.prototype={
K(){return"PartnerRelationshipStatus."+this.b}}
var z=a.updateTypes(["F<oK>(ak,c)"])
B.d_Z.prototype={
$2(d,e){return this.aKk(d,e)},
aKk(d,e){var x=0,w=A.m(y.e),v,u,t,s,r
var $async$$2=A.i(function(f,g){if(f===1)return A.j(g,w)
for(;;)switch(x){case 0:t=y.g
s=d.E(A.cA($.cI(),new B.d_Y(),y.l,t),t)
if(s==null){v=C.HN
x=1
break}t=$.M()
u=t.b
u===$&&A.b()
r=J
x=3
return A.d(u.S("bookings").ah(0,"id").V("wedding_id",s).V("partner_id",e).dv("status",["awaiting_deposit","confirmed","completed"]),$async$$2)
case 3:if(r.ef(g)){v=C.a3N
x=1
break}r=J
x=4
return A.d(t.b.S("quote_requests").ah(0,"id").V("wedding_id",s).V("partner_id",e).dv("status",["pending","viewed","proposal_sent"]),$async$$2)
case 4:if(r.ef(g)){v=C.bPI
x=1
break}v=C.HN
x=1
break
case 1:return A.k(v,w)}})
return A.l($async$$2,w)},
$S:z+0}
B.d_Y.prototype={
$1(d){var x=d.b
return x==null?null:x.a},
$S:50};(function inheritance(){var x=a.inherit
x(B.oK,A.f9)
x(B.d_Z,A.cd)
x(B.d_Y,A.bn)})()
var y={l:A.A("eO"),e:A.A("oK"),g:A.A("c?")};(function constants(){C.Fi=new A.aV(D.cw,13,D.u,null,null,null)
C.HN=new B.oK(0,"none")
C.bPI=new B.oK(1,"requestPending")
C.a3N=new B.oK(2,"booked")})();(function lazyInitializers(){var x=a.lazyFinal
x($,"eeN","apm",()=>D.bh.eh(0,new B.d_Z(),y.e,A.A("c")))})()};
(a=>{a["B224TXF201eZERfi42J0r7+uR8U="]=a.current})($__dart_deferred_initializers__);