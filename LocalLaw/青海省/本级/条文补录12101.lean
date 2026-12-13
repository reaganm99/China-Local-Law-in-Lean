import LocalLaw.BudgetEntries

/- 只核对所引经费是否在对应的每份预算中列明。先在外部核对单位、年份、地区、层级和经费项目，
按同一口径给每份预算唯一编号。前段用作经费项目与前提的定位键。“各级”须列出所有适用层级。
记录不足时不确认。预算列入、实际拨款、经费用途及是否足额分别核实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BudgetEntries

/- 《青海省人民调解工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe01143f19
原文节选
第三十八条（节选）　司法行政机关用于人民调解工作的经费，列入各级财政预算。
各级预算列入核对
-/
def check_b40bb51e2733_38 : Rule :=
  ⟨"司法行政机关用于人民调解工作的经费，", "各级财政预算", .levels⟩
theorem rule_b40bb51e2733_38 (l : Ledger) :
    covered check_b40bb51e2733_38 l = true ↔ l.applies check_b40bb51e2733_38.expense = true ∧
      l.identified check_b40bb51e2733_38.budget .levels = true ∧ l.listComplete = true ∧ l.required ≠ [] ∧
      ∀ key ∈ l.required, (key, check_b40bb51e2733_38.expense) ∈ l.records :=
  covered_iff check_b40bb51e2733_38 l
example : tests check_b40bb51e2733_38 =
    [true, false, false, false, false, false, false, false, false, true] := by rfl

end LocalLaw.Supplement
