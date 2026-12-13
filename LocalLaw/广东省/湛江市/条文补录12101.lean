import LocalLaw.BudgetEntries

/- 只核对所引经费是否在对应的每份预算中列明。先在外部核对单位、年份、地区、层级和经费项目，
按同一口径给每份预算唯一编号。前段用作经费项目与前提的定位键。“各级”须列出所有适用层级。
记录不足时不确认。预算列入、实际拨款、经费用途及是否足额分别核实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BudgetEntries

/- 《湛江市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193044f014f0d2a
原文节选
第十条（节选）　立法经费纳入本级财政预算予以保障。
本级或同级预算列入核对
-/
def check_8f14e4ea4198_10 : Rule :=
  ⟨"立法经费", "本级财政预算", .local⟩
theorem rule_8f14e4ea4198_10 (l : Ledger) :
    covered check_8f14e4ea4198_10 l = true ↔ l.applies check_8f14e4ea4198_10.expense = true ∧
      l.identified check_8f14e4ea4198_10.budget .local = true ∧ l.listComplete = true ∧ l.required ≠ [] ∧
      ∀ key ∈ l.required, (key, check_8f14e4ea4198_10.expense) ∈ l.records :=
  covered_iff check_8f14e4ea4198_10 l
example : tests check_8f14e4ea4198_10 =
    [true, false, false, false, false, false, false, false, false, true] := by rfl

end LocalLaw.Supplement
