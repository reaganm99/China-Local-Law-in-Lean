import Std

/- 《内蒙古自治区社会信用条例》
内蒙古自治区人民代表大会常务委员会 · 索引公布日 2024-07-25，施行日 2024-09-01
https://flk.npc.gov.cn/detail?id=ff80818190734f1d019135ff4e892da4
-/

namespace LocalLaw.«内蒙古自治区».«本级».«内蒙古自治区社会信用条例»

/- 原文
第二十三条　自治区社会信用信息平台统一归集和管理全区社会信用信息。自治区各有关部门建立的行业信用信息系统应当与自治区社会信用信息平台互联互通。
-/

/- 行业信用信息系统互联互通。自治区有关部门建立的行业信用信息系统应当与自治区社会信用信息平台互联互通。 -/
def industryInterconnectionRequired
    (builtByRelevantAutonomousRegionalDepartment isIndustryCreditSystem : Bool) : Bool :=
  builtByRelevantAutonomousRegionalDepartment && isIndustryCreditSystem

theorem departmentIndustrySystemMustInterconnect (industrySystem : Bool) :
    industryInterconnectionRequired true industrySystem = industrySystem := by
  simp [industryInterconnectionRequired]

example : industryInterconnectionRequired true true = true := by decide
example : industryInterconnectionRequired true false = false := by decide
example : industryInterconnectionRequired false true = false := by decide

/- 原文
第二十七条　信用主体可以以声明、自主申报、社会承诺等形式，向社会信用信息平台、信用服务机构、行业协会商会等提供自身社会信用信息，并对提供信息的合法性、真实性、准确性、完整性负责。
-/

/- 信用主体自愿提供自身信用信息的质量责任。信用主体对所提供自身信用信息的合法性、真实性、准确性和完整性负责。 -/
def disclosureRequirementsMet (lawful authentic accurate complete : Bool) : Bool :=
  lawful && authentic && accurate && complete

theorem incompleteDisclosureFails (lawful authentic accurate : Bool) :
    disclosureRequirementsMet lawful authentic accurate false = false := by
  simp [disclosureRequirementsMet]

example : disclosureRequirementsMet true true true true = true := by decide
example : disclosureRequirementsMet true true true false = false := by decide
example : disclosureRequirementsMet true true false true = false := by decide

end LocalLaw.«内蒙古自治区».«本级».«内蒙古自治区社会信用条例»
