import Std

/- 《辽源市杨木水库饮用水水源保护条例》
辽源市人民代表大会常务委员会 · 索引公布日 2026-10-14，施行日 2026-10-14
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a175fdac5b5518
-/

namespace LocalLaw.«吉林省».«辽源市».«辽源市杨木水库饮用水水源保护条例»

/- 原文
第四条　辽源市、东辽县、龙山区（以下分别简称市、县、区）人民政府，负责本行政区域水源的水环境质量，对下级人民政府以及本级人民政府有关部门及其负责人，在水源保护方面的工作情况，进行考核评价和绩效评估。
-/

/- 水源保护考核评价和绩效评估。市、县、区人民政府考核下级人民政府及本级政府有关部门和其负责人在水源保护方面的工作。 -/
def waterProtectionReview (lowerGovernment relevantDepartment departmentHead
    evaluated assessed : Bool) : Prop :=
  (lowerGovernment = true ∨ relevantDepartment = true ∨ departmentHead = true) ∧
    evaluated = true ∧ assessed = true
theorem waterProtectionReviewIff (evaluated assessed : Bool) :
    waterProtectionReview false true false evaluated assessed ↔
      evaluated = true ∧ assessed = true := by
  simp [waterProtectionReview]
example : waterProtectionReview true false false true true := by
  unfold waterProtectionReview
  decide
example : ¬ waterProtectionReview false false true true false := by
  unfold waterProtectionReview
  decide

/- 原文
第二十二条　一级保护区内25度以上的坡耕地应当按照省有关规定退耕还林，由村民委员会上报县级人民政府林业主管部门，申报列入省级退耕还林补贴计划，享受退耕还林补贴待遇。
-/

/- 一级保护区坡耕地退耕还林补贴申报。一级保护区内二十五度以上的坡耕地按省有关规定退耕还林，由村民委员会向县级林业主管部门上报申报。 -/
def slopeSubsidySubmission (primaryZone cropland : Bool) (degrees : Nat)
    (byVillageCommittee toCountyForestry : Bool) : Prop :=
  primaryZone = true ∧ cropland = true ∧ 25 ≤ degrees ∧
    byVillageCommittee = true ∧ toCountyForestry = true
theorem slopeSubsidySubmissionIff (degrees : Nat) :
    slopeSubsidySubmission true true degrees true true ↔ 25 ≤ degrees := by
  simp [slopeSubsidySubmission]
example : slopeSubsidySubmission true true 25 true true := by
  unfold slopeSubsidySubmission
  decide
example : ¬ slopeSubsidySubmission true true 24 true true := by
  unfold slopeSubsidySubmission
  decide

end LocalLaw.«吉林省».«辽源市».«辽源市杨木水库饮用水水源保护条例»
