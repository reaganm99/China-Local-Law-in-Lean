import LocalLaw.BudgetEntries

/- 只核对所引经费是否在对应的每份预算中列明。先在外部核对单位、年份、地区、层级和经费项目，
按同一口径给每份预算唯一编号。前段用作经费项目与前提的定位键。“各级”须列出所有适用层级。
记录不足时不确认。预算列入、实际拨款、经费用途及是否足额分别核实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BudgetEntries

/- 《四川省《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》实施办法》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fd8a122c4f8d
原文节选
第八条（节选）　地方各级人民代表大会的选举经费，列入地方财政预算，由国库开支。
指定经费与列支范围之明示预算列入核对
-/
def check_9dd5f7b353fc_8 : Rule :=
  ⟨"地方各级人民代表大会的选举经费，", "地方财政预算", .named⟩
theorem rule_9dd5f7b353fc_8 (l : Ledger) :
    covered check_9dd5f7b353fc_8 l = true ↔ l.applies check_9dd5f7b353fc_8.expense = true ∧
      l.identified check_9dd5f7b353fc_8.budget .named = true ∧ l.listComplete = true ∧ l.required ≠ [] ∧
      ∀ key ∈ l.required, (key, check_9dd5f7b353fc_8.expense) ∈ l.records :=
  covered_iff check_9dd5f7b353fc_8 l
example : tests check_9dd5f7b353fc_8 =
    [true, false, false, false, false, false, false, false, false, true] := by rfl

/- 《四川省失业保险条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128252cf96785
原文节选
第六条（节选）　失业保险经办机构所需人员经费和业务经费列入财政预算，由财政拨付。
指定经费与列支范围之明示预算列入核对
-/
def check_de1a15ab58c6_6 : Rule :=
  ⟨"失业保险经办机构所需人员经费和业务经费", "财政预算", .named⟩
theorem rule_de1a15ab58c6_6 (l : Ledger) :
    covered check_de1a15ab58c6_6 l = true ↔ l.applies check_de1a15ab58c6_6.expense = true ∧
      l.identified check_de1a15ab58c6_6.budget .named = true ∧ l.listComplete = true ∧ l.required ≠ [] ∧
      ∀ key ∈ l.required, (key, check_de1a15ab58c6_6.expense) ∈ l.records :=
  covered_iff check_de1a15ab58c6_6 l
example : tests check_de1a15ab58c6_6 =
    [true, false, false, false, false, false, false, false, false, true] := by rfl

end LocalLaw.Supplement
