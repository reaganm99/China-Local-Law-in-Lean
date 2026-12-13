import LocalLaw.BudgetEntries

/- 只核对所引经费是否在对应的每份预算中列明。先在外部核对单位、年份、地区、层级和经费项目，
按同一口径给每份预算唯一编号。前段用作经费项目与前提的定位键。“各级”须列出所有适用层级。
记录不足时不确认。预算列入、实际拨款、经费用途及是否足额分别核实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BudgetEntries

/- 《内蒙古自治区高速公路条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a1c934db3275
原文节选
第五条（节选）　盟行政公署、设区的市以上人民政府交通运输主管部门行使高速公路行政管理职能所需经费纳入本级财政预算。
本级或同级预算列入核对
-/
def check_3e52f676acb8_5 : Rule :=
  ⟨"盟行政公署、设区的市以上人民政府交通运输主管部门行使高速公路行政管理职能所需经费", "本级财政预算", .local⟩
theorem rule_3e52f676acb8_5 (l : Ledger) :
    covered check_3e52f676acb8_5 l = true ↔ l.applies check_3e52f676acb8_5.expense = true ∧
      l.identified check_3e52f676acb8_5.budget .local = true ∧ l.listComplete = true ∧ l.required ≠ [] ∧
      ∀ key ∈ l.required, (key, check_3e52f676acb8_5.expense) ∈ l.records :=
  covered_iff check_3e52f676acb8_5 l
example : tests check_3e52f676acb8_5 =
    [true, false, false, false, false, false, false, false, false, true] := by rfl

end LocalLaw.Supplement
