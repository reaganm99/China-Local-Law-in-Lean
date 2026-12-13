import LocalLaw.BudgetEntries

/- 只核对所引经费是否在对应的每份预算中列明。先在外部核对单位、年份、地区、层级和经费项目，
按同一口径给每份预算唯一编号。前段用作经费项目与前提的定位键。“各级”须列出所有适用层级。
记录不足时不确认。预算列入、实际拨款、经费用途及是否足额分别核实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BudgetEntries

/- 《连云港市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f61d209345a2b
原文节选
第十二条（节选）　立法经费列入市本级预算。
指定经费与列支范围之本级或同级预算列入核对
-/
def check_f3d48d5c2350_12 : Rule :=
  ⟨"立法经费", "市本级预算", .local⟩
theorem rule_f3d48d5c2350_12 (l : Ledger) :
    covered check_f3d48d5c2350_12 l = true ↔ l.applies check_f3d48d5c2350_12.expense = true ∧
      l.identified check_f3d48d5c2350_12.budget .local = true ∧ l.listComplete = true ∧ l.required ≠ [] ∧
      ∀ key ∈ l.required, (key, check_f3d48d5c2350_12.expense) ∈ l.records :=
  covered_iff check_f3d48d5c2350_12 l
example : tests check_f3d48d5c2350_12 =
    [true, false, false, false, false, false, false, false, false, true] := by rfl

end LocalLaw.Supplement
