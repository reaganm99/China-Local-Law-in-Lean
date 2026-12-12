import Std

/- 《江苏省水土保持条例》
江苏省人民代表大会常务委员会 · 索引公布日 2021-09-29，施行日 2021-09-29
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017ccac97cda546a
-/

namespace LocalLaw.«江苏省».«本级».«江苏省水土保持条例»

/- 原文
第十七条　在水土流失重点预防区、重点治理区和水土保持规划确定的容易发生水土流失的其他区域开办基础设施建设、矿产资源开发、城镇建设、房地产开发、旅游开发等生产建设项目，生产建设单位应当编制水土保持方案，在项目开工前报水行政主管部门审批。但是，按照国家有关规定不再办理水土保持方案审批手续的除外。
-/

/- 水土保持方案审批。规定区域内的生产建设项目须在开工前报批方案，国家规定免办审批的除外。 -/
def requiresPreconstructionApproval
    (inDesignatedArea isConstructionProject exemptByNationalRule : Bool) : Bool :=
  inDesignatedArea && isConstructionProject && !exemptByNationalRule

theorem nationalExemptionRemovesApprovalDuty (inDesignatedArea isConstructionProject : Bool) :
    requiresPreconstructionApproval inDesignatedArea isConstructionProject true = false := by
  cases inDesignatedArea <;> cases isConstructionProject <;> rfl

example : requiresPreconstructionApproval true true false = true := by decide
example : requiresPreconstructionApproval false true false = false := by decide
example : requiresPreconstructionApproval true true true = false := by decide

/- 原文
第二十九条　财政资金扶持建设的水土保持工程竣工后，水行政主管部门应当按照国家和省有关技术规范与要求组织验收，并建立档案，设立标志，明确管理主体。
水土保持工程设施的所有权人或者使用权人应当加强水土保持设施的管理，建立和完善运行管理制度，落实管理责任，建立管理台帐，做好日常维护，保证水土保持设施功能正常发挥。
-/

/- 财政资金扶持工程的竣工管理。财政资金扶持建设的工程竣工后，水行政主管部门组织验收、建立档案、设立标志并明确管理主体。 -/
def satisfiesCompletionDuties
    (fiscallySupported completed inspected archived marked managerDesignated : Bool) : Bool :=
  !(fiscallySupported && completed) ||
    (inspected && archived && marked && managerDesignated)

theorem fundedCompletionRequiresArchive (inspected marked managerDesignated : Bool) :
    satisfiesCompletionDuties true true inspected false marked managerDesignated = false := by
  cases inspected <;> rfl

example : satisfiesCompletionDuties true true true true true true = true := by decide
example : satisfiesCompletionDuties true true true true true false = false := by decide
example : satisfiesCompletionDuties true false false false false false = true := by decide

end LocalLaw.«江苏省».«本级».«江苏省水土保持条例»
