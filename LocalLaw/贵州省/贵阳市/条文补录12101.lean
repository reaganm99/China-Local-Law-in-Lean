import LocalLaw.BudgetEntries

/- 只核对所引经费是否在对应的每份预算中列明。先在外部核对单位、年份、地区、层级和经费项目，
按同一口径给每份预算唯一编号。前段用作经费项目与前提的定位键。“各级”须列出所有适用层级。
记录不足时不确认。预算列入、实际拨款、经费用途及是否足额分别核实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BudgetEntries

/- 《贵阳市劳动保障监察条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183c9d277db766c
原文节选
第六条（节选）　劳动保障监察所需经费列入同级财政预算。
本级或同级预算列入核对
-/
def check_5978dd261ea6_6 : Rule :=
  ⟨"劳动保障监察所需经费", "同级财政预算", .local⟩
theorem rule_5978dd261ea6_6 (l : Ledger) :
    covered check_5978dd261ea6_6 l = true ↔ l.applies check_5978dd261ea6_6.expense = true ∧
      l.identified check_5978dd261ea6_6.budget .local = true ∧ l.listComplete = true ∧ l.required ≠ [] ∧
      ∀ key ∈ l.required, (key, check_5978dd261ea6_6.expense) ∈ l.records :=
  covered_iff check_5978dd261ea6_6 l
example : tests check_5978dd261ea6_6 =
    [true, false, false, false, false, false, false, false, false, true] := by rfl

/- 《贵阳市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967b36f2891279
原文节选
第五条（节选）　立法经费列入本级财政预算。
本级或同级预算列入核对
-/
def check_01f462d4213f_5 : Rule :=
  ⟨"立法经费", "本级财政预算", .local⟩
theorem rule_01f462d4213f_5 (l : Ledger) :
    covered check_01f462d4213f_5 l = true ↔ l.applies check_01f462d4213f_5.expense = true ∧
      l.identified check_01f462d4213f_5.budget .local = true ∧ l.listComplete = true ∧ l.required ≠ [] ∧
      ∀ key ∈ l.required, (key, check_01f462d4213f_5.expense) ∈ l.records :=
  covered_iff check_01f462d4213f_5 l
example : tests check_01f462d4213f_5 =
    [true, false, false, false, false, false, false, false, false, true] := by rfl

end LocalLaw.Supplement
