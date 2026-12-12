import Std

/- 《江苏省农业生态环境保护条例》
江苏省人民代表大会常务委员会 · 索引公布日 2026-07-31，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06bbe2aaf393e
-/

namespace LocalLaw.«江苏省».«本级».«江苏省农业生态环境保护条例»

/- 原文
第二条　在本省行政区域内从事对农业生态环境有影响活动的单位和个人，必须遵守本条例。
-/

/- 本省行政区域内有影响活动的单位和个人。将活动所在地及活动是否影响农业生态环境作为适用条件。 -/
def subjectMustComply (insideProvince activityAffectsEnvironment : Bool) : Bool :=
  insideProvince && activityAffectsEnvironment

theorem regionalObligationConditions (insideProvince activityAffectsEnvironment : Bool) :
    subjectMustComply insideProvince activityAffectsEnvironment = true ↔
      insideProvince = true ∧ activityAffectsEnvironment = true := by
  cases insideProvince <;> cases activityAffectsEnvironment <;> decide

example : subjectMustComply true true = true := by decide
example : subjectMustComply false true = false := by decide

/- 原文
第三十五条　对违反本条例其他规定的行为，有关法律、法规规定应当给予行政处罚的，依照有关法律、法规的规定执行。
-/

/- 违反本条例其他规定的行为与行政处罚依据。其他条款违法并且有关法律或者法规规定应予行政处罚的，适用有关规定。 -/
def applyExternalPenalty (otherProvisionViolated penaltyRequiredByLaw
    penaltyRequiredByRegulation : Bool) : Bool :=
  otherProvisionViolated && (penaltyRequiredByLaw || penaltyRequiredByRegulation)

theorem noExternalPenaltyWithoutLegalBasis (otherProvisionViolated : Bool) :
    applyExternalPenalty otherProvisionViolated false false = false := by
  cases otherProvisionViolated <;> decide

example : applyExternalPenalty true false true = true := by decide
example : applyExternalPenalty false true true = false := by decide

end LocalLaw.«江苏省».«本级».«江苏省农业生态环境保护条例»
