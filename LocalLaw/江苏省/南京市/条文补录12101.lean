import LocalLaw.BudgetEntries

/- 只核对所引经费是否在对应的每份预算中列明。先在外部核对单位、年份、地区、层级和经费项目，
按同一口径给每份预算唯一编号。前段用作经费项目与前提的定位键。“各级”须列出所有适用层级。
记录不足时不确认。预算列入、实际拨款、经费用途及是否足额分别核实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BudgetEntries

/- 《南京市未成年人保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cb6a4c0bc0
原文节选
第九条（节选）　市、区未成年人保护委员会办公室设在同级民政行政主管部门，负责未成年人保护委员会的日常工作，工作经费列入同级财政预算。
本级或同级预算列入核对
-/
def check_5e2eff7eb2ce_9 : Rule :=
  ⟨"市、区未成年人保护委员会办公室设在同级民政行政主管部门，负责未成年人保护委员会的日常工作，工作经费", "同级财政预算", .local⟩
theorem rule_5e2eff7eb2ce_9 (l : Ledger) :
    covered check_5e2eff7eb2ce_9 l = true ↔ l.applies check_5e2eff7eb2ce_9.expense = true ∧
      l.identified check_5e2eff7eb2ce_9.budget .local = true ∧ l.listComplete = true ∧ l.required ≠ [] ∧
      ∀ key ∈ l.required, (key, check_5e2eff7eb2ce_9.expense) ∈ l.records :=
  covered_iff check_5e2eff7eb2ce_9 l
example : tests check_5e2eff7eb2ce_9 =
    [true, false, false, false, false, false, false, false, false, true] := by rfl

end LocalLaw.Supplement
