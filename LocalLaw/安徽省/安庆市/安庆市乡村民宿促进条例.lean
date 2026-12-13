import Std

/- 《安庆市乡村民宿促进条例》
安庆市人民代表大会常务委员会 · 索引公布日 2024-01-09，施行日 2024-05-01
https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d1f67e0ee1e36
-/

namespace LocalLaw.«安徽省».«安庆市».«安庆市乡村民宿促进条例»

/- 原文
第二十一条　乡村民宿经营者应当严格落实污水处理措施，未经处理或者处理不达标的污水不得直排水体环境。
-/

/- 污水直排限制。未经处理或处理不达标的污水不得直排水体环境 -/
def homestayDischargeRestrictionMet (directDischarge treated meetsStandards : Bool) : Bool :=
  !directDischarge || (treated && meetsStandards)

theorem directDischargeRequiresTreatmentAndCompliance
    (treated meetsStandards : Bool)
    (compliant : homestayDischargeRestrictionMet true treated meetsStandards = true) :
    treated = true ∧ meetsStandards = true := by
  simpa [homestayDischargeRestrictionMet] using compliant

example : homestayDischargeRestrictionMet true true true = true := by decide
example : homestayDischargeRestrictionMet true true false = false := by decide

end LocalLaw.«安徽省».«安庆市».«安庆市乡村民宿促进条例»
