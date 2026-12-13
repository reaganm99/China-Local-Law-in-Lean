import Std

/- 《上饶市历史建筑保护条例》
上饶市人民代表大会常务委员会 · 索引公布日 2019-04-26，施行日 2019-05-01
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016ab58421200d1a
-/

namespace LocalLaw.«江西省».«上饶市».«上饶市历史建筑保护条例»

/- 原文
第三十三条　在历史建筑保护范围内，不得进行与历史建筑保护无关的工程建设或者爆破、钻探、挖掘等作业。
因特殊情况需要在保护范围内进行与历史建筑保护无关的工程建设或者爆破、钻探、挖掘等作业的，建设单位或者施工单位应当制定具体保护方案，保证历史建筑的安全，并依法办理审批手续。有关部门在批准前应当征得同级住房和城乡建设主管部门的同意。
-/

/- 保护范围内无关工程建设的审批程序。特殊情况确需在保护范围内实施与历史建筑保护无关的工程建设时，有关部门应在批准前征得同级住房和城乡建设主管部门同意 -/
def unrelatedConstructionApprovalConditionsMet
    (inProtectionArea unrelatedToProtection requiredBySpecialCircumstances
     protectionPlan buildingSafety priorHousingConsent : Bool) : Bool :=
  !(inProtectionArea && unrelatedToProtection) ||
    (requiredBySpecialCircumstances && protectionPlan && buildingSafety && priorHousingConsent)

theorem unrelatedConstructionFailsApprovalConditionsWithoutPriorConsent
    (protectionPlan buildingSafety : Bool) :
    unrelatedConstructionApprovalConditionsMet true true true protectionPlan buildingSafety false = false := by
  cases protectionPlan <;> cases buildingSafety <;> decide

example : unrelatedConstructionApprovalConditionsMet true true true true true true = true := by decide
example : unrelatedConstructionApprovalConditionsMet true true false true true true = false := by decide

end LocalLaw.«江西省».«上饶市».«上饶市历史建筑保护条例»
