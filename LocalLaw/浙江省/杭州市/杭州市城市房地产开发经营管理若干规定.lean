import Std

/- 《杭州市城市房地产开发经营管理若干规定》
杭州市人民代表大会常务委员会 · 索引公布日 2025-12-08，施行日 2025-12-08
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b91f8c2f54a10
-/

namespace LocalLaw.«浙江省».«杭州市».«杭州市城市房地产开发经营管理若干规定»

/- 原文
第六条　建设、房产行政主管部门应当对本市行政区域内房地产开发经营活动进行日常监督检查。
-/

/- 日常监督检查。建设或房产行政主管部门对杭州市域内的房地产开发经营活动负日常监督检查职责 -/
inductive InspectionAuthority where
  | construction | housing | other

def routineInspectionRequired (authority : InspectionAuthority)
    (inCity isDevelopmentBusiness : Bool) : Bool :=
  match authority with
  | .construction | .housing => inCity && isDevelopmentBusiness
  | .other => false

theorem noRoutineInspectionOutsideCity (authority : InspectionAuthority)
    (isDevelopmentBusiness : Bool) :
    routineInspectionRequired authority false isDevelopmentBusiness = false := by
  cases authority <;> rfl

example : routineInspectionRequired .housing true true = true := by decide
example : routineInspectionRequired .construction true false = false := by decide

/- 原文
第十八条　商品房广告中关于房屋状况以及配套设施的说明应当真实、合法、准确，不得含有虚假或者引人误解的内容。
-/

/- 商品房广告的房屋状况和配套设施说明。相关说明须真实、合法、准确，且不得虚假或引人误解 -/
def adDescriptionCompliant (truthful lawful accurate containsFalsehood misleading : Bool) :
    Bool :=
  truthful && lawful && accurate && !containsFalsehood && !misleading

theorem misleadingDescriptionFails (truthful lawful accurate containsFalsehood : Bool) :
    adDescriptionCompliant truthful lawful accurate containsFalsehood true = false := by
  simp [adDescriptionCompliant]

example : adDescriptionCompliant true true true false false = true := by decide
example : adDescriptionCompliant true false true false false = false := by decide

end LocalLaw.«浙江省».«杭州市».«杭州市城市房地产开发经营管理若干规定»
