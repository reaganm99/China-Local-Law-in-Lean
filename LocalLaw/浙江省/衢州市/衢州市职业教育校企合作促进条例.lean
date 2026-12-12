import Std

/- 《衢州市职业教育校企合作促进条例》
衢州市人民代表大会常务委员会 · 索引公布日 2023-01-06，施行日 2023-05-01
https://flk.npc.gov.cn/detail?id=ff80818185e7f7ab018601d1f16c2049
-/

namespace LocalLaw.«浙江省».«衢州市».«衢州市职业教育校企合作促进条例»

/- 原文
第十九条　职业学校应当将参与企业实践作为教师工作量和教学业绩考核的内容，在校企合作中取得的实践成果，可以视同教科研成果。
-/

/- 职业学校教师考核与成果认定。教师参加企业实践时，职业学校应将该实践同时纳入工作量和教学业绩考核。校企合作实践成果可视同教科研成果，学校可以自行选择是否作此认定 -/
def practiceAssessmentComplies (participatedInEnterprisePractice workloadIncluded
    teachingPerformanceIncluded : Bool) : Bool :=
  !participatedInEnterprisePractice || (workloadIncluded && teachingPerformanceIncluded)

def researchOutputTreatmentComplies (obtainedThroughSchoolEnterpriseCooperation
    claimsResearchOutputTreatment : Bool) : Bool :=
  !claimsResearchOutputTreatment || obtainedThroughSchoolEnterpriseCooperation

theorem enterprisePracticeCountsInBothAssessments
    (workloadIncluded teachingPerformanceIncluded : Bool) :
    practiceAssessmentComplies true workloadIncluded teachingPerformanceIncluded = true ↔
    workloadIncluded = true ∧ teachingPerformanceIncluded = true := by
  cases workloadIncluded <;> cases teachingPerformanceIncluded <;> decide

theorem researchOutputTreatmentIsOptionalForCooperationResults
    (claimsResearchOutputTreatment : Bool) :
    researchOutputTreatmentComplies true claimsResearchOutputTreatment = true := by
  cases claimsResearchOutputTreatment <;> rfl

example : practiceAssessmentComplies true true true = true := rfl
example : practiceAssessmentComplies true false true = false := rfl
example : practiceAssessmentComplies true true false = false := rfl
example : practiceAssessmentComplies false false false = true := rfl
example : researchOutputTreatmentComplies true true = true := rfl
example : researchOutputTreatmentComplies true false = true := rfl
example : researchOutputTreatmentComplies false true = false := rfl
example : researchOutputTreatmentComplies false false = true := rfl

/- 原文
第二十条　职业学校开展校企合作取得的收入，可以用于促进职业学校改善办学条件和激励教师等参与校企合作。
职业学校与企业合作建立的生产性实习实训基地取得的收益，可以依法用于补充办学经费和支付相关人员报酬等。
-/

/- 校企合作收入与实训基地收益的列举用途。合作收入可用于改善办学条件和激励参与，实训基地收益可依法用于补充办学经费和支付有关人员报酬 -/
inductive CooperationRevenueUse where
  | improveSchoolConditions | encourageParticipation | supplementSchoolFunds | payRelevantStaff

def listedCooperationIncomeUse : CooperationRevenueUse → Bool
  | .improveSchoolConditions | .encourageParticipation => true
  | _ => false

def listedBaseRevenueUse (lawful : Bool) : CooperationRevenueUse → Bool
  | .supplementSchoolFunds | .payRelevantStaff => lawful
  | _ => false

theorem baseRevenuePayRequiresLawfulness (lawful : Bool) :
    listedBaseRevenueUse lawful .payRelevantStaff = true ↔ lawful = true := Iff.rfl

example : listedCooperationIncomeUse .encourageParticipation = true := rfl
example : listedBaseRevenueUse true .supplementSchoolFunds = true := rfl
example : listedBaseRevenueUse false .payRelevantStaff = false := rfl

end LocalLaw.«浙江省».«衢州市».«衢州市职业教育校企合作促进条例»
