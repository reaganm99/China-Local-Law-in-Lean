import Std

/- 《江苏省软件产业促进条例》
江苏省人民代表大会常务委员会 · 索引公布日 2025-01-14，施行日 2025-05-01
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01953b1bcbdc3413
-/

namespace LocalLaw.«江苏省».«本级».«江苏省软件产业促进条例»

/- 原文
第四十三条　企业用于软件研发人员的薪酬，购买或者租用自主安全可控的软件以及云服务、数据服务、算力服务的费用，可以纳入技术改造和技术创新投入成本，按照规定享受相关优惠政策。
利用财政性资金设立的软件产业领域科研和产业项目，承担项目人员的人力资源成本费用可以按照规定从项目经费中支出。劳务费预算不单设比例限制，由项目承担单位和科研人员据实编制。
-/

/- 第二款项目人员人力资源成本支出。利用财政性资金设立的软件产业领域科研和产业项目，可依规定从项目经费中支出承担项目人员的人力资源成本。 -/
def mayPayFromSoftwareProjectFunds
    (publiclyFunded coveredSoftwareProject projectPersonnelCost compliesWithRules : Bool) : Bool :=
  publiclyFunded && coveredSoftwareProject && projectPersonnelCost && compliesWithRules

theorem requiresProjectPersonnelCosts :
    mayPayFromSoftwareProjectFunds true true false true = false := by rfl

example : mayPayFromSoftwareProjectFunds true true true true = true := by decide
example : mayPayFromSoftwareProjectFunds false true true true = false := by decide

/- 原文
第四十四条　县级以上地方人民政府以及工业和信息化、发展改革、科技、财政、税务等部门应当做好软件产业相关优惠政策的宣传和辅导，采取有效措施确保财政、税收等优惠政策及时兑现。符合条件的软件产业重大项目可以按照规定纳入政府投资计划。
鼓励运用数字化手段精准计算软件企业需求与优惠政策的匹配度，将匹配的优惠政策直接推送相关企业。对符合条件的企业实行优惠政策免予申请、直接兑现；确需企业提出申请的优惠政策，应当简化申请手续，快速办理。
-/

/- 第一款纳入政府投资计划。符合条件的软件产业重大项目可以按照规定纳入政府投资计划。 -/
def mayIncludeInGovernmentInvestmentPlan
    (softwareIndustry majorProject eligible followsInclusionRules : Bool) : Bool :=
  softwareIndustry && majorProject && eligible && followsInclusionRules

theorem majorProjectRequiresCompliance (followsInclusionRules : Bool) :
    mayIncludeInGovernmentInvestmentPlan true true true followsInclusionRules =
      followsInclusionRules := by
  rfl

example : mayIncludeInGovernmentInvestmentPlan true true true true = true := by decide
example : mayIncludeInGovernmentInvestmentPlan true true false true = false := by decide
example : mayIncludeInGovernmentInvestmentPlan true false true true = false := by decide

end LocalLaw.«江苏省».«本级».«江苏省软件产业促进条例»
