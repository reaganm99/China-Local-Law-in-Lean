import Std

/- 《金华市“后陈经验”传承发展条例》
金华市人民代表大会常务委员会 · 索引公布日 2025-12-15，施行日 2026-01-01
https://flk.npc.gov.cn/detail?id=ff8081819bdff260019be49115af212c
-/

namespace LocalLaw.«浙江省».«金华市».«金华市“后陈经验”传承发展条例»

/- 原文
第十五条　每年6月17日所在周为“后陈经验”宣传周。
各级人民政府和有关部门应当在宣传周期间，通过媒体宣传、成果展示、专题研讨等多种形式，开展“后陈经验”传播推广活动，提升“后陈经验”认知度与影响力。
-/

/- 宣传周期间的传播推广义务。各级人民政府或有关部门应在含6月17日的一周内开展推广活动 -/
def promotionDuty (government relevantDepartment weekContainsJune17 : Bool) : Bool :=
  (government || relevantDepartment) && weekContainsJune17

theorem promotionDutyRequiresDesignatedWeek (government relevantDepartment : Bool) :
    promotionDuty government relevantDepartment false = false := by
  simp [promotionDuty]

example : promotionDuty false true true = true := by decide
example : promotionDuty true false false = false := by decide
example : promotionDuty false false true = false := by decide

/- 原文
第十七条　各级人民政府和有关部门对在“后陈经验”传承发展、理论研究和创新实践中做出突出贡献的单位和个人，应当按照有关规定给予褒扬和激励。
-/

/- 对突出贡献者的褒扬和激励。各级人民政府和有关部门依规定褒扬和激励在所列领域作出突出贡献的单位和个人 -/
def recognitionDuty (government relevantDepartment eligibleRecipient
    inheritanceDevelopment theoreticalResearch innovativePractice outstanding : Bool) : Bool :=
  (government || relevantDepartment) && eligibleRecipient &&
    (inheritanceDevelopment || theoreticalResearch || innovativePractice) && outstanding

theorem recognitionRequiresOutstandingContribution
    (government relevantDepartment eligibleRecipient
      inheritanceDevelopment theoreticalResearch innovativePractice : Bool) :
    recognitionDuty government relevantDepartment eligibleRecipient
      inheritanceDevelopment theoreticalResearch innovativePractice false = false := by
  simp [recognitionDuty]

example : recognitionDuty true false true false true false true = true := by decide
example : recognitionDuty true false true false true false false = false := by decide
example : recognitionDuty true false true false false false true = false := by decide

end LocalLaw.«浙江省».«金华市».«金华市“后陈经验”传承发展条例»
