import LocalLaw.BudgetEntries

/- 只核对所引经费是否在对应的每份预算中列明。先在外部核对单位、年份、地区、层级和经费项目，
按同一口径给每份预算唯一编号。前段用作经费项目与前提的定位键。“各级”须列出所有适用层级。
记录不足时不确认。预算列入、实际拨款、经费用途及是否足额分别核实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BudgetEntries

/- 《湖南省县级以下人民代表大会代表直接选举细则》
https://flk.npc.gov.cn/detail?id=ff8081817bc2fb63017bc30fc8fa00a2
原文节选
第五条（节选）　县级以下人民代表大会代表的选举经费，列入财政预算，由国库开支。
指定经费与列支范围之明示预算列入核对
-/
def check_27397d0c188a_5 : Rule :=
  ⟨"县级以下人民代表大会代表的选举经费，", "财政预算", .named⟩
theorem rule_27397d0c188a_5 (l : Ledger) :
    covered check_27397d0c188a_5 l = true ↔ l.applies check_27397d0c188a_5.expense = true ∧
      l.identified check_27397d0c188a_5.budget .named = true ∧ l.listComplete = true ∧ l.required ≠ [] ∧
      ∀ key ∈ l.required, (key, check_27397d0c188a_5.expense) ∈ l.records :=
  covered_iff check_27397d0c188a_5 l
example : tests check_27397d0c188a_5 =
    [true, false, false, false, false, false, false, false, false, true] := by rfl

/- 《湖南省实施《中华人民共和国就业促进法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817bc08c03017bc2e5e4f700c3
原文节选
第二十三条（节选）　各级公共就业服务机构的公共就业服务经费纳入同级财政预算；
指定经费与列支范围之本级或同级预算列入核对
-/
def check_af64e3cfc67c_23 : Rule :=
  ⟨"各级公共就业服务机构的公共就业服务经费", "同级财政预算", .local⟩
theorem rule_af64e3cfc67c_23 (l : Ledger) :
    covered check_af64e3cfc67c_23 l = true ↔ l.applies check_af64e3cfc67c_23.expense = true ∧
      l.identified check_af64e3cfc67c_23.budget .local = true ∧ l.listComplete = true ∧ l.required ≠ [] ∧
      ∀ key ∈ l.required, (key, check_af64e3cfc67c_23.expense) ∈ l.records :=
  covered_iff check_af64e3cfc67c_23 l
example : tests check_af64e3cfc67c_23 =
    [true, false, false, false, false, false, false, false, false, true] := by rfl

end LocalLaw.Supplement
