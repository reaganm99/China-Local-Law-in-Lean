import Std

/- 《博尔塔拉蒙古自治州农田防护林保护条例》
博尔塔拉蒙古自治州人民代表大会常务委员会 · 索引公布日 2022-12-08，施行日 2023-01-01
https://flk.npc.gov.cn/detail?id=ff80818186024e96018611591b824f47
-/

namespace LocalLaw.«新疆维吾尔自治区».«博尔塔拉蒙古自治州».«博尔塔拉蒙古自治州农田防护林保护条例»

/- 原文
第八条　自治州人民政府林业和草原主管部门应当会同有关部门编制农田防护林建设和保护规划并纳入国土空间规划，报本级人民政府批准后实施。
县（市）人民政府林业和草原主管部门应当根据自治州农田防护林建设和保护规划编制本级农田防护林建设和保护规划，报本级人民政府批准后实施，并报自治州人民政府林业和草原主管部门备案。
农田防护林建设和保护规划应当向社会公布，接受社会监督。
-/

/- 县（市）级农田防护林规划。县（市）级规划按照自治州规划编制，报本级人民政府批准后实施，报自治州林业和草原主管部门备案，并向社会公布接受监督。模型单列规划编制和管理要求的核对项。 -/
def countyShelterbeltPlanRequirements
    (basedOnPrefecturePlan approvedByCounty filedWithPrefecture published : Bool) : Bool :=
  basedOnPrefecturePlan && approvedByCounty && filedWithPrefecture && published

theorem countyPlanNeedsFiling :
    countyShelterbeltPlanRequirements true true false true = false := rfl

example : countyShelterbeltPlanRequirements true true true true = true := rfl
example : countyShelterbeltPlanRequirements true false true true = false := rfl

/- 原文
第十九条　不得擅自占用或者征收、征用农田防护林地或者改变农田防护林地用途。确需占用或者征收、征用农田防护林地或者改变农田防护林地用途的，应当依法办理相关手续，支付相关费用。
-/

/- 农田防护林地的占用、征收、征用和变更用途。确需占用、征收、征用或改变用途时，须依法办理相关手续并支付相关费用。 -/
def shelterbeltLandActionRequirements
    (necessary lawfulFormalities feesPaid : Bool) : Bool :=
  necessary && lawfulFormalities && feesPaid

theorem paymentAloneIsInsufficient (necessary : Bool) :
    shelterbeltLandActionRequirements necessary false true = false := by
  cases necessary <;> rfl

example : shelterbeltLandActionRequirements true true true = true := rfl
example : shelterbeltLandActionRequirements true true false = false := rfl

end LocalLaw.«新疆维吾尔自治区».«博尔塔拉蒙古自治州».«博尔塔拉蒙古自治州农田防护林保护条例»


/- 《博尔塔拉蒙古自治州农田防护林保护条例》
博尔塔拉蒙古自治州人民代表大会常务委员会 · 索引公布日 2022-12-08，施行日 2023-01-01
https://flk.npc.gov.cn/detail?id=ff80818186024e96018611591b824f47
-/

namespace LocalLaw.«新疆维吾尔自治区».«博尔塔拉蒙古自治州».«博尔塔拉蒙古自治州农田防护林保护条例».Extra9

/- 原文
第九条　农田防护林建设和保护规划应当包括农田防护林发展目标、用地、建设、保护、管理、水资源保障、防火和有害生物防治等内容，并与林草发展、防沙治沙等专项规划相衔接。
经批准的农田防护林建设和保护规划不得擅自变更，确需变更的，应当按照原批准程序执行。
-/

/- 批准规划的变更限制。批准规划不得擅变，确需变更仍按原批准程序执行 -/
def shelterbeltPlanAmendmentProcedure (approvedShelterbeltPlan necessaryAmendment originalApprovalProcedure : Bool) : Bool :=
  approvedShelterbeltPlan && necessaryAmendment && originalApprovalProcedure

theorem shelterbeltPlanAmendmentProcedureBoundary :
    shelterbeltPlanAmendmentProcedure true true true = true ∧ shelterbeltPlanAmendmentProcedure true true false = false := by decide

example : shelterbeltPlanAmendmentProcedure true true true = true := by decide
example : shelterbeltPlanAmendmentProcedure true true false = false := by decide

end LocalLaw.«新疆维吾尔自治区».«博尔塔拉蒙古自治州».«博尔塔拉蒙古自治州农田防护林保护条例».Extra9
