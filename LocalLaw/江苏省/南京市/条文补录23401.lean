import LocalLaw.BudgetEntries

/- 只核对所引经费是否在对应的每份预算中列明。先在外部核对单位、年份、地区、层级和经费项目，
按同一口径给每份预算唯一编号。前段用作经费项目与前提的定位键。“各级”须列出所有适用层级。
记录不足时不确认。预算列入、实际拨款、经费用途及是否足额分别核实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BudgetEntries

/- 《南京市授予荣誉市民称号条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016bb706c37c2c24
原文节选
第十三条（节选）　荣誉市民称号授予、礼遇落实、服务保障等活动经费纳入市级财政预算，专款专用。
指定经费与列支范围之明示预算列入核对
-/
def check_09e123a1c40b_13 : Rule :=
  ⟨"荣誉市民称号授予、礼遇落实、服务保障等活动经费", "市级财政预算", .named⟩
theorem rule_09e123a1c40b_13 (l : Ledger) :
    covered check_09e123a1c40b_13 l = true ↔ l.applies check_09e123a1c40b_13.expense = true ∧
      l.identified check_09e123a1c40b_13.budget .named = true ∧ l.listComplete = true ∧ l.required ≠ [] ∧
      ∀ key ∈ l.required, (key, check_09e123a1c40b_13.expense) ∈ l.records :=
  covered_iff check_09e123a1c40b_13 l
example : tests check_09e123a1c40b_13 =
    [true, false, false, false, false, false, false, false, false, true] := by rfl

end LocalLaw.Supplement
