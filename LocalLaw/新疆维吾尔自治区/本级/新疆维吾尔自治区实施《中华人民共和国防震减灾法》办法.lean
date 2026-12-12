import Std

/- 《新疆维吾尔自治区实施《中华人民共和国防震减灾法》办法》
新疆维吾尔自治区人民代表大会常务委员会 · 国家库快照版本 4028abcc61277793016128261bff689a
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128261bff689a
-/

namespace LocalLaw.«新疆维吾尔自治区».«本级».«新疆维吾尔自治区实施《中华人民共和国防震减灾法》办法»

/- 原文
第四条　县级以上人民政府应当加强对防震减灾工作的领导，建立健全工作机构，加强队伍建设和人才培养，实行政府目标管理责任制，将防震减灾工作纳入本级国民经济和社会发展规划，所需经费纳入本级财政预算，并随着财政收入的增长逐步增加。
-/

/- 县级以上人民政府的规划和财政预算。仅刻画纳入本级发展规划、纳入本级财政预算及财政收入增长时逐步增加经费的要求。 -/
def satisfiesPlanAndBudget
    (inDevelopmentPlan inBudget revenueGrows fundingGraduallyIncreases : Bool) : Prop :=
  inDevelopmentPlan = true ∧ inBudget = true ∧
    (revenueGrows = true → fundingGraduallyIncreases = true)

theorem budgetRequiredWithoutRevenueGrowth
    {inDevelopmentPlan inBudget fundingGraduallyIncreases : Bool}
    (h : satisfiesPlanAndBudget inDevelopmentPlan inBudget false fundingGraduallyIncreases) :
    inBudget = true := h.2.1

example : satisfiesPlanAndBudget true true false false := by
  unfold satisfiesPlanAndBudget
  decide

example : ¬ satisfiesPlanAndBudget true true true false := by
  unfold satisfiesPlanAndBudget
  decide

/- 原文
第十一条　防震减灾规划报送审批前，组织编制机关应当征求有关部门、单位、专家和公众的意见。
防震减灾规划报送审批文件中应当附具意见采纳情况及理由。
-/

/- 行政规划报批前征求意见及报批附件。在报批前须向有关部门、单位、专家和公众征求意见，并在报批文件中附具意见采纳情况及理由。 -/
def meetsConsultationAndFiling
    (departments units experts publicConsulted adoptionRecord reasons : Bool) : Prop :=
  departments = true ∧ units = true ∧ experts = true ∧ publicConsulted = true ∧
    adoptionRecord = true ∧ reasons = true

theorem missingReasonsPreventsCompliance
    (departments units experts publicConsulted adoptionRecord : Bool) :
    ¬ meetsConsultationAndFiling departments units experts publicConsulted adoptionRecord false := by
  intro h
  cases h.2.2.2.2.2

example : meetsConsultationAndFiling true true true true true true := by
  unfold meetsConsultationAndFiling
  decide

example : ¬ meetsConsultationAndFiling true true true false true true := by
  unfold meetsConsultationAndFiling
  decide

end LocalLaw.«新疆维吾尔自治区».«本级».«新疆维吾尔自治区实施《中华人民共和国防震减灾法》办法»
