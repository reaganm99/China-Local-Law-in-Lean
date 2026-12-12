import Std

/- 《新疆维吾尔自治区天山自然遗产地保护条例》
新疆维吾尔自治区人民代表大会常务委员会 · 索引公布日 2020-09-19，施行日 2020-09-19
https://flk.npc.gov.cn/detail?id=ff80808174bf92f1017511e6c5862bb0
-/

namespace LocalLaw.«新疆维吾尔自治区».«本级».«新疆维吾尔自治区天山自然遗产地保护条例»

/- 原文
第十三条　组织编制天山自然遗产地保护规划的机关应当通过招标、方案征选等公平竞争方式，选择具有相应资质等级的单位承担规划编制工作。
编制天山自然遗产地保护规划，应当执行国家和自治区有关规划设计标准、规范，广泛征求专家和公众的意见，并在报送审批的材料中附具意见采纳情况及理由。
-/

/- 天山自然遗产地保护规划选任编制单位。选任方式须公平竞争，且选任单位须具备相应资质等级。 -/
def plannerSelectionMeetsRequirements (fairCompetition qualified : Bool) : Bool :=
  fairCompetition && qualified

theorem unqualifiedPlannerFailsSelection (fairCompetition : Bool) :
    plannerSelectionMeetsRequirements fairCompetition false = false := by
  cases fairCompetition <;> rfl

example : plannerSelectionMeetsRequirements true true = true := rfl
example : plannerSelectionMeetsRequirements false true = false := rfl

/- 原文
第十六条　天山自然遗产地保护规划的编制机关，应当组织有关部门和专家定期对规划实施情况进行评估，并向本级人民代表大会常务委员会和规划审批机关提交评估报告。
-/

/- 天山自然遗产地保护规划实施情况评估。编制机关须组织有关部门和专家定期评估，向本级人大常委会和规划审批机关分别提交报告。 -/
def assessmentRequirementsMet (periodic departments experts localStandingCommittee
    approvalAuthority : Bool) : Bool :=
  periodic && departments && experts && localStandingCommittee && approvalAuthority

theorem approvalAuthorityReportAloneInsufficient :
    assessmentRequirementsMet true true true false true = false := rfl

example : assessmentRequirementsMet true true true true true = true := rfl
example : assessmentRequirementsMet true true false true true = false := rfl

end LocalLaw.«新疆维吾尔自治区».«本级».«新疆维吾尔自治区天山自然遗产地保护条例»
