import LocalLaw.BudgetEntries

/- 只核对所引经费是否在对应的每份预算中列明。先在外部核对单位、年份、地区、层级和经费项目，
按同一口径给每份预算唯一编号。前段用作经费项目与前提的定位键。“各级”须列出所有适用层级。
记录不足时不确认。预算列入、实际拨款、经费用途及是否足额分别核实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BudgetEntries

/- 《海南省县乡两级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d4d8020285d9b
原文节选
第五条（节选）　县乡两级人民代表大会选举经费，列入财政预算，由国库开支。
指定经费与列支范围之明示预算列入核对
-/
def check_0c99e12c1a6d_5 : Rule :=
  ⟨"县乡两级人民代表大会选举经费，", "财政预算", .named⟩
theorem rule_0c99e12c1a6d_5 (l : Ledger) :
    covered check_0c99e12c1a6d_5 l = true ↔ l.applies check_0c99e12c1a6d_5.expense = true ∧
      l.identified check_0c99e12c1a6d_5.budget .named = true ∧ l.listComplete = true ∧ l.required ≠ [] ∧
      ∀ key ∈ l.required, (key, check_0c99e12c1a6d_5.expense) ∈ l.records :=
  covered_iff check_0c99e12c1a6d_5 l
example : tests check_0c99e12c1a6d_5 =
    [true, false, false, false, false, false, false, false, false, true] := by rfl

end LocalLaw.Supplement
