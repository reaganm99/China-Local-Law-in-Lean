import LocalLaw.BudgetEntries

/- 只核对所引经费是否在对应的每份预算中列明。先在外部核对单位、年份、地区、层级和经费项目，
按同一口径给每份预算唯一编号。前段用作经费项目与前提的定位键。“各级”须列出所有适用层级。
记录不足时不确认。预算列入、实际拨款、经费用途及是否足额分别核实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BudgetEntries

/- 《青海省实施《中华人民共和国野生动物保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128653b43241f
原文节选
第七条（节选）　保护野生动物所需经费纳入同级人民政府财政预算。
指定经费与列支范围之本级或同级预算列入核对
-/
def check_af9bf155eacf_7 : Rule :=
  ⟨"保护野生动物所需经费", "同级人民政府财政预算", .local⟩
theorem rule_af9bf155eacf_7 (l : Ledger) :
    covered check_af9bf155eacf_7 l = true ↔ l.applies check_af9bf155eacf_7.expense = true ∧
      l.identified check_af9bf155eacf_7.budget .local = true ∧ l.listComplete = true ∧ l.required ≠ [] ∧
      ∀ key ∈ l.required, (key, check_af9bf155eacf_7.expense) ∈ l.records :=
  covered_iff check_af9bf155eacf_7 l
example : tests check_af9bf155eacf_7 =
    [true, false, false, false, false, false, false, false, false, true] := by rfl

end LocalLaw.Supplement
