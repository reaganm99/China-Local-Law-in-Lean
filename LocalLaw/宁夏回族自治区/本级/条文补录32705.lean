import LocalLaw.BudgetEntries

/- 只核对所引经费是否在对应的每份预算中列明。先在外部核对单位、年份、地区、层级和经费项目，
按同一口径给每份预算唯一编号。前段用作经费项目与前提的定位键。“各级”须列出所有适用层级。
记录不足时不确认。预算列入、实际拨款、经费用途及是否足额分别核实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BudgetEntries

/- 《宁夏回族自治区乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818225750b0182a092458479e0
原文节选
第四十四条（节选）　乡、镇人民代表大会主席团的行政经费，代表活动经费，列入本级财政预算。
指定经费与列支范围之本级或同级预算列入核对
-/
def check_2cc02d9c2927_44 : Rule :=
  ⟨"乡、镇人民代表大会主席团的行政经费，代表活动经费，", "本级财政预算", .local⟩
theorem rule_2cc02d9c2927_44 (l : Ledger) :
    covered check_2cc02d9c2927_44 l = true ↔ l.applies check_2cc02d9c2927_44.expense = true ∧
      l.identified check_2cc02d9c2927_44.budget .local = true ∧ l.listComplete = true ∧ l.required ≠ [] ∧
      ∀ key ∈ l.required, (key, check_2cc02d9c2927_44.expense) ∈ l.records :=
  covered_iff check_2cc02d9c2927_44 l
example : tests check_2cc02d9c2927_44 =
    [true, false, false, false, false, false, false, false, false, true] := by rfl

end LocalLaw.Supplement
