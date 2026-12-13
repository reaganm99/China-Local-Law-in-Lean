import LocalLaw.BudgetEntries

/- 只核对所引经费是否在对应的每份预算中列明。先在外部核对单位、年份、地区、层级和经费项目，
按同一口径给每份预算唯一编号。前段用作经费项目与前提的定位键。“各级”须列出所有适用层级。
记录不足时不确认。预算列入、实际拨款、经费用途及是否足额分别核实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BudgetEntries

/- 《南昌市散装水泥应用管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817e6a85886
原文节选
第二十四条（节选）　散装水泥管理机构的管理经费纳入财政预算。
明示预算列入核对
-/
def check_1f655f44a267_24 : Rule :=
  ⟨"散装水泥管理机构的管理经费", "财政预算", .named⟩
theorem rule_1f655f44a267_24 (l : Ledger) :
    covered check_1f655f44a267_24 l = true ↔ l.applies check_1f655f44a267_24.expense = true ∧
      l.identified check_1f655f44a267_24.budget .named = true ∧ l.listComplete = true ∧ l.required ≠ [] ∧
      ∀ key ∈ l.required, (key, check_1f655f44a267_24.expense) ∈ l.records :=
  covered_iff check_1f655f44a267_24 l
example : tests check_1f655f44a267_24 =
    [true, false, false, false, false, false, false, false, false, true] := by rfl

end LocalLaw.Supplement
