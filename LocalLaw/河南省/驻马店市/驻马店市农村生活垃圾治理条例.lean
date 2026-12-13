import Std

/- 《驻马店市农村生活垃圾治理条例》
驻马店市人民代表大会常务委员会 · 索引公布日 2026-08-14，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08074c8210f9c
-/

namespace LocalLaw.«河南省».«驻马店市».«驻马店市农村生活垃圾治理条例»

/- 原文
第三条　农村生活垃圾治理坚持政府主导、公众参与、源头治理、因地制宜、综合利用的原则，促进农村生活垃圾的减量化、资源化、无害化。
-/

/- 五项治理原则。分别核对政府主导、公众参与、源头治理、因地制宜和综合利用。 -/
def reflectsPrinciples (governmentLead publicInput sourceControl localAdaptation reuse : Bool) :
    Bool :=
  publicInput && governmentLead && sourceControl && localAdaptation && reuse

theorem principles_require_public_participation (lead source localFit reuse : Bool) :
    reflectsPrinciples lead false source localFit reuse = false := rfl

example : reflectsPrinciples true true true true true = true := rfl
example : reflectsPrinciples true true false true true = false := rfl

/- 原文
第十九条　市人民政府设立的各类开发区管理机构根据市人民政府的授权，依据本条例做好本辖区农村生活垃圾治理工作。
-/

/- 开发区管理机构承办本辖区治理。市政府设立的管理机构依授权承办其辖区内事项。 -/
def zoneHandles (cityEstablished cityAuthorized withinArea : Bool) : Bool :=
  cityEstablished && cityAuthorized && withinArea

theorem authorized_zone_handles_own_area : zoneHandles true true true = true := rfl

example : zoneHandles true false true = false := rfl
example : zoneHandles true true false = false := rfl

end LocalLaw.«河南省».«驻马店市».«驻马店市农村生活垃圾治理条例»
