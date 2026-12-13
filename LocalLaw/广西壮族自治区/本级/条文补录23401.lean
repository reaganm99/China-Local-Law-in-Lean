import LocalLaw.BudgetEntries

/- 只核对所引经费是否在对应的每份预算中列明。先在外部核对单位、年份、地区、层级和经费项目，
按同一口径给每份预算唯一编号。前段用作经费项目与前提的定位键。“各级”须列出所有适用层级。
记录不足时不确认。预算列入、实际拨款、经费用途及是否足额分别核实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BudgetEntries

/- 《广西壮族自治区人民代表大会代表视察办法》
https://flk.npc.gov.cn/detail?id=ff808181927f093101943ec60e8d5b0d
原文节选
第十五条（节选）　代表视察活动经费列入自治区本级预算。
指定经费与列支范围之本级或同级预算列入核对
-/
def check_617d30719cef_15 : Rule :=
  ⟨"代表视察活动经费", "自治区本级预算", .local⟩
theorem rule_617d30719cef_15 (l : Ledger) :
    covered check_617d30719cef_15 l = true ↔ l.applies check_617d30719cef_15.expense = true ∧
      l.identified check_617d30719cef_15.budget .local = true ∧ l.listComplete = true ∧ l.required ≠ [] ∧
      ∀ key ∈ l.required, (key, check_617d30719cef_15.expense) ∈ l.records :=
  covered_iff check_617d30719cef_15 l
example : tests check_617d30719cef_15 =
    [true, false, false, false, false, false, false, false, false, true] := by rfl

/- 《广西壮族自治区各级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb5f6375f33ad
原文节选
第五条（节选）　各级人民代表大会的选举经费，列入财政预算，由国库开支。
指定经费与列支范围之明示预算列入核对
-/
def check_d618a471594d_5 : Rule :=
  ⟨"各级人民代表大会的选举经费，", "财政预算", .named⟩
theorem rule_d618a471594d_5 (l : Ledger) :
    covered check_d618a471594d_5 l = true ↔ l.applies check_d618a471594d_5.expense = true ∧
      l.identified check_d618a471594d_5.budget .named = true ∧ l.listComplete = true ∧ l.required ≠ [] ∧
      ∀ key ∈ l.required, (key, check_d618a471594d_5.expense) ∈ l.records :=
  covered_iff check_d618a471594d_5 l
example : tests check_d618a471594d_5 =
    [true, false, false, false, false, false, false, false, false, true] := by rfl

end LocalLaw.Supplement
