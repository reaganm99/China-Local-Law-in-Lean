import Std

/- 《浙江省海塘建设管理条例》
浙江省人民代表大会常务委员会 · 索引公布日 2022-07-29，施行日 2022-09-01
https://flk.npc.gov.cn/detail?id=ff8081818225750b018267ecf24743f2
-/

namespace LocalLaw.«浙江省».«本级».«浙江省海塘建设管理条例»

/- 原文
第八条　设区的市、县（市）水行政主管部门应当根据海塘建设规划组织编制海塘建设专项规划，经同级自然资源主管部门审查后，报本级人民政府批准。
海塘建设专项规划的主要内容纳入设区的市、县（市）国土空间详细规划。
-/

/- 海塘建设专项规划。水行政主管部门依海塘建设规划组织编制，经同级自然资源主管部门审查后报本级人民政府批准，并将主要内容纳入国土空间详细规划 -/
def specialPlanSteps (preparedUnderConstructionPlan reviewedBeforeSubmission
    approvedByGovernment mainContentsIncluded : Bool) : Bool :=
  preparedUnderConstructionPlan && reviewedBeforeSubmission &&
    approvedByGovernment && mainContentsIncluded

theorem review_required_before_submission (prepared approved included : Bool) :
    specialPlanSteps prepared false approved included = false := by
  simp [specialPlanSteps]

example : specialPlanSteps true true true true = true := by decide
example : specialPlanSteps true false true true = false := by decide

/- 原文
第十条　海塘根据防潮（洪）标准分为四级：
（一）防潮（洪）标准一百年一遇以上的，为一级海塘；
（二）防潮（洪）标准五十年一遇以上不足一百年一遇的，为二级海塘；
（三）防潮（洪）标准三十年一遇以上不足五十年一遇的，为三级海塘；
（四）防潮（洪）标准二十年一遇以上不足三十年一遇的，为四级海塘。
-/

/- 防潮（洪）标准分级。按防潮（洪）标准重现期的年数适用四级门槛 -/
def seawallGrade (years : Nat) : Option Nat :=
  if 100 ≤ years then some 1
  else if 50 ≤ years then some 2
  else if 30 ≤ years then some 3
  else if 20 ≤ years then some 4
  else none

theorem grade_two_on_fifty_to_under_hundred {years : Nat}
    (lower : 50 ≤ years) (upper : years < 100) :
    seawallGrade years = some 2 := by
  simp [seawallGrade, Nat.not_le.mpr upper, lower]

example : seawallGrade 50 = some 2 := by decide
example : seawallGrade 100 = some 1 := by decide
example : seawallGrade 30 = some 3 := by decide
example : seawallGrade 20 = some 4 := by decide
example : seawallGrade 19 = none := by decide

end LocalLaw.«浙江省».«本级».«浙江省海塘建设管理条例»
