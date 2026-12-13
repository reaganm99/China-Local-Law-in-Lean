import LocalLaw.BudgetEntries

/- 只核对所引经费是否在对应的每份预算中列明。先在外部核对单位、年份、地区、层级和经费项目，
按同一口径给每份预算唯一编号。前段用作经费项目与前提的定位键。“各级”须列出所有适用层级。
记录不足时不确认。预算列入、实际拨款、经费用途及是否足额分别核实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BudgetEntries

/- 《贵州省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c98f0018d1159845214fb
原文节选
第六条（节选）　乡、民族乡、镇人民代表大会及其主席团工作经费和代表活动经费，列入财政预算，专款专用。
明示预算列入核对
-/
def check_4e7888ee4e7a_6 : Rule :=
  ⟨"乡、民族乡、镇人民代表大会及其主席团工作经费和代表活动经费，", "财政预算", .named⟩
theorem rule_4e7888ee4e7a_6 (l : Ledger) :
    covered check_4e7888ee4e7a_6 l = true ↔ l.applies check_4e7888ee4e7a_6.expense = true ∧
      l.identified check_4e7888ee4e7a_6.budget .named = true ∧ l.listComplete = true ∧ l.required ≠ [] ∧
      ∀ key ∈ l.required, (key, check_4e7888ee4e7a_6.expense) ∈ l.records :=
  covered_iff check_4e7888ee4e7a_6 l
example : tests check_4e7888ee4e7a_6 =
    [true, false, false, false, false, false, false, false, false, true] := by rfl

end LocalLaw.Supplement
