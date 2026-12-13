import LocalLaw.BudgetEntries

/- 只核对所引经费是否在对应的每份预算中列明。先在外部核对单位、年份、地区、层级和经费项目，
按同一口径给每份预算唯一编号。前段用作经费项目与前提的定位键。“各级”须列出所有适用层级。
记录不足时不确认。预算列入、实际拨款、经费用途及是否足额分别核实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BudgetEntries

/- 《黑龙江省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280c77014cf2
原文节选
第三条（节选）　乡镇人民代表大会及其主席团所需经费，列入财政预算。
明示预算列入核对
-/
def check_a5e50f10c443_3 : Rule :=
  ⟨"乡镇人民代表大会及其主席团所需经费，", "财政预算", .named⟩
theorem rule_a5e50f10c443_3 (l : Ledger) :
    covered check_a5e50f10c443_3 l = true ↔ l.applies check_a5e50f10c443_3.expense = true ∧
      l.identified check_a5e50f10c443_3.budget .named = true ∧ l.listComplete = true ∧ l.required ≠ [] ∧
      ∀ key ∈ l.required, (key, check_a5e50f10c443_3.expense) ∈ l.records :=
  covered_iff check_a5e50f10c443_3 l
example : tests check_a5e50f10c443_3 =
    [true, false, false, false, false, false, false, false, false, true] := by rfl

/- 《黑龙江省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280c77014cf2
原文节选
第二十九条（节选）　乡镇人民代表大会代表活动经费列入本级财政预算，专款专用。
本级或同级预算列入核对
-/
def check_a5e50f10c443_29 : Rule :=
  ⟨"乡镇人民代表大会代表活动经费", "本级财政预算", .local⟩
theorem rule_a5e50f10c443_29 (l : Ledger) :
    covered check_a5e50f10c443_29 l = true ↔ l.applies check_a5e50f10c443_29.expense = true ∧
      l.identified check_a5e50f10c443_29.budget .local = true ∧ l.listComplete = true ∧ l.required ≠ [] ∧
      ∀ key ∈ l.required, (key, check_a5e50f10c443_29.expense) ∈ l.records :=
  covered_iff check_a5e50f10c443_29 l
example : tests check_a5e50f10c443_29 =
    [true, false, false, false, false, false, false, false, false, true] := by rfl

/- 《黑龙江省城市清除冰雪条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb6ee53f0dab
原文节选
第五条（节选）　由城市人民政府承担的清除冰雪经费应当列入同级财政预算。
本级或同级预算列入核对
-/
def check_b7c3712e1ee0_5 : Rule :=
  ⟨"由城市人民政府承担的清除冰雪经费应当", "同级财政预算", .local⟩
theorem rule_b7c3712e1ee0_5 (l : Ledger) :
    covered check_b7c3712e1ee0_5 l = true ↔ l.applies check_b7c3712e1ee0_5.expense = true ∧
      l.identified check_b7c3712e1ee0_5.budget .local = true ∧ l.listComplete = true ∧ l.required ≠ [] ∧
      ∀ key ∈ l.required, (key, check_b7c3712e1ee0_5.expense) ∈ l.records :=
  covered_iff check_b7c3712e1ee0_5 l
example : tests check_b7c3712e1ee0_5 =
    [true, false, false, false, false, false, false, false, false, true] := by rfl

end LocalLaw.Supplement
