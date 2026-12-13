import LocalLaw.BudgetEntries

/- 只核对所引经费是否在对应的每份预算中列明。先在外部核对单位、年份、地区、层级和经费项目，
按同一口径给每份预算唯一编号。前段用作经费项目与前提的定位键。“各级”须列出所有适用层级。
记录不足时不确认。预算列入、实际拨款、经费用途及是否足额分别核实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BudgetEntries

/- 《江苏省各级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eee4bf9a65c31
原文节选
第六条（节选）　地方各级人民代表大会的选举经费，列入本级财政预算。
本级或同级预算列入核对
-/
def check_85a0262c198f_6 : Rule :=
  ⟨"地方各级人民代表大会的选举经费，", "本级财政预算", .local⟩
theorem rule_85a0262c198f_6 (l : Ledger) :
    covered check_85a0262c198f_6 l = true ↔ l.applies check_85a0262c198f_6.expense = true ∧
      l.identified check_85a0262c198f_6.budget .local = true ∧ l.listComplete = true ∧ l.required ≠ [] ∧
      ∀ key ∈ l.required, (key, check_85a0262c198f_6.expense) ∈ l.records :=
  covered_iff check_85a0262c198f_6 l
example : tests check_85a0262c198f_6 =
    [true, false, false, false, false, false, false, false, false, true] := by rfl

end LocalLaw.Supplement
