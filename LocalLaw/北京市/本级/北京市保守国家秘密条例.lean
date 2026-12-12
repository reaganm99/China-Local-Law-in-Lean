import Std

/-
《北京市保守国家秘密条例》 · 2021年4月16日通过，2021年10月1日起施行
https://flk.npc.gov.cn/detail?id=ff808181791b839c017964c30df95172
-/

namespace LocalLaw.«北京市».«保守国家秘密»

/- 原文
第八条　市、区人民政府应当加强保密基础设施建设和关键保密科技产品配备。市保密行政管理部门应当指导推动关键保密科技产品的研发、应用工作。

保密行政管理部门履行职责所需经费，列入本级预算。机关、单位开展保密工作所需经费应当列入本机关、本单位的年度预算或者年度收支计划。
-/

-- 仅建模第二款，两个经费项目分别由相应的部门和机关、单位落实。
@[reducible]
def fundingRequirementsMet (localBudget annualBudget annualPlan : Bool) : Prop :=
  localBudget = true ∧ (annualBudget = true ∨ annualPlan = true)

theorem agencyBudgetRequiresLocalBudget (annualBudget annualPlan : Bool) :
    fundingRequirementsMet true annualBudget annualPlan ↔
      annualBudget = true ∨ annualPlan = true := by
  simp [fundingRequirementsMet]

example : fundingRequirementsMet true false true := by decide
example : ¬ fundingRequirementsMet false true true := by decide
example : ¬ fundingRequirementsMet true false false := by decide

end LocalLaw.«北京市».«保守国家秘密»
