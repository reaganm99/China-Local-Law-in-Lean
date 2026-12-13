import LocalLaw.BudgetEntries

/- 只核对所引经费是否在对应的每份预算中列明。先在外部核对单位、年份、地区、层级和经费项目，
按同一口径给每份预算唯一编号。前段用作经费项目与前提的定位键。“各级”须列出所有适用层级。
记录不足时不确认。预算列入、实际拨款、经费用途及是否足额分别核实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BudgetEntries

/- 《北京市信访条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286e505b2c8e
原文节选
第十四条（节选）　本市信访工作所需经费，列入各级财政预算。
各级预算列入核对
-/
def check_dc11849470fc_14 : Rule :=
  ⟨"本市信访工作所需经费，", "各级财政预算", .levels⟩
theorem rule_dc11849470fc_14 (l : Ledger) :
    covered check_dc11849470fc_14 l = true ↔ l.applies check_dc11849470fc_14.expense = true ∧
      l.identified check_dc11849470fc_14.budget .levels = true ∧ l.listComplete = true ∧ l.required ≠ [] ∧
      ∀ key ∈ l.required, (key, check_dc11849470fc_14.expense) ∈ l.records :=
  covered_iff check_dc11849470fc_14 l
example : tests check_dc11849470fc_14 =
    [true, false, false, false, false, false, false, false, false, true] := by rfl

end LocalLaw.Supplement
