import Std

/- 《新疆维吾尔自治区国防教育条例》
新疆维吾尔自治区人民代表大会常务委员会 · 国家库快照版本 2c90e5ba6a291d8f016d6cd486516165
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d6cd486516165
-/

namespace LocalLaw.«新疆维吾尔自治区».«本级».«新疆维吾尔自治区国防教育条例»

/- 原文
第五条　各级人民政府应当加强对国防教育工作的领导，把国防教育列入国民
经济和社会发展计划。
-/

/- 各级人民政府的行政领导与发展计划。政府应加强工作领导，并将教育工作列入国民经济和社会发展计划。 -/
def meetsLeadershipAndPlanning (leadership includedInPlan : Bool) : Prop :=
  leadership = true ∧ includedInPlan = true

theorem planningIncluded {leadership includedInPlan : Bool}
    (h : meetsLeadershipAndPlanning leadership includedInPlan) :
    includedInPlan = true := h.2

example : meetsLeadershipAndPlanning true true := by
  unfold meetsLeadershipAndPlanning
  decide

example : ¬ meetsLeadershipAndPlanning true false := by
  unfold meetsLeadershipAndPlanning
  decide

/- 原文
第十三条　凡具有接受教育能力的公民，不分民族和宗教信仰，均应当接受国
防教育。
-/

/- 公民受教育义务的适用范围。接受教育能力是本条明示的适用条件，民族和宗教信仰不改变适用结果。 -/
def educationRequired (canReceiveEducation : Bool)
    (_ethnicity _belief : Option String) : Bool :=
  canReceiveEducation

theorem independentOfEthnicityAndBelief (canReceiveEducation : Bool)
    (ethnicity belief otherEthnicity otherBelief : Option String) :
    educationRequired canReceiveEducation ethnicity belief =
    educationRequired canReceiveEducation otherEthnicity otherBelief := rfl

example : educationRequired true none none = true := rfl

example : educationRequired false none none = false := rfl

end LocalLaw.«新疆维吾尔自治区».«本级».«新疆维吾尔自治区国防教育条例»
