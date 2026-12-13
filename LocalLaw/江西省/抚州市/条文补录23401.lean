import LocalLaw.BudgetEntries

/- 只核对所引经费是否在对应的每份预算中列明。先在外部核对单位、年份、地区、层级和经费项目，
按同一口径给每份预算唯一编号。前段用作经费项目与前提的定位键。“各级”须列出所有适用层级。
记录不足时不确认。预算列入、实际拨款、经费用途及是否足额分别核实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BudgetEntries

/- 《抚州市立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ebed102b9d
原文节选
第六十一条（节选）　立法经费列入市本级预算。
指定经费与列支范围之本级或同级预算列入核对
-/
def check_69034bfeb53f_61 : Rule :=
  ⟨"立法经费", "市本级预算", .local⟩
theorem rule_69034bfeb53f_61 (l : Ledger) :
    covered check_69034bfeb53f_61 l = true ↔ l.applies check_69034bfeb53f_61.expense = true ∧
      l.identified check_69034bfeb53f_61.budget .local = true ∧ l.listComplete = true ∧ l.required ≠ [] ∧
      ∀ key ∈ l.required, (key, check_69034bfeb53f_61.expense) ∈ l.records :=
  covered_iff check_69034bfeb53f_61 l
example : tests check_69034bfeb53f_61 =
    [true, false, false, false, false, false, false, false, false, true] := by rfl

end LocalLaw.Supplement
