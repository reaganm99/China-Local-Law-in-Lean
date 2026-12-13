import LocalLaw.BudgetEntries

/- 只核对所引经费是否在对应的每份预算中列明。先在外部核对单位、年份、地区、层级和经费项目，
按同一口径给每份预算唯一编号。前段用作经费项目与前提的定位键。“各级”须列出所有适用层级。
记录不足时不确认。预算列入、实际拨款、经费用途及是否足额分别核实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BudgetEntries

/- 《西藏自治区人民代表大会常务委员会地区工作委员会工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612856bd2c1613
原文节选
第十五条（节选）　人大地区工作委员会的工作经费列入本地区财政预算，人员编制、工作条件由本地区负责解决。
指定经费与列支范围之明示预算列入核对
-/
def check_0e96f363da99_15 : Rule :=
  ⟨"人大地区工作委员会的工作经费", "本地区财政预算", .named⟩
theorem rule_0e96f363da99_15 (l : Ledger) :
    covered check_0e96f363da99_15 l = true ↔ l.applies check_0e96f363da99_15.expense = true ∧
      l.identified check_0e96f363da99_15.budget .named = true ∧ l.listComplete = true ∧ l.required ≠ [] ∧
      ∀ key ∈ l.required, (key, check_0e96f363da99_15.expense) ∈ l.records :=
  covered_iff check_0e96f363da99_15 l
example : tests check_0e96f363da99_15 =
    [true, false, false, false, false, false, false, false, false, true] := by rfl

end LocalLaw.Supplement
