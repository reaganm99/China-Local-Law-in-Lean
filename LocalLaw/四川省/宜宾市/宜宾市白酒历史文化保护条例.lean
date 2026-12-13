import Std

/- 《宜宾市白酒历史文化保护条例》
宜宾市人民代表大会常务委员会 · 索引公布日 2026-07-30，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0475445c074b5
-/

namespace LocalLaw.«四川省».«宜宾市».«宜宾市白酒历史文化保护条例»

/- 原文
第十六条　有下列情形之一的，应当退出名录，但是符合本条例第十三条规定的除外：
（一）白酒老窖池空置超过180日的；
（二）贮酒场所不再具备贮酒条件的；
（三）进入名录的资源灭失、消亡或者丧失保护价值的。
-/

/- 白酒历史文化资源退出名录。判断三类退出情形，并保留第十三条例外。 -/
def mustExitRegistry (vacantDays : Nat) (storageUnfit resourceLost exceptionApplies : Bool) : Bool :=
  !exceptionApplies && (decide (180 < vacantDays) || storageUnfit || resourceLost)
theorem articleThirteenExceptionPreventsMandatoryExit (days : Nat) (s r : Bool) :
    mustExitRegistry days s r true = false := by simp [mustExitRegistry]
example : mustExitRegistry 181 false false false = true := by decide
example : mustExitRegistry 180 false false false = false := by decide

/- 原文
第十八条　符合名录退出条件或者申请退出的，由县级人民政府文化旅游主管部门和酒类产业主管部门报请市人民政府文化旅游主管部门和酒类产业主管部门组织专家委员会评审，经市人民政府批准后退出名录，并向社会公布。
-/

/- 名录退出程序。符合退出条件或提出申请后，纳入县级部门报请、市级部门组织专家评审、市政府批准及退出后公开的流程。 -/
def registryExitProcedureComplete (eligible applied referred reviewed approved announced : Bool) : Bool :=
  (eligible || applied) && referred && reviewed && approved && announced
theorem cityApprovalRequiredForExit (e a r v n : Bool) :
    registryExitProcedureComplete e a r v false n = false := by
  simp [registryExitProcedureComplete]
example : registryExitProcedureComplete false true true true true true = true := by decide
example : registryExitProcedureComplete true false true true false true = false := by decide

/- 原文
第二十八条　对已进入《中国世界文化遗产预备名单》的项目，市人民政府组织编制总体保护规划，划定文化遗产保护范围，明确建设控制要求，依法办理审批手续后实施。
-/

/- 世界文化遗产预备名单项目总体保护规划。列入预备名单的项目由市政府组织编制总体保护规划，划定保护范围，明确建设控制要求，经依法审批后实施。 -/
def protectionPlanReady (listed cityOrganized scopeDefined constructionControls approved : Bool) : Bool :=
  listed && cityOrganized && scopeDefined && constructionControls && approved
theorem approvalRequiredBeforePlanImplementation (l c s b : Bool) :
    protectionPlanReady l c s b false = false := by simp [protectionPlanReady]
example : protectionPlanReady true true true true true = true := by decide
example : protectionPlanReady true true true true false = false := by decide

/- 原文
第三十四条　在保护白酒传统酿造技艺的前提下，推广运用现代清洁生产技术，使用清洁能源。
-/

/- 传统酿造保护与清洁生产。推广现代清洁生产技术并使用清洁能源，以保护传统酿造技艺为前提。 -/
def cleanProductionMeetsRule (traditionalProtected cleanTechnology cleanEnergy : Bool) : Bool :=
  traditionalProtected && cleanTechnology && cleanEnergy
theorem traditionalTechniqueProtectionRequired (t e : Bool) :
    cleanProductionMeetsRule false t e = false := by simp [cleanProductionMeetsRule]
example : cleanProductionMeetsRule true true true = true := by decide
example : cleanProductionMeetsRule false true true = false := by decide

end LocalLaw.«四川省».«宜宾市».«宜宾市白酒历史文化保护条例»
