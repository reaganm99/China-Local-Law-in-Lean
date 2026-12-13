import LocalLaw.BudgetEntries

/- 只核对所引经费是否在对应的每份预算中列明。先在外部核对单位、年份、地区、层级和经费项目，
按同一口径给每份预算唯一编号。前段用作经费项目与前提的定位键。“各级”须列出所有适用层级。
记录不足时不确认。预算列入、实际拨款、经费用途及是否足额分别核实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BudgetEntries

/- 《南昌市粉煤灰综合利用管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286b2a2729ad
原文节选
第二十三条（节选）　粉煤灰综合利用管理所需经费，列入市、县财政预算。
指定经费与列支范围之明示预算列入核对
-/
def check_9c8449e245f8_23 : Rule :=
  ⟨"粉煤灰综合利用管理所需经费，", "市、县财政预算", .named⟩
theorem rule_9c8449e245f8_23 (l : Ledger) :
    covered check_9c8449e245f8_23 l = true ↔ l.applies check_9c8449e245f8_23.expense = true ∧
      l.identified check_9c8449e245f8_23.budget .named = true ∧ l.listComplete = true ∧ l.required ≠ [] ∧
      ∀ key ∈ l.required, (key, check_9c8449e245f8_23.expense) ∈ l.records :=
  covered_iff check_9c8449e245f8_23 l
example : tests check_9c8449e245f8_23 =
    [true, false, false, false, false, false, false, false, false, true] := by rfl

end LocalLaw.Supplement
