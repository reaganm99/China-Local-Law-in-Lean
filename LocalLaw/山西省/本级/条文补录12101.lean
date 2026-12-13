import LocalLaw.BudgetEntries

/- 只核对所引经费是否在对应的每份预算中列明。先在外部核对单位、年份、地区、层级和经费项目，
按同一口径给每份预算唯一编号。前段用作经费项目与前提的定位键。“各级”须列出所有适用层级。
记录不足时不确认。预算列入、实际拨款、经费用途及是否足额分别核实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BudgetEntries

/- 《山西省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941a9e20c973ff
原文节选
第三条（节选）　乡镇人民代表大会及其主席团的工作经费、代表的活动经费列入本级财政预算，专款专用。
本级或同级预算列入核对
-/
def check_adb3eff7335a_3 : Rule :=
  ⟨"乡镇人民代表大会及其主席团的工作经费、代表的活动经费", "本级财政预算", .local⟩
theorem rule_adb3eff7335a_3 (l : Ledger) :
    covered check_adb3eff7335a_3 l = true ↔ l.applies check_adb3eff7335a_3.expense = true ∧
      l.identified check_adb3eff7335a_3.budget .local = true ∧ l.listComplete = true ∧ l.required ≠ [] ∧
      ∀ key ∈ l.required, (key, check_adb3eff7335a_3.expense) ∈ l.records :=
  covered_iff check_adb3eff7335a_3 l
example : tests check_adb3eff7335a_3 =
    [true, false, false, false, false, false, false, false, false, true] := by rfl

/- 《山西省企业投资项目承诺制规定》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172b6f2f8bb011f
原文节选
第二十三条（节选）　县级以上人民政府有关部门办理政府统一服务事项所需费用纳入同级财政预算。
本级或同级预算列入核对
-/
def check_b55ef44ffe1b_23 : Rule :=
  ⟨"县级以上人民政府有关部门办理政府统一服务事项所需费用", "同级财政预算", .local⟩
theorem rule_b55ef44ffe1b_23 (l : Ledger) :
    covered check_b55ef44ffe1b_23 l = true ↔ l.applies check_b55ef44ffe1b_23.expense = true ∧
      l.identified check_b55ef44ffe1b_23.budget .local = true ∧ l.listComplete = true ∧ l.required ≠ [] ∧
      ∀ key ∈ l.required, (key, check_b55ef44ffe1b_23.expense) ∈ l.records :=
  covered_iff check_b55ef44ffe1b_23 l
example : tests check_b55ef44ffe1b_23 =
    [true, false, false, false, false, false, false, false, false, true] := by rfl

end LocalLaw.Supplement
