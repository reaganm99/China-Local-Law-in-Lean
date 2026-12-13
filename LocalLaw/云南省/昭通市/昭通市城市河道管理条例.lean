import Std

/- 《昭通市城市河道管理条例》
昭通市人民代表大会常务委员会 · 索引公布日 2020-04-09，施行日 2020-06-01
https://flk.npc.gov.cn/detail?id=ff80808171ba0ccc0171e7ebdd4e1528
-/

namespace LocalLaw.«云南省».«昭通市».«昭通市城市河道管理条例»

/- 原文
第一条　为了加强城市河道管理，保障河道安全，提升城市河道生态环境质量，根据《中华人民共和国水法》《中华人民共和国防洪法》《中华人民共和国水污染防治法》《中华人民共和国河道管理条例》等法律、法规，结合本市实际，制定本条例。
-/

/- 立法目的。各项条件同时满足 -/
def riverPurposes (strengthenAdministration protectRiverSafety improveEcologicalQuality : Bool) : Bool := strengthenAdministration && protectRiverSafety && improveEcologicalQuality

theorem riverPurposesRequiresFirst (protectRiverSafety improveEcologicalQuality : Bool) :
    riverPurposes false protectRiverSafety improveEcologicalQuality = false := by rfl

example : riverPurposes true true true = true := by decide
example : riverPurposes false true true = false := by decide

end LocalLaw.«云南省».«昭通市».«昭通市城市河道管理条例»
