import Std

/- 《杭州市政府投资项目管理条例》
杭州市人民代表大会常务委员会 · 索引公布日 2024-12-23，施行日 2025-01-01
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019449caa21672ff
-/

namespace LocalLaw.«浙江省».«杭州市».«杭州市政府投资项目管理条例»

/- 原文
第十一条　市发展和改革部门根据评估结果提出建议，将拟实施的项目报市人民政府研究决策。
经市人民政府决策确定的项目，由市发展和改革部门纳入政府投资前期计划；未纳入政府投资前期计划的项目，不得立项、不得列入政府投资年度计划、不得安排预算。
-/

/- 第二款前期计划的限制。未纳入前期计划的项目不得立项、列入年度计划或安排预算 -/
def respectsPreliminaryPlan (included initiated annuallyListed budgeted : Bool) : Bool :=
  included || !(initiated || annuallyListed || budgeted)

theorem anyUnplannedActionViolates (initiated annuallyListed budgeted : Bool) :
    respectsPreliminaryPlan false initiated annuallyListed budgeted = false ↔
      initiated = true ∨ annuallyListed = true ∨ budgeted = true := by
  cases initiated <;> cases annuallyListed <;> cases budgeted <;> decide

example : respectsPreliminaryPlan false false false true = false := by decide
example : respectsPreliminaryPlan false false false false = true := by decide

/- 原文
第十九条　相关规划中已经明确的项目，部分扩建、改建项目，建设内容单一、投资规模较小、技术方案简单的项目，以及为应对突发事件需要紧急建设的项目，按照国家有关规定可以简化需要报批的文件和审批程序。
-/

/- 简化文件和审批程序的项目条件。依照国家有关规定，对规划已明确的项目、符合所指部分扩改建的项目、内容单一且规模较小且方案简单的项目，或应对突发事件需紧急建设的项目，可简化报批文件和审批程序 -/
def maySimplifyApproval (nationalRules specifiesInPlan qualifyingExpansionOrRebuild
    singleScope smallInvestment simpleDesign emergencyConstruction : Bool) : Bool :=
  nationalRules && (specifiesInPlan || qualifyingExpansionOrRebuild ||
    (singleScope && smallInvestment && simpleDesign) || emergencyConstruction)

theorem simpleProjectRequiresAllThree (singleScope smallInvestment simpleDesign : Bool) :
    maySimplifyApproval true false false singleScope smallInvestment simpleDesign false = true ↔
      singleScope = true ∧ smallInvestment = true ∧ simpleDesign = true := by
  cases singleScope <;> cases smallInvestment <;> cases simpleDesign <;> decide

example : maySimplifyApproval true false false true true true false = true := by decide
example : maySimplifyApproval true false false true true false false = false := by decide
example : maySimplifyApproval false true false true true true false = false := by decide

end LocalLaw.«浙江省».«杭州市».«杭州市政府投资项目管理条例»
