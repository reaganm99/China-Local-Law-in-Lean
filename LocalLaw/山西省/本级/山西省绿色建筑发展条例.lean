import Std

/- 《山西省绿色建筑发展条例》
山西省人民代表大会常务委员会 · 索引公布日 2022-09-28，施行日 2022-12-01
https://flk.npc.gov.cn/detail?id=ff80818185e7f9390185f64656b14fb4
-/

namespace LocalLaw.«山西省».«本级».«山西省绿色建筑发展条例»

/- 原文
第十三条　设区的市、县(市)人民政府住房和城乡建设主管部门应当对一星级以上绿色建筑施工图专项设计文件进行专家论证。
-/

/- 施工图专家论证。设区的市、县或县级市住建主管部门对一星级及以上绿色建筑施工图专项设计文件组织专家论证 -/
inductive ReviewJurisdiction where
  | districtCity | county | countyCity | other
  deriving DecidableEq

def requiresExpertReview (jurisdiction : ReviewJurisdiction)
    (housingAuthority specialDrawing greenBuilding : Bool) (stars : Nat) : Bool :=
  jurisdiction != .other && housingAuthority && specialDrawing &&
    greenBuilding && decide (1 ≤ stars)

theorem one_star_requires_expert_review :
    requiresExpertReview .districtCity true true true 1 = true ∧
    requiresExpertReview .county true true true 1 = true ∧
    requiresExpertReview .countyCity true true true 1 = true := by decide

example : requiresExpertReview .county true true true 2 = true := by decide
example : requiresExpertReview .county true true true 0 = false := by decide
example : requiresExpertReview .county true false true 2 = false := by decide

/- 原文
第十四条　建设单位编制的项目可行性研究报告或者项目申请报告，应当包含建筑能耗、可再生能源利用以及建筑碳排放分析报告等内容，明确绿色建筑建设指标和实施方案。
-/

/- 建设项目报告内容。建设单位编制的项目可行性研究报告或项目申请报告须包含能耗、可再生能源利用和碳排放分析，并明确建设指标及实施方案 -/
inductive ProjectReportKind where
  | feasibility | application | other
  deriving DecidableEq

structure GreenReportContent where
  energyUse : Bool
  renewableUse : Bool
  carbonEmissions : Bool
  buildingTargets : Bool
  implementationPlan : Bool

def containsListedGreenContent (contents : GreenReportContent) : Bool :=
  contents.energyUse && contents.renewableUse && contents.carbonEmissions &&
    contents.buildingTargets && contents.implementationPlan

def meetsGreenReportRule (kind : ProjectReportKind) (preparedByDeveloper : Bool)
    (contents : GreenReportContent) : Bool :=
  !(preparedByDeveloper && kind != .other) || containsListedGreenContent contents

theorem both_reports_require_listed_content (contents : GreenReportContent) :
    meetsGreenReportRule .feasibility true contents = containsListedGreenContent contents ∧
    meetsGreenReportRule .application true contents = containsListedGreenContent contents := by
  exact ⟨rfl, rfl⟩

example : meetsGreenReportRule .application true ⟨true, true, true, true, true⟩ = true := by decide
example : meetsGreenReportRule .feasibility true ⟨true, true, false, true, true⟩ = false := by decide

end LocalLaw.«山西省».«本级».«山西省绿色建筑发展条例»
