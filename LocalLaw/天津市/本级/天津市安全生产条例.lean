import Std

/- 《天津市安全生产条例》
天津市人民代表大会常务委员会 · 索引公布日 2024-09-27，施行日 2024-11-01
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c019279ba0c5f5017
-/

namespace LocalLaw.«天津市».«本级».«天津市安全生产条例»

/- 原文
第三十一条　对危险化学品生产、储存项目相对集中的化工园区或者工业园区内的化工集中区，园区管理机构应当至少每三年开展一次整体性安全风险评估，科学评估区域安全风险，提出消除、降低或者控制安全风险的措施。
-/

/- 化工集中区整体风险评估频次。化工园区或工业园区化工集中区由管理机构至少每三年开展整体评估 -/
def parkRiskAssessmentCompliant (coveredPark properAgency : Bool) (years : Nat) : Bool :=
  coveredPark && properAgency && decide (years ≤ 3)

theorem parkPeriodicRiskAssessmentBoundary : parkRiskAssessmentCompliant true true 3 = true ∧ parkRiskAssessmentCompliant true true 4 = false := by decide

example : parkRiskAssessmentCompliant true true 2 = true := by decide
example : parkRiskAssessmentCompliant true false 2 = false := by decide

end LocalLaw.«天津市».«本级».«天津市安全生产条例»
