import Std

/- 《内蒙古自治区全民健身条例》
内蒙古自治区人民代表大会常务委员会 · 索引公布日 2015-05-22
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f03df53000
-/

namespace LocalLaw.«内蒙古自治区».«本级».«内蒙古自治区全民健身条例»

/- 原文
第十七条　行业体育协会、单项体育协会、俱乐部、健身指导站点应当依照法律、法规和章程，在体育行政部门的指导下组织开展全民健身活动。
-/

/- 列明组织开展活动。列明的体育组织应遵守法律、法规和章程，并在体育行政部门指导下组织活动 -/
def fitnessActivityCompliant
    (lawful followsCharter underSportsGuidance : Bool) : Prop :=
  lawful = true ∧ followsCharter = true ∧ underSportsGuidance = true

theorem fitnessActivity_requiresGuidance (lawful followsCharter underSportsGuidance : Bool)
    (compliant : fitnessActivityCompliant lawful followsCharter underSportsGuidance) :
    underSportsGuidance = true :=
  compliant.2.2

example : fitnessActivityCompliant true true true := by unfold fitnessActivityCompliant; decide
example : ¬ fitnessActivityCompliant true true false := by unfold fitnessActivityCompliant; decide

/- 原文
第五十六条　违反本条例第四十七条规定，不具备条件从事国民体质测定的，由旗县级以上人民政府体育行政部门给予警告，责令限期改正。
-/

/- 行政机关和处理措施。不具备第四十七条所需条件而从事测定时，由旗县级以上人民政府体育行政部门给予警告并责令限期改正 -/
abbrev assessmentEnforcementApplies
    (engagesInAssessment qualified eligibleSportsAuthority : Bool) : Prop :=
  engagesInAssessment = true ∧ qualified = false ∧ eligibleSportsAuthority = true

def assessmentMeasures
    (engagesInAssessment qualified eligibleSportsAuthority : Bool) : List String :=
  if assessmentEnforcementApplies engagesInAssessment qualified eligibleSportsAuthority
  then ["警告", "责令限期改正"] else []

theorem unauthorizedAssessment_requiresBothMeasures
    (engagesInAssessment qualified eligibleSportsAuthority : Bool)
    (applies : assessmentEnforcementApplies engagesInAssessment qualified eligibleSportsAuthority) :
    assessmentMeasures engagesInAssessment qualified eligibleSportsAuthority =
      ["警告", "责令限期改正"] := by
  simp [assessmentMeasures, applies]

example : assessmentMeasures true false true = ["警告", "责令限期改正"] := by decide
example : assessmentMeasures true true true = [] := by decide

end LocalLaw.«内蒙古自治区».«本级».«内蒙古自治区全民健身条例»
