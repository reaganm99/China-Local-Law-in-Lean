import Std

/- 《连云港市献血条例》
连云港市人民代表大会常务委员会 · 索引公布日 2024-12-09，施行日 2025-03-01
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941b8171356847
-/

namespace LocalLaw.«江苏省».«连云港市».«连云港市献血条例»

/- 原文
第八条　市、县（区）人民政府应当根据本行政区域医疗水平、临床用血需求、人口数量和结构等情况，制定和下达年度献血计划，动员和组织公民献血，并加强监督考核，对年度献血计划完成情况进行通报。
-/

/- 市、县（区）人民政府年度献血计划管理。市、县（区）人民政府既应制定和下达年度计划，又应动员组织献血、监督考核并通报计划完成情况。 -/
def annualPlanDutiesComplete (formulated issued mobilizedAndOrganized supervisedAndAssessed
    completionAnnounced : Bool) : Bool :=
  formulated && issued && mobilizedAndOrganized && supervisedAndAssessed && completionAnnounced

theorem omitting_notice_leaves_plan_duties_incomplete :
    annualPlanDutiesComplete true true true true false = false := rfl

example : annualPlanDutiesComplete true true true true true = true := rfl
example : annualPlanDutiesComplete true false true true true = false := rfl

/- 原文
第三十一条　在本省获得国家无偿献血奉献奖、无偿捐献造血干细胞奖和无偿献血志愿服务终身荣誉奖的个人，可以凭相关证件免费游览政府投资主办的公园、旅游风景区等场所，到政府举办的医疗机构就诊免交普通门诊诊察费，免费乘坐城市公共交通工具。
民政部门、红十字会和慈善总会应当根据相关规定，对在本市献血的献血者、造血干细胞的捐献者、无偿献血服务的志愿者因病致贫的，开展关爱和救助活动。
-/

/- 获奖个人持证免费游览。在本省获得本条列举奖项的个人，凭相关证件可以免费游览政府投资主办的公园、旅游风景区等场所。 -/
inductive RecognizedDonationAward where
  | nationalDonationContribution | stemCellDonation | lifetimeVolunteerService | other
  deriving DecidableEq

def eligibleForFreeAdmission (award : RecognizedDonationAward)
    (awardedInProvince hasCredential governmentInvestedAndRunVenue : Bool) : Bool :=
  decide (award ≠ .other) && awardedInProvince && hasCredential && governmentInvestedAndRunVenue

theorem out_of_province_award_does_not_qualify_for_free_admission
    (award : RecognizedDonationAward) :
    eligibleForFreeAdmission award false true true = false := by
  cases award <;> rfl

example : eligibleForFreeAdmission .nationalDonationContribution true true true = true := rfl
example : eligibleForFreeAdmission .stemCellDonation true false true = false := rfl
example : eligibleForFreeAdmission .lifetimeVolunteerService true true false = false := rfl
example : eligibleForFreeAdmission .other true true true = false := rfl

end LocalLaw.«江苏省».«连云港市».«连云港市献血条例»
