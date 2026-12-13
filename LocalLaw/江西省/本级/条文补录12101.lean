import LocalLaw.BudgetEntries

/- 只核对所引经费是否在对应的每份预算中列明。先在外部核对单位、年份、地区、层级和经费项目，
按同一口径给每份预算唯一编号。前段用作经费项目与前提的定位键。“各级”须列出所有适用层级。
记录不足时不确认。预算列入、实际拨款、经费用途及是否足额分别核实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BudgetEntries

/- 《江西省各级人民代表大会代表选举实施细则》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177dd48acb6623a
原文节选
第五条（节选）　全省各级人民代表大会的选举经费，列入各级财政预算。
各级预算列入核对
-/
def check_a29e12877af3_5 : Rule :=
  ⟨"全省各级人民代表大会的选举经费，", "各级财政预算", .levels⟩
theorem rule_a29e12877af3_5 (l : Ledger) :
    covered check_a29e12877af3_5 l = true ↔ l.applies check_a29e12877af3_5.expense = true ∧
      l.identified check_a29e12877af3_5.budget .levels = true ∧ l.listComplete = true ∧ l.required ≠ [] ∧
      ∀ key ∈ l.required, (key, check_a29e12877af3_5.expense) ∈ l.records :=
  covered_iff check_a29e12877af3_5 l
example : tests check_a29e12877af3_5 =
    [true, false, false, false, false, false, false, false, false, true] := by rfl

end LocalLaw.Supplement
