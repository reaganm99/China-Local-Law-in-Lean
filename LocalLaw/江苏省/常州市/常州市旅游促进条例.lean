import Std

/- 《常州市旅游促进条例》
常州市人民代表大会常务委员会 · 索引公布日 2021-12-10，施行日 2022-03-01
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0a695a90267e
-/

namespace LocalLaw.«江苏省».«常州市».«常州市旅游促进条例»

/- 原文
第七条　市、辖市（区）人民政府应当根据国民经济和社会发展规划，按照全域旅游发展要求，组织编制旅游发展规划。
跨辖市（区）行政区域且适宜进行整体利用的旅游资源，由市人民政府组织编制或者由相关辖市（区）人民政府协商编制统一的旅游发展规划。
旅游主管部门会同有关部门，根据本区域旅游资源情况，组织编制乡村旅游、工业旅游、红色旅游、研学旅行等旅游专项规划，报本级人民政府批准。
-/

/- 第二款跨行政区域旅游资源统一规划。跨辖市（区）且适宜整体利用的资源须统一规划，可由市政府组织编制或由相关辖市（区）政府协商编制。 -/
def unifiedPlanApplies (crossDistrict suitableForIntegratedUse : Bool) : Bool :=
  crossDistrict && suitableForIntegratedUse

def hasUnifiedPlanningRoute (cityOrganizes districtsPlanByConsultation : Bool) : Bool :=
  cityOrganizes || districtsPlanByConsultation

def unifiedPlanRequirementMet
    (crossDistrict suitableForIntegratedUse cityOrganizes districtsPlanByConsultation : Bool) : Bool :=
  !unifiedPlanApplies crossDistrict suitableForIntegratedUse ||
    hasUnifiedPlanningRoute cityOrganizes districtsPlanByConsultation

theorem consultedPlanSuffices :
    unifiedPlanRequirementMet true true false true = true := by decide

example : unifiedPlanRequirementMet true true true false = true := by decide
example : unifiedPlanRequirementMet true true false false = false := by decide
example : unifiedPlanRequirementMet true false false false = true := by decide

/- 原文
第九条　市、辖市（区）人民政府负责组织实施本行政区域的旅游发展规划，定期对执行情况进行评估。评估结果应当向社会公布。
对已有的不符合旅游发展规划、与旅游环境不相协调的建筑和设施，旅游主管部门可以提请本级人民政府依法处置。
-/

/- 第二款提请处置已有建筑和设施。对已有且不符合旅游发展规划、与旅游环境不相协调的建筑和设施，旅游主管部门可提请本级政府依法处置。 -/
def mayRequestTourismDisposition
    (existing conformsToTourismPlan compatibleWithTourismEnvironment : Bool) : Bool :=
  existing && !conformsToTourismPlan && !compatibleWithTourismEnvironment

theorem planComplianceBlocksReferral (existing compatibleWithTourismEnvironment : Bool) :
    mayRequestTourismDisposition existing true compatibleWithTourismEnvironment = false := by
  simp [mayRequestTourismDisposition]

example : mayRequestTourismDisposition true false false = true := by decide
example : mayRequestTourismDisposition true false true = false := by decide
example : mayRequestTourismDisposition true true false = false := by decide

end LocalLaw.«江苏省».«常州市».«常州市旅游促进条例»
