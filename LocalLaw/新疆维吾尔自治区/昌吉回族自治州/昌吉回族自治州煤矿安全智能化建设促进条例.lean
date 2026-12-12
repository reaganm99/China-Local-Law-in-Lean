import Std

/- 《昌吉回族自治州煤矿安全智能化建设促进条例》
昌吉回族自治州人民代表大会常务委员会 · 索引公布日 2024-06-28，施行日 2024-07-01
https://flk.npc.gov.cn/detail?id=ff80818191504445019155ae984d0ab6
-/

namespace LocalLaw.«新疆维吾尔自治区».«昌吉回族自治州».«昌吉回族自治州煤矿安全智能化建设促进条例»

/- 原文
第四条　州、县（市）人民政府，准东经济技术开发区管委会应当建立协调联动机制，推进解决煤矿安全智能化建设重大问题，督促相关部门履行监督管理职责，鼓励开展煤矿安全智能化建设产学研交流活动，促进自主可控的装备、软件、系统集成示范应用。
-/

/- 州县政府及开发区管委会的部门协调。有关人民政府和准东经济技术开发区管委会应建立协调联动机制，推动解决重大建设问题，并督促相关部门履行监管职责。 -/
def CoordinationDutiesSatisfied (mechanism issueResolutionPrompt departmentOversight : Prop) : Prop :=
  mechanism ∧ issueResolutionPrompt ∧ departmentOversight

theorem coordinationIncludesDepartmentOversight
    (mechanism issueResolutionPrompt departmentOversight : Prop)
    (compliance : CoordinationDutiesSatisfied mechanism issueResolutionPrompt departmentOversight) :
    departmentOversight :=
  compliance.2.2

example : CoordinationDutiesSatisfied True True True := ⟨trivial, trivial, trivial⟩
example : ¬ CoordinationDutiesSatisfied True True False := fun h => h.2.2

/- 原文
第六条　煤矿企业应当加强对安全智能化建设工作的管理，建立健全配套制度，确定安全智能化建设目标和任务，保障智能化项目建设及运行维护资金，落实安全智能化建设主体责任。
-/

/- 企业的智能化项目经费保障。煤矿企业须保障项目建设资金和运行维护资金。 -/
def ProjectFundingSatisfied (constructionFunds operationAndMaintenanceFunds : Prop) : Prop :=
  constructionFunds ∧ operationAndMaintenanceFunds

theorem fundingIncludesOperationAndMaintenance
    (constructionFunds operationAndMaintenanceFunds : Prop)
    (compliance : ProjectFundingSatisfied constructionFunds operationAndMaintenanceFunds) :
    operationAndMaintenanceFunds :=
  compliance.2

example : ProjectFundingSatisfied True True := ⟨trivial, trivial⟩
example : ¬ ProjectFundingSatisfied True False := fun h => h.2

end LocalLaw.«新疆维吾尔自治区».«昌吉回族自治州».«昌吉回族自治州煤矿安全智能化建设促进条例»
