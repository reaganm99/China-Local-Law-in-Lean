import Std

/- 《南京市残疾人保障条例》
南京市人民代表大会常务委员会 · 索引公布日 2022-12-02，施行日 2023-01-01
https://flk.npc.gov.cn/detail?id=ff808181857bca5e018584e1815412f8
-/

namespace LocalLaw.«江苏省».«南京市».«南京市残疾人保障条例»

/- 原文
第二十五条　国家机关、事业单位和国有企业应当带头安排残疾人就业，在招录工作人员时应当单列一定数量适合残疾人的岗位，按照公开、公平的原则和程序招录符合条件的残疾人。
用人单位应当按照不低于本单位在职职工总数百分之一点五的比例安排残疾人就业。用人单位将残疾人录用为在编人员或者依法与残疾人签订一年以上（含一年）劳动合同，且实际支付的工资不低于本市最低工资标准，并足额缴纳社会保险的，方可计入用人单位安排的残疾人就业人数。
-/

/- 用人单位的残疾人就业比例和计入条件。安排比例不低于百分之一点五。被录用为在编人员或依法签订至少一年劳动合同，且实际工资达标并足额缴纳社保，方可计入。 -/
def employmentRatioMet (qualifyingWorkers totalWorkers : Nat) : Bool :=
  decide (15 * totalWorkers ≤ 1000 * qualifyingWorkers)

def countsTowardEmployment
    (onStaff lawfulContract : Bool) (contractMonths paidWage minimumWage : Nat)
    (socialInsurancePaidInFull : Bool) : Bool :=
  (onStaff || (lawfulContract && decide (12 ≤ contractMonths))) &&
    decide (minimumWage ≤ paidWage) && socialInsurancePaidInFull

theorem threeQualifyingWorkersMeetRatioForTwoHundred :
    employmentRatioMet 3 200 = true ∧ employmentRatioMet 2 200 = false := by decide

example : countsTowardEmployment false true 12 2500 2500 true = true := by decide
example : countsTowardEmployment true false 0 2500 2500 false = false := by decide
example : countsTowardEmployment false true 11 2500 2500 true = false := by decide

/- 原文
第二十八条　市、区人民政府和江北新区管理机构应当对残疾人之家等机构的辅助性就业项目，给予场地、资金等扶持。
市、区人民政府和江北新区管理机构及其有关行政主管部门应当确定适合残疾人生产、经营的产品、项目，优先安排残疾人集中就业单位、辅助性就业机构生产或者经营，并根据残疾人集中就业单位、辅助性就业机构的生产特点确定某些产品由其专产。在同等条件下，政府采购应当优先购买残疾人集中就业单位和辅助性就业机构的产品或者服务。
-/

/- 同等条件下的政府采购。同等条件下优先采购残疾人集中就业单位和辅助性就业机构的产品或服务。 -/
def priorityInGovernmentProcurement
    (equalTerms concentratedEmploymentUnit supportedEmploymentOrganization : Bool) : Bool :=
  equalTerms && (concentratedEmploymentUnit || supportedEmploymentOrganization)

theorem equalTermsTriggerPriorityForSupportedEmployment :
    priorityInGovernmentProcurement true false true = true := by decide

example : priorityInGovernmentProcurement true true false = true := by decide
example : priorityInGovernmentProcurement false true true = false := by decide
example : priorityInGovernmentProcurement true false false = false := by decide

end LocalLaw.«江苏省».«南京市».«南京市残疾人保障条例»
