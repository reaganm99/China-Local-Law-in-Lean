import Std

/- 《贵阳市建设工程抗震管理办法》
贵阳市人民代表大会常务委员会 · 索引公布日 2021-06-07，施行日 2021-06-07
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183c9d377cf7178
-/

namespace LocalLaw.«贵州省».«贵阳市».«贵阳市建设工程抗震管理办法»

/- 原文
第六条　建设工程抗震管理所需工作经费列入本级财政预算，抗震设防工程投资所需经费纳入工程总概算。
-/

/- 抗震管理与抗震设防工程经费归集。管理工作经费列入同级财政预算，设防工程投资经费纳入工程总概算 -/
inductive SeismicExpense where
  | administrativeWork | engineeringInvestment
inductive BudgetDestination where
  | sameLevelFiscalBudget | overallProjectEstimate
deriving DecidableEq
def seismicExpenseDestination : SeismicExpense → BudgetDestination
  | .administrativeWork => .sameLevelFiscalBudget
  | .engineeringInvestment => .overallProjectEstimate
theorem seismicBudgetDependsOnExpenseKind :
    seismicExpenseDestination .administrativeWork = .sameLevelFiscalBudget ∧
    seismicExpenseDestination .engineeringInvestment = .overallProjectEstimate := ⟨rfl, rfl⟩
example : seismicExpenseDestination .engineeringInvestment = .overallProjectEstimate := rfl
example : seismicExpenseDestination .administrativeWork ≠ .overallProjectEstimate := by decide

end LocalLaw.«贵州省».«贵阳市».«贵阳市建设工程抗震管理办法»
