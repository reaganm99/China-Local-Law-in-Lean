import Std

/- 《西安市集中供热条例》
西安市人民代表大会常务委员会 · 索引公布日 2021-01-18，施行日 2021-01-18
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017868778e2319b8
-/

namespace LocalLaw.«陕西省».«西安市».«西安市集中供热条例»

/- 原文
第十六条　城市基础设施配套费中的集中供热管网建设资金，专项用于集中供热管网的建设。
-/

/- 集中供热管网专项资金用途。城市基础设施配套费中管网建设资金专用于集中供热管网建设 -/
def heatingNetworkEarmarkedFunds (earmarkedHeatingFunds fromUrbanSupportingFee spentOnCentralHeatingNetworkConstruction : Bool) : Bool :=
  earmarkedHeatingFunds && fromUrbanSupportingFee && spentOnCentralHeatingNetworkConstruction

theorem heatingNetworkEarmarkedFundsBoundary :
    heatingNetworkEarmarkedFunds true true true = true ∧ heatingNetworkEarmarkedFunds true true false = false := by decide

example : heatingNetworkEarmarkedFunds true true true = true := by decide
example : heatingNetworkEarmarkedFunds true true false = false := by decide

/- 原文
第五十五条　供热企业和供热设施管理单位根据安全生产需要，对其负责的供热设施组织安全评价。
-/

/- 供热主体组织安全评价。供热企业或设施管理单位按安全生产需要组织自己负责设施的安全评价 -/
def heatingSafetyAssessmentDuty (heatingEnterprise facilityManager withinManagedHeatingFacilities safetyProductionNeed : Bool) : Bool :=
  (heatingEnterprise || facilityManager) && withinManagedHeatingFacilities && safetyProductionNeed

theorem heatingSafetyAssessmentDutyBoundary :
    heatingSafetyAssessmentDuty true true true true = true ∧ heatingSafetyAssessmentDuty true true true false = false := by decide

example : heatingSafetyAssessmentDuty true true true true = true := by decide
example : heatingSafetyAssessmentDuty true true true false = false := by decide

end LocalLaw.«陕西省».«西安市».«西安市集中供热条例»
