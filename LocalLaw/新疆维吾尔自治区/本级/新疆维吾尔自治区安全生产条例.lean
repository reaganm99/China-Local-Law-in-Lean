import Std

/- 《新疆维吾尔自治区安全生产条例》
新疆维吾尔自治区人民代表大会常务委员会 · 索引公布日 2023-10-03，施行日 2023-12-01
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b663051931bc6
-/

namespace LocalLaw.«新疆维吾尔自治区».«本级».«新疆维吾尔自治区安全生产条例»

/- 原文
第五条　县级以上人民政府应当将安全生产工作纳入本行政区域国民经济和社会发展规划，制定并组织实施安全生产规划。安全生产规划应当与国土空间规划等相关规划相衔接。
有关部门应当将安全生产纳入本行业、本部门发展规划，并与本行政区域安全生产规划相衔接。
-/

/- 政府和部门规划。县级以上人民政府须纳入本行政区域国民经济和社会发展规划，制定并组织实施相关专项规划，并与相关规划相衔接。 -/
def governmentPlanningCompliant (countyOrAbove integrated formulated implemented aligned : Bool) : Bool :=
  !countyOrAbove || (integrated && formulated && implemented && aligned)

theorem planningRequiresImplementation (integrated formulated aligned : Bool) :
    governmentPlanningCompliant true integrated formulated false aligned = false := by
  simp [governmentPlanningCompliant]

example : governmentPlanningCompliant true true true true true = true := by decide
example : governmentPlanningCompliant true true true true false = false := by decide

/- 原文
第六条　县级以上人民政府应当建立和完善安全生产工作责任考核制和事故责任追究制，加强安全生产基础设施建设和安全生产监管能力建设，督促有关部门依法履行安全生产监督管理职责；安全生产所需经费列入本级财政预算，并与经济社会发展状况相适应。
县级以上人民政府的安全生产委员会负责研究部署、统筹协调本行政区域内的安全生产工作，提出安全生产工作的政策措施，定期分析研判安全生产形势，研究解决安全生产中的重大问题。
-/

/- 本级财政预算。县级以上人民政府应将所需经费列入本级财政预算，并使其与经济社会发展状况相适应。 -/
def budgetCompliant (countyOrAbove listedAtOwnLevel alignedWithDevelopment : Bool) : Bool :=
  !countyOrAbove || (listedAtOwnLevel && alignedWithDevelopment)

theorem listedBudgetRequiresAlignment :
    budgetCompliant true true false = false := by decide

example : budgetCompliant true true true = true := by decide
example : budgetCompliant true false true = false := by decide

end LocalLaw.«新疆维吾尔自治区».«本级».«新疆维吾尔自治区安全生产条例»
