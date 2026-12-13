import LocalLaw.BudgetEntries

/- 只核对所引经费是否在对应的每份预算中列明。先在外部核对单位、年份、地区、层级和经费项目，
按同一口径给每份预算唯一编号。前段用作经费项目与前提的定位键。“各级”须列出所有适用层级。
记录不足时不确认。预算列入、实际拨款、经费用途及是否足额分别核实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BudgetEntries

/- 《陕西省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12c6b4019f26d4ae386585
原文节选
第四条（节选）　乡镇人民代表大会及其主席团的工作经费和代表活动经费，列入本级财政预算。
本级或同级预算列入核对
-/
def check_3a51a5bc3d4f_4 : Rule :=
  ⟨"乡镇人民代表大会及其主席团的工作经费和代表活动经费，", "本级财政预算", .local⟩
theorem rule_3a51a5bc3d4f_4 (l : Ledger) :
    covered check_3a51a5bc3d4f_4 l = true ↔ l.applies check_3a51a5bc3d4f_4.expense = true ∧
      l.identified check_3a51a5bc3d4f_4.budget .local = true ∧ l.listComplete = true ∧ l.required ≠ [] ∧
      ∀ key ∈ l.required, (key, check_3a51a5bc3d4f_4.expense) ∈ l.records :=
  covered_iff check_3a51a5bc3d4f_4 l
example : tests check_3a51a5bc3d4f_4 =
    [true, false, false, false, false, false, false, false, false, true] := by rfl

/- 《陕西省城市市容环境卫生条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284625d8054f
原文节选
第六十二条（节选）　市容环境卫生行政执法所需经费纳入本级财政预算。
本级或同级预算列入核对
-/
def check_2e08932e9c88_62 : Rule :=
  ⟨"市容环境卫生行政执法所需经费", "本级财政预算", .local⟩
theorem rule_2e08932e9c88_62 (l : Ledger) :
    covered check_2e08932e9c88_62 l = true ↔ l.applies check_2e08932e9c88_62.expense = true ∧
      l.identified check_2e08932e9c88_62.budget .local = true ∧ l.listComplete = true ∧ l.required ≠ [] ∧
      ∀ key ∈ l.required, (key, check_2e08932e9c88_62.expense) ∈ l.records :=
  covered_iff check_2e08932e9c88_62 l
example : tests check_2e08932e9c88_62 =
    [true, false, false, false, false, false, false, false, false, true] := by rfl

end LocalLaw.Supplement
