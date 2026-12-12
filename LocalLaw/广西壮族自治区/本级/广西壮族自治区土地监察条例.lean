import Std

/- 《广西壮族自治区土地监察条例》
广西壮族自治区人民代表大会常务委员会 · 索引公布日 2024-03-28，施行日 2024-03-28
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ef59ad2853632
-/

namespace LocalLaw.«广西壮族自治区».«本级».«广西壮族自治区土地监察条例»

/- 原文
第二十三条　自然资源行政主管部门立案查处土地违法案件应当符合下列条件：
（一）有明确的行为人；
（二）有违反土地法律、法规的事实；
（三）依照土地法律、法规应当追究法律责任；
（四）属于本级自然资源行政主管部门管辖。
-/

/- 第二十三条。立案查处须具备明确行为人、违法事实、依法应追究法律责任及本级管辖权 -/
def meetsFilingConditions
    (identifiedActor landLawViolation legallyAccountable withinJurisdiction : Bool) : Bool :=
  identifiedActor && landLawViolation && legallyAccountable && withinJurisdiction

theorem missingJurisdictionPrecludesFiling
    (identifiedActor landLawViolation legallyAccountable : Bool) :
    meetsFilingConditions identifiedActor landLawViolation legallyAccountable false = false := by
  simp [meetsFilingConditions]

example : meetsFilingConditions true true true true = true := by decide
example : meetsFilingConditions true true false true = false := by decide

/- 原文
第二十九条　自然资源行政主管部门查处土地违法案件，应当自立案之日起三个月内作出决定。因特殊情况不能按期作出决定的，经报上一级自然资源行政主管部门批准，可以延长期限，但延长的期限不超过三个月。
-/

/- 第二十九条。自立案之日起三个月内作出决定。因特殊情况不能按期决定且经上一级自然资源行政主管部门批准，可以延长至多三个月 -/
def meetsDecisionDeadline (elapsedMonths approvedExtensionMonths : Nat)
    (specialCircumstancesPreventTimelyDecision approvedBySuperiorDepartment : Bool) : Prop :=
  elapsedMonths ≤ 3 ∨
    (specialCircumstancesPreventTimelyDecision = true ∧
      approvedBySuperiorDepartment = true ∧ approvedExtensionMonths ≤ 3 ∧
      elapsedMonths ≤ 3 + approvedExtensionMonths)

theorem decisionDeadlineAtMostSixMonths
    (elapsedMonths approvedExtensionMonths : Nat) (special approved : Bool)
    (withinDeadline : meetsDecisionDeadline elapsedMonths approvedExtensionMonths special approved) :
    elapsedMonths ≤ 6 := by
  rcases withinDeadline with onTime | ⟨_, _, extensionWithinLimit, withinExtension⟩
  · omega
  · omega

example : meetsDecisionDeadline 6 3 true true := by
  simp [meetsDecisionDeadline]

example : ¬ meetsDecisionDeadline 4 3 true false := by
  simp [meetsDecisionDeadline]

example : ¬ meetsDecisionDeadline 7 4 true true := by
  simp [meetsDecisionDeadline]

end LocalLaw.«广西壮族自治区».«本级».«广西壮族自治区土地监察条例»
