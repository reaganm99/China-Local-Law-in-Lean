import LocalLaw.BudgetEntries

/- 只核对所引经费是否在对应的每份预算中列明。先在外部核对单位、年份、地区、层级和经费项目，
按同一口径给每份预算唯一编号。前段用作经费项目与前提的定位键。“各级”须列出所有适用层级。
记录不足时不确认。预算列入、实际拨款、经费用途及是否足额分别核实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BudgetEntries

/- 《北京市人民代表大会代表视察办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286f008e2d30
原文节选
第十三条（节选）　代表视察经费列入市级预算，专款专用。
指定经费与列支范围之明示预算列入核对
-/
def check_18a44c7ae0a5_13 : Rule :=
  ⟨"代表视察经费", "市级预算", .named⟩
theorem rule_18a44c7ae0a5_13 (l : Ledger) :
    covered check_18a44c7ae0a5_13 l = true ↔ l.applies check_18a44c7ae0a5_13.expense = true ∧
      l.identified check_18a44c7ae0a5_13.budget .named = true ∧ l.listComplete = true ∧ l.required ≠ [] ∧
      ∀ key ∈ l.required, (key, check_18a44c7ae0a5_13.expense) ∈ l.records :=
  covered_iff check_18a44c7ae0a5_13 l
example : tests check_18a44c7ae0a5_13 =
    [true, false, false, false, false, false, false, false, false, true] := by rfl

/- 《北京市区、乡、民族乡、镇人民代表大会代表选举实施细则》
https://flk.npc.gov.cn/detail?id=ff80818179f5d3e70179f9fcb7be0301
原文节选
第九条（节选）　选举经费列入财政预算，由国库开支，保证选举工作的需要。
指定经费与列支范围之明示预算列入核对
-/
def check_ca5e1d356da0_9 : Rule :=
  ⟨"选举经费", "财政预算", .named⟩
theorem rule_ca5e1d356da0_9 (l : Ledger) :
    covered check_ca5e1d356da0_9 l = true ↔ l.applies check_ca5e1d356da0_9.expense = true ∧
      l.identified check_ca5e1d356da0_9.budget .named = true ∧ l.listComplete = true ∧ l.required ≠ [] ∧
      ∀ key ∈ l.required, (key, check_ca5e1d356da0_9.expense) ∈ l.records :=
  covered_iff check_ca5e1d356da0_9 l
example : tests check_ca5e1d356da0_9 =
    [true, false, false, false, false, false, false, false, false, true] := by rfl

end LocalLaw.Supplement
