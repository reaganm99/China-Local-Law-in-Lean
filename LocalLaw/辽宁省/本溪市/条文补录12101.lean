import LocalLaw.BudgetEntries

/- 只核对所引经费是否在对应的每份预算中列明。先在外部核对单位、年份、地区、层级和经费项目，
按同一口径给每份预算唯一编号。前段用作经费项目与前提的定位键。“各级”须列出所有适用层级。
记录不足时不确认。预算列入、实际拨款、经费用途及是否足额分别核实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BudgetEntries

/- 《本溪市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612803440a44ee
原文节选
第五条（节选）　残疾人事业所需经费列入各级人民政府财政预算。
各级预算列入核对
-/
def check_c08150552c65_5 : Rule :=
  ⟨"残疾人事业所需经费", "各级人民政府财政预算", .levels⟩
theorem rule_c08150552c65_5 (l : Ledger) :
    covered check_c08150552c65_5 l = true ↔ l.applies check_c08150552c65_5.expense = true ∧
      l.identified check_c08150552c65_5.budget .levels = true ∧ l.listComplete = true ∧ l.required ≠ [] ∧
      ∀ key ∈ l.required, (key, check_c08150552c65_5.expense) ∈ l.records :=
  covered_iff check_c08150552c65_5 l
example : tests check_c08150552c65_5 =
    [true, false, false, false, false, false, false, false, false, true] := by rfl

/- 《本溪市生态立市条例》
https://flk.npc.gov.cn/detail?id=ff80808171ba0ccc0171c8d9b7590e07
原文节选
第五十二条（节选）　建立健全生态立市资金保障机制，将生态立市建设所需经费纳入同级财政预算。
本级或同级预算列入核对
-/
def check_bc8565d3c73d_52 : Rule :=
  ⟨"建立健全生态立市资金保障机制，将生态立市建设所需经费", "同级财政预算", .local⟩
theorem rule_bc8565d3c73d_52 (l : Ledger) :
    covered check_bc8565d3c73d_52 l = true ↔ l.applies check_bc8565d3c73d_52.expense = true ∧
      l.identified check_bc8565d3c73d_52.budget .local = true ∧ l.listComplete = true ∧ l.required ≠ [] ∧
      ∀ key ∈ l.required, (key, check_bc8565d3c73d_52.expense) ∈ l.records :=
  covered_iff check_bc8565d3c73d_52 l
example : tests check_bc8565d3c73d_52 =
    [true, false, false, false, false, false, false, false, false, true] := by rfl

end LocalLaw.Supplement
