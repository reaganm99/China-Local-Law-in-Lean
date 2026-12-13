import LocalLaw.BudgetEntries

/- 只核对所引经费是否在对应的每份预算中列明。先在外部核对单位、年份、地区、层级和经费项目，
按同一口径给每份预算唯一编号。前段用作经费项目与前提的定位键。“各级”须列出所有适用层级。
记录不足时不确认。预算列入、实际拨款、经费用途及是否足额分别核实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BudgetEntries

/- 《江西省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f6018369ab06791091
原文节选
第三十条（节选）　乡镇人民代表大会及其主席团所需经费，列入乡镇预算。
指定经费与列支范围之明示预算列入核对
-/
def check_7056a9596333_30 : Rule :=
  ⟨"乡镇人民代表大会及其主席团所需经费，", "乡镇预算", .named⟩
theorem rule_7056a9596333_30 (l : Ledger) :
    covered check_7056a9596333_30 l = true ↔ l.applies check_7056a9596333_30.expense = true ∧
      l.identified check_7056a9596333_30.budget .named = true ∧ l.listComplete = true ∧ l.required ≠ [] ∧
      ∀ key ∈ l.required, (key, check_7056a9596333_30.expense) ∈ l.records :=
  covered_iff check_7056a9596333_30 l
example : tests check_7056a9596333_30 =
    [true, false, false, false, false, false, false, false, false, true] := by rfl

/- 《江西省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285fef6c1f17
原文节选
第二十九条（节选）　代表的活动经费，列入本级财政预算，专款专用，并随着财政收入的增长逐步增加。
指定经费与列支范围之本级或同级预算列入核对
-/
def check_edbfb52739d6_29 : Rule :=
  ⟨"代表的活动经费，", "本级财政预算", .local⟩
theorem rule_edbfb52739d6_29 (l : Ledger) :
    covered check_edbfb52739d6_29 l = true ↔ l.applies check_edbfb52739d6_29.expense = true ∧
      l.identified check_edbfb52739d6_29.budget .local = true ∧ l.listComplete = true ∧ l.required ≠ [] ∧
      ∀ key ∈ l.required, (key, check_edbfb52739d6_29.expense) ∈ l.records :=
  covered_iff check_edbfb52739d6_29 l
example : tests check_edbfb52739d6_29 =
    [true, false, false, false, false, false, false, false, false, true] := by rfl

end LocalLaw.Supplement
