import Std

/- 《大连市环境保护条例》
大连市人民代表大会常务委员会 · 索引公布日 2024-10-09，施行日 2024-10-09
https://flk.npc.gov.cn/detail?id=ff808181927f093101932acef5ad0be4
-/

namespace LocalLaw.«辽宁省».«大连市».«大连市环境保护条例»

/- 原文
第二十五条　企业事业单位和其他生产经营者超过污染物排放标准或者超过重点污染物排放总量控制指标排放污染物，生态环境主管部门可以责令其采取限制生产、停产整治等措施；情节严重的，报经有批准权的人民政府批准，对其作出责令停业、关闭的决定。
-/

/- 超标或超总量排放案件中的限制生产、停产整治以及停业、关闭。把超排放标准与超重点污染物排放总量任一项作为基础条件；停业、关闭另需情节严重及有批准权的人民政府批准 -/
structure ExcessEmissionCase where
  exceedsStandard : Bool
  exceedsKeyPollutantCap : Bool
  serious : Bool
  competentGovernmentApproved : Bool

def eligibleForProductionRestrictions (f : ExcessEmissionCase) : Bool :=
  f.exceedsStandard || f.exceedsKeyPollutantCap

def eligibleForClosureDecision (f : ExcessEmissionCase) : Bool :=
  eligibleForProductionRestrictions f && f.serious && f.competentGovernmentApproved

theorem closureRequiresGovernmentApproval (f : ExcessEmissionCase)
    (approval : f.competentGovernmentApproved = false) :
    eligibleForClosureDecision f = false := by
  simp [eligibleForClosureDecision, approval]

example : eligibleForClosureDecision ⟨false, true, true, true⟩ = true := by decide
example : eligibleForClosureDecision ⟨true, false, true, false⟩ = false := by decide
example : eligibleForProductionRestrictions ⟨true, false, true, false⟩ = true := by decide

/- 原文
第四十条　建立和完善生态环境损害赔偿制度。排污单位或者个人违反环境保护法律、法规规定，除依法承担相应的刑事责任、行政责任外，造成环境损害或者生态破坏的，还应当承担相应的生态环境损害赔偿责任。
-/

/- 排污单位或者个人的生态环境损害赔偿责任。以违反环境保护法律法规并造成环境损害或生态破坏作为该项赔偿责任的事实条件 -/
def triggersEcologicalCompensation
    (violatesEnvironmentalLaw causedEnvironmentalDamage causedEcologicalDestruction : Bool) :
    Bool :=
  violatesEnvironmentalLaw && (causedEnvironmentalDamage || causedEcologicalDestruction)

theorem ecologicalDestructionTriggersCompensation (causedEnvironmentalDamage : Bool) :
    triggersEcologicalCompensation true causedEnvironmentalDamage true = true := by
  simp [triggersEcologicalCompensation]

example : triggersEcologicalCompensation true false true = true := by decide
example : triggersEcologicalCompensation true false false = false := by decide
example : triggersEcologicalCompensation false true true = false := by decide

end LocalLaw.«辽宁省».«大连市».«大连市环境保护条例»
