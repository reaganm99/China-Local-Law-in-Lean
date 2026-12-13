import LocalLaw.BudgetEntries

/- 只核对所引经费是否在对应的每份预算中列明。先在外部核对单位、年份、地区、层级和经费项目，
按同一口径给每份预算唯一编号。前段用作经费项目与前提的定位键。“各级”须列出所有适用层级。
记录不足时不确认。预算列入、实际拨款、经费用途及是否足额分别核实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BudgetEntries

/- 《辽宁省县乡两级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dd1d3a4494f7e
原文节选
第四条（节选）　选举经费列入本级财政预算，由本级财政开支，不足部分，由上级财政适当补贴。
指定经费与列支范围之本级或同级预算列入核对
-/
def check_d2e74a1f21c2_4 : Rule :=
  ⟨"选举经费", "本级财政预算", .local⟩
theorem rule_d2e74a1f21c2_4 (l : Ledger) :
    covered check_d2e74a1f21c2_4 l = true ↔ l.applies check_d2e74a1f21c2_4.expense = true ∧
      l.identified check_d2e74a1f21c2_4.budget .local = true ∧ l.listComplete = true ∧ l.required ≠ [] ∧
      ∀ key ∈ l.required, (key, check_d2e74a1f21c2_4.expense) ∈ l.records :=
  covered_iff check_d2e74a1f21c2_4 l
example : tests check_d2e74a1f21c2_4 =
    [true, false, false, false, false, false, false, false, false, true] := by rfl

/- 《辽宁省失业保险条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128641e392311
原文节选
第二十八条（节选）　失业保险经办机构所需经费，列入财政预算，由财政拨付。
指定经费与列支范围之明示预算列入核对
-/
def check_3aadb7c6210c_28 : Rule :=
  ⟨"失业保险经办机构所需经费，", "财政预算", .named⟩
theorem rule_3aadb7c6210c_28 (l : Ledger) :
    covered check_3aadb7c6210c_28 l = true ↔ l.applies check_3aadb7c6210c_28.expense = true ∧
      l.identified check_3aadb7c6210c_28.budget .named = true ∧ l.listComplete = true ∧ l.required ≠ [] ∧
      ∀ key ∈ l.required, (key, check_3aadb7c6210c_28.expense) ∈ l.records :=
  covered_iff check_3aadb7c6210c_28 l
example : tests check_3aadb7c6210c_28 =
    [true, false, false, false, false, false, false, false, false, true] := by rfl

/- 《辽宁省畜禽产品质量安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e2a97d219d
原文节选
第四条（节选）　畜禽产品质量安全监督检查、抽样检验、风险监测、宣传教育、能力建设等经费纳入本级财政预算。
指定经费与列支范围之本级或同级预算列入核对
-/
def check_95a90ad40c50_4 : Rule :=
  ⟨"畜禽产品质量安全监督检查、抽样检验、风险监测、宣传教育、能力建设等经费", "本级财政预算", .local⟩
theorem rule_95a90ad40c50_4 (l : Ledger) :
    covered check_95a90ad40c50_4 l = true ↔ l.applies check_95a90ad40c50_4.expense = true ∧
      l.identified check_95a90ad40c50_4.budget .local = true ∧ l.listComplete = true ∧ l.required ≠ [] ∧
      ∀ key ∈ l.required, (key, check_95a90ad40c50_4.expense) ∈ l.records :=
  covered_iff check_95a90ad40c50_4 l
example : tests check_95a90ad40c50_4 =
    [true, false, false, false, false, false, false, false, false, true] := by rfl

end LocalLaw.Supplement
