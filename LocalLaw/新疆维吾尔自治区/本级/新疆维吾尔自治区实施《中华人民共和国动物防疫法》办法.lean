import Std

/- 《新疆维吾尔自治区实施《中华人民共和国动物防疫法》办法》
新疆维吾尔自治区人民代表大会常务委员会 · 索引公布日 2022-08-08，施行日 2022-09-01
https://flk.npc.gov.cn/detail?id=ff8081818345fada018353d46e4210ae
-/

namespace LocalLaw.«新疆维吾尔自治区».«本级».«新疆维吾尔自治区实施《中华人民共和国动物防疫法》办法»

/- 原文
第五条　县级以上人民政府负责动物防疫工作的部门（以下简称动物防疫主管部门）主管本行政区域的动物防疫及其监督管理工作。
县级以上人民政府卫生健康、野生动物保护、交通运输、市场监管、公安、财政等部门以及海关，按照各自职责做好动物防疫相关工作。
-/

/- 第二款行政分工。县级以上人民政府相关部门及海关按照各自职责承担相关工作。 -/
def art5RelatedAssignment (customs countyOrAbove namedDepartment withinMandate : Bool) : Prop :=
  (customs = true ∨ (countyOrAbove = true ∧ namedDepartment = true)) ∧ withinMandate = true

theorem customsAssignmentDependsOnItsMandate (countyOrAbove namedDepartment withinMandate : Bool) :
    art5RelatedAssignment true countyOrAbove namedDepartment withinMandate ↔ withinMandate = true :=
  ⟨And.right, fun h => ⟨Or.inl rfl, h⟩⟩

example : art5RelatedAssignment false true true true := by unfold art5RelatedAssignment; decide
example : ¬ art5RelatedAssignment false false true true := by unfold art5RelatedAssignment; decide
example : ¬ art5RelatedAssignment true true true false := by unfold art5RelatedAssignment; decide

/- 原文
第十条　县级以上人民政府应当将动物疫病的监测、预防、控制、净化、消灭、检疫、无害化处理、应急、信息化建设，以及监督管理所需经费纳入本级预算。
-/

/- 本级财政预算。县级以上人民政府须将法定事项所需经费纳入本级预算。 -/
def art10BudgetCompliant (countyOrAbove coveredExpense sameLevelBudget : Bool) : Prop :=
  (countyOrAbove = true ∧ coveredExpense = true) → sameLevelBudget = true

theorem coveredExpenseRequiresSameLevelBudget (sameLevelBudget : Bool)
    (h : art10BudgetCompliant true true sameLevelBudget) : sameLevelBudget = true :=
  h ⟨rfl, rfl⟩

example : art10BudgetCompliant true true true := by unfold art10BudgetCompliant; decide
example : ¬ art10BudgetCompliant true true false := by unfold art10BudgetCompliant; decide
example : art10BudgetCompliant true false false := by unfold art10BudgetCompliant; decide

end LocalLaw.«新疆维吾尔自治区».«本级».«新疆维吾尔自治区实施《中华人民共和国动物防疫法》办法»
