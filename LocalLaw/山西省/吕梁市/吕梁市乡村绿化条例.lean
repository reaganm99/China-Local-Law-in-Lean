import Std

/- 《吕梁市乡村绿化条例》
吕梁市人民代表大会常务委员会 · 索引公布日 2024-04-08，施行日 2024-05-01
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f7b573c0f73eb
-/

namespace LocalLaw.«山西省».«吕梁市».«吕梁市乡村绿化条例»

/- 原文
第三条　乡村绿化应当坚持保护优先、统一规划、因地制宜、社会参与的原则，促进自然生态与人居环境可持续发展。
-/

/- 乡村绿化原则。乡村绿化同时考虑保护优先、统一规划、因地制宜和社会参与。 -/
def GreeningPrinciples (protection planning localFit participation : Bool) : Prop :=
  protection = true ∧ planning = true ∧ localFit = true ∧ participation = true

theorem participation_required {protection planning localFit participation : Bool}
    (h : GreeningPrinciples protection planning localFit participation) :
    participation = true := h.2.2.2

example : GreeningPrinciples true true true true := by
  unfold GreeningPrinciples
  decide

example : ¬ GreeningPrinciples true true true false := by
  unfold GreeningPrinciples
  decide

/- 原文
第十九条　县（市、区）人民政府应当对新造幼林地、未成林地以及其他应当封山育林的林（草）地组织封山育林，公布封育范围和封育期限，设立封育标志，落实封育措施。
-/

/- 县级政府封山育林。新造幼林地、未成林地及其他应封育林草地触发组织封育、公布范围及期限、设标和落实措施的义务。 -/
def ClosureDuty (young immature otherEligible organized scopePublished
    deadlinePublished marked measuresApplied : Bool) : Prop :=
  (young = true ∨ immature = true ∨ otherEligible = true) →
    organized = true ∧ scopePublished = true ∧ deadlinePublished = true ∧
    marked = true ∧ measuresApplied = true

theorem young_forest_deadline {immature otherEligible organized scopePublished
    deadlinePublished marked measuresApplied : Bool}
    (h : ClosureDuty true immature otherEligible organized scopePublished
      deadlinePublished marked measuresApplied) : deadlinePublished = true :=
  (h (Or.inl rfl)).2.2.1

example : ClosureDuty false true false true true true true true := by
  unfold ClosureDuty
  decide

example : ¬ ClosureDuty false false true true true false true true := by
  unfold ClosureDuty
  decide

end LocalLaw.«山西省».«吕梁市».«吕梁市乡村绿化条例»
