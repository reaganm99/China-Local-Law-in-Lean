import Std

/- 《浙江省预算审查监督条例》
浙江省人民代表大会常务委员会 · 索引公布日 2016-12-01
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f79a6c3821
-/

namespace LocalLaw.«浙江省».«本级».«浙江省预算审查监督条例»

/- 原文
第十三条　预算草案初步方案应当重点说明下列内容：预算的编制原则、政策要求、收入来源和支出依据；重点支出、政府债务、对下级转移支付安排情况；重大专项资金和政府重大投资项目资金使用的绩效目标和实现措施。
-/

/- 重大专项资金和政府重大投资项目资金的绩效说明。预算草案初步方案应当说明这两类资金使用的绩效目标和实现措施 -/
structure PerformanceDisclosure where
  objective : Bool
  measures : Bool

def performanceDisclosureComplete
    (specialFunds investmentFunds : PerformanceDisclosure) : Bool :=
  specialFunds.objective && specialFunds.measures &&
    investmentFunds.objective && investmentFunds.measures

theorem investmentMeasuresRequired (specialFunds investmentFunds : PerformanceDisclosure)
    (complete : performanceDisclosureComplete specialFunds investmentFunds = true) :
    investmentFunds.measures = true := by
  exact (Bool.and_eq_true_iff.mp complete).2

example : performanceDisclosureComplete ⟨true, true⟩ ⟨true, true⟩ = true := by decide
example : performanceDisclosureComplete ⟨true, true⟩ ⟨true, false⟩ = false := by decide

/- 原文
第三十三条　决算草案应当与预算相对应，按照本级人民代表大会批准的预算所列科目编制，并按照预算数、调整预算数以及决算数分别列出。
-/

/- 决算草案编制及三类金额的列示。决算草案应与预算对应，按本级人大批准的预算科目编制，并分别列出预算数、调整预算数和决算数 -/
structure FinalAccountsDraft where
  correspondsToBudget : Bool
  usesApprovedBudgetItems : Bool
  budgetListedSeparately : Bool
  adjustedBudgetListedSeparately : Bool
  finalAccountsListedSeparately : Bool

def finalAccountsDraftComplete (draft : FinalAccountsDraft) : Bool :=
  draft.correspondsToBudget && draft.usesApprovedBudgetItems &&
    draft.budgetListedSeparately && draft.adjustedBudgetListedSeparately &&
    draft.finalAccountsListedSeparately

theorem adjustedBudgetMissingFails (draft : FinalAccountsDraft)
    (missing : draft.adjustedBudgetListedSeparately = false) :
    finalAccountsDraftComplete draft = false := by
  simp [finalAccountsDraftComplete, missing]

example : finalAccountsDraftComplete ⟨true, true, true, true, true⟩ = true := by decide
example : finalAccountsDraftComplete ⟨true, true, true, false, true⟩ = false := by decide

end LocalLaw.«浙江省».«本级».«浙江省预算审查监督条例»
