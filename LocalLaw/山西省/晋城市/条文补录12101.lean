import LocalLaw.BudgetEntries

/- 只核对所引经费是否在对应的每份预算中列明。先在外部核对单位、年份、地区、层级和经费项目，
按同一口径给每份预算唯一编号。前段用作经费项目与前提的定位键。“各级”须列出所有适用层级。
记录不足时不确认。预算列入、实际拨款、经费用途及是否足额分别核实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BudgetEntries

/- 《晋城市公共交通条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282ad6086dc7
原文节选
第三十七条（节选）　补贴、补偿资金列入本级财政预算。
本级或同级预算列入核对
-/
def check_efc1c5e5ae5d_37 : Rule :=
  ⟨"补贴、补偿资金", "本级财政预算", .local⟩
theorem rule_efc1c5e5ae5d_37 (l : Ledger) :
    covered check_efc1c5e5ae5d_37 l = true ↔ l.applies check_efc1c5e5ae5d_37.expense = true ∧
      l.identified check_efc1c5e5ae5d_37.budget .local = true ∧ l.listComplete = true ∧ l.required ≠ [] ∧
      ∀ key ∈ l.required, (key, check_efc1c5e5ae5d_37.expense) ∈ l.records :=
  covered_iff check_efc1c5e5ae5d_37 l
example : tests check_efc1c5e5ae5d_37 =
    [true, false, false, false, false, false, false, false, false, true] := by rfl

end LocalLaw.Supplement
