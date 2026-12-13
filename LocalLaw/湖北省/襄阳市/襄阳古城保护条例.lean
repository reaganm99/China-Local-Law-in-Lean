import Std

/- 《襄阳古城保护条例》
襄阳市人民代表大会常务委员会 · 索引公布日 2026-08-10，施行日 2026-08-10
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08a39a0df5ad3
-/

namespace LocalLaw.«湖北省».«襄阳市».«襄阳古城保护条例»

/- 原文
第十三条　襄阳古城保护范围内现存建筑物、构筑物及其他设施不符合襄阳古城保护与利用规划要求的，经部门认定、专家评审以及市人民政府决定，依法予以改造或者拆除。
-/

/- 古城内不合规划既有设施依法改造或拆除的程序条件。部门认定、专家评审和市人民政府决定均为本条列明的程序条件 -/
def measureConditions (existingInArea violatesPlan departmentFinding expertReview cityDecision : Bool) : Bool :=
  existingInArea && violatesPlan && departmentFinding && expertReview && cityDecision

theorem missingExpertReviewBlocksMeasure (inArea nonconforming finding decision : Bool) :
    measureConditions inArea nonconforming finding false decision = false := by
  simp [measureConditions]

example : measureConditions true true true true true = true := by decide
example : measureConditions true true true false true = false := by decide
example : measureConditions true false true true true = false := by decide

end LocalLaw.«湖北省».«襄阳市».«襄阳古城保护条例»
