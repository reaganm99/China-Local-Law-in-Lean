import LocalLaw.BudgetEntries

/- 只核对所引经费是否在对应的每份预算中列明。先在外部核对单位、年份、地区、层级和经费项目，
按同一口径给每份预算唯一编号。前段用作经费项目与前提的定位键。“各级”须列出所有适用层级。
记录不足时不确认。预算列入、实际拨款、经费用途及是否足额分别核实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BudgetEntries

/- 《海东市基层社会治理促进条例》
https://flk.npc.gov.cn/detail?id=ff80818185c9665f0185cd726e881d36
原文节选
第四十三条（节选）　市、县（区）人民政府将基层社会治理工作经费纳入本级财政预算，建立经费长效投入机制，保障基层社会治理工作。
本级或同级预算列入核对
-/
def check_f0e6ee2ddbb1_43 : Rule :=
  ⟨"市、县（区）人民政府将基层社会治理工作经费", "本级财政预算", .local⟩
theorem rule_f0e6ee2ddbb1_43 (l : Ledger) :
    covered check_f0e6ee2ddbb1_43 l = true ↔ l.applies check_f0e6ee2ddbb1_43.expense = true ∧
      l.identified check_f0e6ee2ddbb1_43.budget .local = true ∧ l.listComplete = true ∧ l.required ≠ [] ∧
      ∀ key ∈ l.required, (key, check_f0e6ee2ddbb1_43.expense) ∈ l.records :=
  covered_iff check_f0e6ee2ddbb1_43 l
example : tests check_f0e6ee2ddbb1_43 =
    [true, false, false, false, false, false, false, false, false, true] := by rfl

end LocalLaw.Supplement
