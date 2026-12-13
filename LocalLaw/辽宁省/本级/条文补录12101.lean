import LocalLaw.BudgetEntries

/- 只核对所引经费是否在对应的每份预算中列明。先在外部核对单位、年份、地区、层级和经费项目，
按同一口径给每份预算唯一编号。前段用作经费项目与前提的定位键。“各级”须列出所有适用层级。
记录不足时不确认。预算列入、实际拨款、经费用途及是否足额分别核实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BudgetEntries

/- 《辽宁省文化市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b8973019796951dec4d19
原文节选
第二十条（节选）　文化市场管理所需经费纳入同级财政预算。
本级或同级预算列入核对
-/
def check_808fd3eea8c1_20 : Rule :=
  ⟨"文化市场管理所需经费", "同级财政预算", .local⟩
theorem rule_808fd3eea8c1_20 (l : Ledger) :
    covered check_808fd3eea8c1_20 l = true ↔ l.applies check_808fd3eea8c1_20.expense = true ∧
      l.identified check_808fd3eea8c1_20.budget .local = true ∧ l.listComplete = true ∧ l.required ≠ [] ∧
      ∀ key ∈ l.required, (key, check_808fd3eea8c1_20.expense) ∈ l.records :=
  covered_iff check_808fd3eea8c1_20 l
example : tests check_808fd3eea8c1_20 =
    [true, false, false, false, false, false, false, false, false, true] := by rfl

end LocalLaw.Supplement
