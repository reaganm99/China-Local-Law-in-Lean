import Std

/- 《乌海市促进可降解材料产业发展条例》
乌海市人民代表大会常务委员会 · 索引公布日 2023-08-09，施行日 2023-09-01
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a45d0bab258a7
-/

namespace LocalLaw.«内蒙古自治区».«乌海市».«乌海市促进可降解材料产业发展条例»

/- 原文
第十七条　市人民代表大会常务委员会每年听取审议一次市人民政府关于促进可降解材料产业发展情况的报告。
-/

/- 年度报告。同一年度内对市政府提交的产业发展报告听取审议一次 -/
def annualReviewCompliant (municipalGovernmentReport : Bool) (hearingsAndReviews : Nat) : Prop :=
  municipalGovernmentReport = true ∧ hearingsAndReviews = 1

theorem excessReviewsFail (report : Bool) (count : Nat) (excess : 2 ≤ count) :
    ¬ annualReviewCompliant report count := by
  intro compliant
  have exactCount := compliant.2
  omega

example : annualReviewCompliant true 1 := by
  unfold annualReviewCompliant
  decide
example : ¬ annualReviewCompliant true 2 := by
  unfold annualReviewCompliant
  decide

/- 原文
第十八条　违反本条例规定的行为，《中华人民共和国循环经济促进法》等有关法律、法规已经作出具体处罚规定的，从其规定。
-/

/- 具体处罚规定的衔接。违反本条例且有关法律法规已有具体处罚规定时适用该规定 -/
def applyExistingPenaltyRule (violatesOrdinance hasSpecificPenaltyRule : Bool) : Bool :=
  violatesOrdinance && hasSpecificPenaltyRule

theorem noViolationNoReferral (specificRule : Bool) :
    applyExistingPenaltyRule false specificRule = false := rfl

example : applyExistingPenaltyRule true true = true := by decide
example : applyExistingPenaltyRule true false = false := by decide

end LocalLaw.«内蒙古自治区».«乌海市».«乌海市促进可降解材料产业发展条例»


/- 《乌海市促进可降解材料产业发展条例》
乌海市人民代表大会常务委员会 · 索引公布日 2023-08-09，施行日 2023-09-01
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a45d0bab258a7
-/

namespace LocalLaw.«内蒙古自治区».«乌海市».«乌海市促进可降解材料产业发展条例».Extra10

/- 原文
第十条　市人民政府鼓励企业与科研院所合作创建煤基生物可降解材料自治区级重点实验室和国家级技术创新中心，每年安排财政研发资金予以支持，并建立与年度科研经费同步增长机制。
-/

/- 市政府对合作创建煤基生物可降解材料科研平台的扶持。鼓励企业与科研院所合作创建该领域自治区级重点实验室和国家级技术创新中心，市政府每年安排财政研发资金，并建立与年度科研经费同步增长机制。 -/
inductive ResearchPlatform where
  | regionalKeyLaboratory | nationalInnovationCenter | other
  deriving DecidableEq

inductive SupportMeasure where
  | encouragement | annualResearchFunding | synchronizedGrowthMechanism
  deriving DecidableEq

def supportMeasures (coalBasedBiodegradableMaterials enterpriseInstituteCollaboration : Bool)
    (platform : ResearchPlatform) : List SupportMeasure :=
  if coalBasedBiodegradableMaterials && enterpriseInstituteCollaboration &&
      decide (platform = .regionalKeyLaboratory ∨ platform = .nationalInnovationCenter) then
    [.encouragement, .annualResearchFunding, .synchronizedGrowthMechanism]
  else []

theorem eligibleCollaborationReceivesSupport :
    supportMeasures true true .nationalInnovationCenter =
      [.encouragement, .annualResearchFunding, .synchronizedGrowthMechanism] := rfl

example : supportMeasures true true .regionalKeyLaboratory ≠ [] := by decide
example : supportMeasures false true .regionalKeyLaboratory = [] := rfl
example : supportMeasures true false .regionalKeyLaboratory = [] := rfl

end LocalLaw.«内蒙古自治区».«乌海市».«乌海市促进可降解材料产业发展条例».Extra10
