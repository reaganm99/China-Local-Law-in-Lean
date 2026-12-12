import Std

/- 《新疆维吾尔自治区质量促进条例》
新疆维吾尔自治区人民代表大会常务委员会 · 索引公布日 2024-10-03，施行日 2024-11-01
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192aebbdf8a675c
-/

namespace LocalLaw.«新疆维吾尔自治区».«本级».«新疆维吾尔自治区质量促进条例»

/- 原文
第四条　县级以上人民政府应当将质量促进工作纳入国民经济和社会发展规划，建立健全质量促进协调和人才培养机制，研究质量促进的重大政策，协调解决质量促进工作中的重大问题，质量促进工作经费纳入本级财政预算。
-/

/- 县级以上人民政府的规划和财政预算义务。质量促进工作须纳入国民经济和社会发展规划，相关工作经费须纳入本级财政预算。 -/
def article4PlanningAndBudget (inDevelopmentPlan inOwnBudget : Bool) : Bool :=
  inDevelopmentPlan && inOwnBudget

theorem article4_budgeted_iff_planned (inDevelopmentPlan : Bool) :
    article4PlanningAndBudget inDevelopmentPlan true = true ↔ inDevelopmentPlan = true := by
  cases inDevelopmentPlan <;> decide

example : article4PlanningAndBudget true true = true := by decide
example : article4PlanningAndBudget true false = false := by decide

/- 原文
第二十九条　县级以上人民政府及其有关部门应当在公共服务领域建立消费者满意度评价制度，健全服务质量综合评价体系，加强公共服务质量满意度结果应用。
-/

/- 公共服务质量评价与结果应用。县级以上人民政府及其有关部门须建立消费者满意度评价制度、健全服务质量综合评价体系，并加强满意度结果应用。 -/
def article29EvaluationDuties (satisfactionSystem comprehensiveSystem resultsApplied : Bool) : Bool :=
  satisfactionSystem && comprehensiveSystem && resultsApplied

theorem article29_requires_application (satisfactionSystem comprehensiveSystem : Bool) :
    article29EvaluationDuties satisfactionSystem comprehensiveSystem false = false := by
  cases satisfactionSystem <;> cases comprehensiveSystem <;> decide

example : article29EvaluationDuties true true true = true := by decide
example : article29EvaluationDuties true true false = false := by decide

end LocalLaw.«新疆维吾尔自治区».«本级».«新疆维吾尔自治区质量促进条例»
