import Std

/- 《广西壮族自治区燃气管理条例》
广西壮族自治区人民代表大会常务委员会 · 索引公布日 2025-11-27，施行日 2025-11-27
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b074bbfd737c8
-/

namespace LocalLaw.«广西壮族自治区».«本级».«广西壮族自治区燃气管理条例»

/- 原文
第九条　设区的市、县（市）人民政府燃气管理部门应当会同有关部门，依据国民经济和社会发展规划、国土空间规划、能源规划以及上一级燃气发展规划，结合本地实际，组织编制本行政区域的燃气发展规划，报本级人民政府批准后组织实施，并报上一级人民政府燃气管理部门备案。
经批准的燃气发展规划不得擅自变更或者调整；确实需要变更或者调整的，应当按照原程序报批、备案。
-/

/- 已批准燃气发展规划的变更或者调整。确需变更或者调整时，应当按照原程序报批并备案。 -/
def gasPlanChangeProcedure (necessary originalApproval originalFiling : Bool) : Bool :=
  necessary && originalApproval && originalFiling

theorem gasPlanChangeRequiresFiling (necessary originalApproval : Bool) :
    gasPlanChangeProcedure necessary originalApproval false = false := by
  simp [gasPlanChangeProcedure]

example : gasPlanChangeProcedure true true true = true := by decide
example : gasPlanChangeProcedure true true false = false := by decide

/- 原文
第二十二条　燃气管理部门应当根据特许经营协议和城乡建设发展趋势，对管道燃气经营者经营情况进行中期评估。评估周期一般不低于二年，特殊情况下可以实施年度评估。
-/

/- 管道燃气经营者中期评估周期。按整年建模，通常不少于二年，特殊情况下可以年度评估。 -/
def gasAssessmentCycle (years : Nat) (specialCircumstances : Bool) : Prop :=
  2 ≤ years ∨ (years = 1 ∧ specialCircumstances = true)

theorem annualGasAssessmentRequiresSpecialCircumstances (specialCircumstances : Bool) :
    gasAssessmentCycle 1 specialCircumstances ↔ specialCircumstances = true := by
  simp [gasAssessmentCycle]

example : gasAssessmentCycle 2 false := by unfold gasAssessmentCycle; decide
example : gasAssessmentCycle 1 true := by unfold gasAssessmentCycle; decide
example : ¬ gasAssessmentCycle 1 false := by unfold gasAssessmentCycle; decide

end LocalLaw.«广西壮族自治区».«本级».«广西壮族自治区燃气管理条例»
