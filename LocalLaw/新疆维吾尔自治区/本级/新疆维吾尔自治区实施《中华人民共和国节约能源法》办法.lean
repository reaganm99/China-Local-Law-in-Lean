import Std

/- 《新疆维吾尔自治区实施《中华人民共和国节约能源法》办法》
新疆维吾尔自治区人民代表大会常务委员会 · 施行日 2014-03-01
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f31b05624162d
-/

namespace LocalLaw.«新疆维吾尔自治区».«本级».«新疆维吾尔自治区实施《中华人民共和国节约能源法》办法»

/- 原文
第十三条　县级以上人民政府节能主管部门和有关部门应当在各自职责范围内，加强对节能法律、法规和节能标准执行情况的监督检查，依法查处违法用能行为。
开展节能监督检查，不得收取费用，不得就同一检查事项重复进行检查。
-/

/- 第二款。核查节能监督检查中收取费用及就同一事项重复检查的两项禁令。 -/
def inspectionMeetsRestrictions (feeCharged sameMatterRepeated : Bool) : Prop :=
  feeCharged = false ∧ sameMatterRepeated = false

theorem compliantInspectionIsNotRepeated {fee repeated : Bool}
    (h : inspectionMeetsRestrictions fee repeated) : repeated = false :=
  h.2

example : inspectionMeetsRestrictions false false := by
  unfold inspectionMeetsRestrictions
  decide
example : ¬ inspectionMeetsRestrictions true false := by
  unfold inspectionMeetsRestrictions
  decide
example : ¬ inspectionMeetsRestrictions false true := by
  unfold inspectionMeetsRestrictions
  decide

/- 原文
第二十二条　重点用能单位应当制定年度节能计划，落实节能目标和任务，开展能源消耗在线监测工作，提高能源利用效率，并在每年第一季度向所在地的县级人民政府节能主管部门和有关部门报送上年度能源利用状况报告。
能源利用状况报告应当包括能源消费总体情况、能源消费结构、能源利用效率、单位产品综合能耗、节能目标完成情况和节能效益分析、节能改进措施等内容。
-/

/- 第一、二款中报告要求。核查重点用能单位上一年度报告的报送季度、接收部门及条文明列的报告内容。 -/
def annualEnergyReportCompliant (quarter : Nat)
    (localCountyDepartment otherRelevantDepartments overallConsumption consumptionStructure efficiency
      energyPerUnit goalsAndBenefits improvementMeasures : Bool) : Prop :=
  quarter = 1 ∧ localCountyDepartment = true ∧ otherRelevantDepartments = true ∧
    overallConsumption = true ∧ consumptionStructure = true ∧ efficiency = true ∧
    energyPerUnit = true ∧ goalsAndBenefits = true ∧ improvementMeasures = true

theorem reportComplianceImpliesFirstQuarterAndGoalAnalysis {quarter : Nat}
    {county other overall composition efficiency perUnit goals measures : Bool}
    (h : annualEnergyReportCompliant quarter county other overall composition efficiency perUnit goals measures) :
    quarter = 1 ∧ goals = true := by
  rcases h with ⟨firstQuarter, _, _, _, _, _, _, goalAnalysis, _⟩
  exact ⟨firstQuarter, goalAnalysis⟩

example : annualEnergyReportCompliant 1 true true true true true true true true := by
  unfold annualEnergyReportCompliant
  decide
example : ¬ annualEnergyReportCompliant 2 true true true true true true true true := by
  unfold annualEnergyReportCompliant
  decide
example : ¬ annualEnergyReportCompliant 1 true true true true true true false true := by
  unfold annualEnergyReportCompliant
  decide

end LocalLaw.«新疆维吾尔自治区».«本级».«新疆维吾尔自治区实施《中华人民共和国节约能源法》办法»
