import LocalLaw.BudgetEntries

/- 只核对所引经费是否在对应的每份预算中列明。先在外部核对单位、年份、地区、层级和经费项目，
按同一口径给每份预算唯一编号。前段用作经费项目与前提的定位键。“各级”须列出所有适用层级。
记录不足时不确认。预算列入、实际拨款、经费用途及是否足额分别核实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BudgetEntries

/- 《驻马店市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df370177189de9c73489
原文节选
第十四条（节选）　市政设施主管部门按照其管理的市政设施的等级、数量以及养护、维修的定额，逐年核定养护、维修经费，依法纳入财政预算，统一安排养护、维修资金，定期拨付。
明示预算列入核对
-/
def check_6bfc63f50cca_14 : Rule :=
  ⟨"市政设施主管部门按照其管理的市政设施的等级、数量以及养护、维修的定额，逐年核定养护、维修经费，依法", "财政预算", .named⟩
theorem rule_6bfc63f50cca_14 (l : Ledger) :
    covered check_6bfc63f50cca_14 l = true ↔ l.applies check_6bfc63f50cca_14.expense = true ∧
      l.identified check_6bfc63f50cca_14.budget .named = true ∧ l.listComplete = true ∧ l.required ≠ [] ∧
      ∀ key ∈ l.required, (key, check_6bfc63f50cca_14.expense) ∈ l.records :=
  covered_iff check_6bfc63f50cca_14 l
example : tests check_6bfc63f50cca_14 =
    [true, false, false, false, false, false, false, false, false, true] := by rfl

end LocalLaw.Supplement
