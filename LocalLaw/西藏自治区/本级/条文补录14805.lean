import LocalLaw.BudgetEntries

/- 只核对所引经费是否在对应的每份预算中列明。先在外部核对单位、年份、地区、层级和经费项目，
按同一口径给每份预算唯一编号。前段用作经费项目与前提的定位键。“各级”须列出所有适用层级。
记录不足时不确认。预算列入、实际拨款、经费用途及是否足额分别核实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BudgetEntries

/- 《西藏自治区涉案财物价格认定条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01850b04bf2000f9
原文节选
第六条（节选）　价格认定工作所需经费列入同级财政预算。
本级或同级预算列入核对
-/
def check_d7f4c34d8333_6 : Rule :=
  ⟨"价格认定工作所需经费", "同级财政预算", .local⟩
theorem rule_d7f4c34d8333_6 (l : Ledger) :
    covered check_d7f4c34d8333_6 l = true ↔ l.applies check_d7f4c34d8333_6.expense = true ∧
      l.identified check_d7f4c34d8333_6.budget .local = true ∧ l.listComplete = true ∧ l.required ≠ [] ∧
      ∀ key ∈ l.required, (key, check_d7f4c34d8333_6.expense) ∈ l.records :=
  covered_iff check_d7f4c34d8333_6 l
example : tests check_d7f4c34d8333_6 =
    [true, false, false, false, false, false, false, false, false, true] := by rfl

end LocalLaw.Supplement
