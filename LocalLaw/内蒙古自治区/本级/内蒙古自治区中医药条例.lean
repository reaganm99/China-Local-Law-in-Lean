import Std

/- 《内蒙古自治区中医药条例》
内蒙古自治区人民代表大会常务委员会 · 索引公布日 2022-05-26，施行日 2022-07-01
https://flk.npc.gov.cn/detail?id=ff80818181669aeb01816b75248a1d6d
-/

namespace LocalLaw.«内蒙古自治区».«本级».«内蒙古自治区中医药条例»

/- 原文
第十二条　旗县级以上人民政府应当为中医药事业的发展提供经费保障，实行事业费财政预算单列，并逐年增长；设立中医药专项经费，用于扶持中医药医疗、教育、科研和开发等重点建设项目。
-/

/- 旗县级以上政府的财政保障。核对事业费预算单列、逐年增长，以及设立专项经费并用于扶持规定范围的重点建设项目。 -/
def fundingMeasures (separate : Bool) (previous current : Nat)
    (fundEstablished supportsKeyProjects : Bool) : Prop :=
  separate = true ∧ previous < current ∧ fundEstablished = true ∧ supportsKeyProjects = true

theorem fundingRequiresAnnualGrowth (separate : Bool) (previous current : Nat)
    (fundEstablished supportsKeyProjects : Bool) (noGrowth : current ≤ previous) :
    ¬ fundingMeasures separate previous current fundEstablished supportsKeyProjects := by
  intro funding
  exact (Nat.not_lt_of_ge noGrowth) funding.2.1

example : fundingMeasures true 100 101 true true := by unfold fundingMeasures; decide
example : ¬ fundingMeasures true 100 100 true true := by unfold fundingMeasures; decide
example : ¬ fundingMeasures true 100 101 true false := by unfold fundingMeasures; decide

/- 原文
第二十一条　中医药专项经费应当专款专用，不得挪用、截留，并接受财政、审计部门的监督。
-/

/- 专项经费用途和监督。专项经费应当专款专用，不得挪用或截留，并接受财政部门和审计部门的监督。 -/
def specialFundCompliance (dedicated diverted withheld fiscalOversight auditOversight : Bool) : Bool :=
  dedicated && !diverted && !withheld && fiscalOversight && auditOversight

theorem noComplianceWithoutAudit (dedicated diverted withheld fiscalOversight : Bool) :
    specialFundCompliance dedicated diverted withheld fiscalOversight false = false := by
  simp [specialFundCompliance]

example : specialFundCompliance true false false true true = true := by decide
example : specialFundCompliance true false false true false = false := by decide
example : specialFundCompliance true false true true true = false := by decide

end LocalLaw.«内蒙古自治区».«本级».«内蒙古自治区中医药条例»
