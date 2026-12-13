import Std

/- 《内蒙古自治区行政执法监督条例》
内蒙古自治区人民代表大会常务委员会 · 索引公布日 2020-11-26，施行日 2020-11-26
https://flk.npc.gov.cn/detail?id=ff8081817b63b935017b7b4861897b93
-/

namespace LocalLaw.«内蒙古自治区».«本级».«内蒙古自治区行政执法监督条例»

/- 原文
第二十七条　行政执法监督机构可以将行政执法监督工作中的有关情况予以通报，发现行政执法问题突出、造成重大影响的，可以约谈有关行政执法部门的负责人。
-/

/- 监督机构约谈负责人的情形。行政执法监督机构发现行政执法问题突出、造成重大影响的，可以约谈有关行政执法部门负责人。 -/
def interviewGrounds (prominentProblem majorImpact : Bool) : Bool :=
  prominentProblem && majorImpact

theorem interviewRequiresBothFindings (prominentProblem majorImpact : Bool) :
    interviewGrounds prominentProblem majorImpact = true ↔
      prominentProblem = true ∧ majorImpact = true := by
  cases prominentProblem <;> cases majorImpact <;> decide

example : interviewGrounds true true = true := rfl
example : interviewGrounds true false = false := rfl
example : interviewGrounds false true = false := rfl

/- 原文
第三十三条　行政执法行为的撤销，不适用以下情形：
（一）撤销可能对公民、法人及其他组织或者社会公共利益造成重大损害的；
（二）法律、法规规定的其他不予撤销的情形。
行政执法行为不予撤销的，行政执法部门应当自行采取补救措施或者由有关机关责令采取补救措施。
-/

/- 撤销例外及补救方式。撤销可能造成条文所列重大损害，或者法律法规另有不予撤销规定的，不适用撤销。不予撤销时，应由执法部门自行补救或者由有关机关责令补救。 -/
def revocationExcluded (riskOfListedMajorHarm otherStatutoryException : Prop) : Prop :=
  riskOfListedMajorHarm ∨ otherStatutoryException

def remedialRuleSatisfied (riskOfListedMajorHarm otherStatutoryException
    departmentRemedies authorityOrdersRemedy : Prop) : Prop :=
  revocationExcluded riskOfListedMajorHarm otherStatutoryException →
    departmentRemedies ∨ authorityOrdersRemedy

theorem exceptionRequiresRemedialRoute (majorHarm otherException selfRemedy orderedRemedy : Prop)
    (compliant : remedialRuleSatisfied majorHarm otherException selfRemedy orderedRemedy)
    (exception : majorHarm ∨ otherException) : selfRemedy ∨ orderedRemedy :=
  compliant exception

example : remedialRuleSatisfied True False False True := fun _ => Or.inr trivial
example : remedialRuleSatisfied False True True False := fun _ => Or.inl trivial
example : ¬ remedialRuleSatisfied False True False False := by
  intro compliant
  exact (compliant (Or.inr trivial)).elim id id

end LocalLaw.«内蒙古自治区».«本级».«内蒙古自治区行政执法监督条例»
