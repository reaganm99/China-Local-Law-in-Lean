import Std

/- 《泰州市献血条例》
泰州市人民代表大会常务委员会 · 索引公布日 2021-12-10，施行日 2022-03-01
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0ac244372932
-/

namespace LocalLaw.«江苏省».«泰州市».«泰州市献血条例»

/- 原文
第六条　市、县级市（区）人民政府应当根据本行政区域医疗水平、临床用血需求、人口数量和结构等情况，制定和下达年度献血计划，动员和组织公民献血，并加强监督考核，对年度献血计划完成情况进行通报。
国家机关、企业事业单位、社会团体、高等学校、村民委员会、居民委员会应当按照年度献血计划，动员和组织本单位、本居住区的适龄公民参加献血，保证年度献血计划的完成。
-/

/- 年度献血计划行政职责。市、县级市（区）人民政府应制定并下达年度计划，动员组织公民献血，加强监督考核并通报计划完成情况。 -/
def annualPlanDutiesFulfilled
    (formulated issued mobilizedAndOrganized oversightAndAssessment completionReported : Bool) : Bool :=
  formulated && issued && mobilizedAndOrganized && oversightAndAssessment && completionReported

theorem missingCompletionReportLeavesDutiesUnfulfilled
    (formulated issued mobilizedAndOrganized oversightAndAssessment : Bool) :
    annualPlanDutiesFulfilled formulated issued mobilizedAndOrganized oversightAndAssessment false = false := by
  simp [annualPlanDutiesFulfilled]

example : annualPlanDutiesFulfilled true true true true true = true := by decide
example : annualPlanDutiesFulfilled true false true true true = false := by decide

/- 原文
第二十九条　公民在采血点献血可以享受免费停车服务。
鼓励商场、影院、餐饮等社会单位为无偿献血者、造血干细胞捐献者提供优惠或者优待服务。
-/

/- 献血免费停车及社会优待。公民在采血点献血可以享受免费停车。鼓励社会单位为无偿献血者或造血干细胞捐献者提供优惠、优待。 -/
def qualifiesForFreeParking (citizen donatedAtSite : Bool) : Bool :=
  citizen && donatedAtSite

def encouragedToOfferPreferentialService
    (socialEntity voluntaryBloodDonor stemCellDonor : Bool) : Bool :=
  socialEntity && (voluntaryBloodDonor || stemCellDonor)

theorem citizenDonatingAtSiteQualifiesForFreeParking :
    qualifiesForFreeParking true true = true := by decide

example : qualifiesForFreeParking true false = false := by decide
example : encouragedToOfferPreferentialService true false true = true := by decide
example : encouragedToOfferPreferentialService true false false = false := by decide

end LocalLaw.«江苏省».«泰州市».«泰州市献血条例»
