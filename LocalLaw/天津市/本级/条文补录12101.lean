import LocalLaw.BudgetEntries

/- 只核对所引经费是否在对应的每份预算中列明。先在外部核对单位、年份、地区、层级和经费项目，
按同一口径给每份预算唯一编号。前段用作经费项目与前提的定位键。“各级”须列出所有适用层级。
记录不足时不确认。预算列入、实际拨款、经费用途及是否足额分别核实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BudgetEntries

/- 《天津市推进北方国际航运枢纽建设条例》
https://flk.npc.gov.cn/detail?id=ff8081817b149f83017b2a32be6f24a5
原文节选
第六条（节选）　本市设立支持天津港建设一流港口专项资金，纳入财政预算，为天津北方国际航运枢纽建设提供资金扶持。
明示预算列入核对
-/
def check_72f30b0c0fa3_6 : Rule :=
  ⟨"本市设立支持天津港建设一流港口专项资金，", "财政预算", .named⟩
theorem rule_72f30b0c0fa3_6 (l : Ledger) :
    covered check_72f30b0c0fa3_6 l = true ↔ l.applies check_72f30b0c0fa3_6.expense = true ∧
      l.identified check_72f30b0c0fa3_6.budget .named = true ∧ l.listComplete = true ∧ l.required ≠ [] ∧
      ∀ key ∈ l.required, (key, check_72f30b0c0fa3_6.expense) ∈ l.records :=
  covered_iff check_72f30b0c0fa3_6 l
example : tests check_72f30b0c0fa3_6 =
    [true, false, false, false, false, false, false, false, false, true] := by rfl

end LocalLaw.Supplement
