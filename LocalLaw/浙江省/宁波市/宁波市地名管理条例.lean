import Std

/- 《宁波市地名管理条例》
宁波市人民代表大会常务委员会 · 索引公布日 2025-08-18，施行日 2025-08-18
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198e0439b772792
-/

namespace LocalLaw.«浙江省».«宁波市».«宁波市地名管理条例»

/- 原文
第十四条　除本条例第十二条、第十三条外，其他具有重要地理方位意义的交通运输、水利、电力、通信、气象等设施的命名和更名，在征求所在地县级以上人民政府意见后，由专业主管部门批准。
-/

/- 其他设施的命名和更名。设施具有重要地理方位意义且不属于第十二、十三条时，征求所在地县级以上人民政府意见后进入专业主管部门批准环节 -/
def facilityApprovalCondition
    (importantLocation coveredByArticle12 coveredByArticle13 consulted : Bool) : Bool :=
  importantLocation && !coveredByArticle12 && !coveredByArticle13 && consulted

theorem facilityApprovalNeedsConsultation (under12 under13 : Bool) :
    facilityApprovalCondition true under12 under13 false = false := by
  cases under12 <;> cases under13 <;> decide

example : facilityApprovalCondition true false false true = true := by decide
example : facilityApprovalCondition true false true true = false := by decide

/- 原文
第二十六条　本条例所称历史地名，包括：
（一）具有历史文化价值的地名；
（二）具有纪念意义的地名；
（三）历史悠久或者其他使用五十年以上的地名。
-/

/- 历史地名的认定。历史文化价值、纪念意义、历史悠久或使用满五十年，任一条件成立即可 -/
def historicalName (culturalValue commemorative longHistory : Bool) (yearsUsed : Nat) : Bool :=
  culturalValue || commemorative || longHistory || decide (50 ≤ yearsUsed)

theorem fiftyYearsQualifies (years : Nat) (h : 50 ≤ years) :
    historicalName false false false years = true := by
  simp [historicalName, h]

example : historicalName false false false 50 = true := by decide
example : historicalName false false false 49 = false := by decide

end LocalLaw.«浙江省».«宁波市».«宁波市地名管理条例»
