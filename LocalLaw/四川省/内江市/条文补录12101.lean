import LocalLaw.BudgetEntries

/- 只核对所引经费是否在对应的每份预算中列明。先在外部核对单位、年份、地区、层级和经费项目，
按同一口径给每份预算唯一编号。前段用作经费项目与前提的定位键。“各级”须列出所有适用层级。
记录不足时不确认。预算列入、实际拨款、经费用途及是否足额分别核实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BudgetEntries

/- 《内江市甜城湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0429757a4551d
原文节选
第六条（节选）　市、区人民政府将甜城湖保护和管理经费列入本级预算。
本级或同级预算列入核对
-/
def check_5df02355e17d_6 : Rule :=
  ⟨"市、区人民政府将甜城湖保护和管理经费", "本级预算", .local⟩
theorem rule_5df02355e17d_6 (l : Ledger) :
    covered check_5df02355e17d_6 l = true ↔ l.applies check_5df02355e17d_6.expense = true ∧
      l.identified check_5df02355e17d_6.budget .local = true ∧ l.listComplete = true ∧ l.required ≠ [] ∧
      ∀ key ∈ l.required, (key, check_5df02355e17d_6.expense) ∈ l.records :=
  covered_iff check_5df02355e17d_6 l
example : tests check_5df02355e17d_6 =
    [true, false, false, false, false, false, false, false, false, true] := by rfl

/- 《内江市违法建设治理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176929b609e2209
原文节选
第五条（节选）　违法建设治理工作经费纳入本级政府财政预算。
本级或同级预算列入核对
-/
def check_ba3efecb2ba9_5 : Rule :=
  ⟨"违法建设治理工作经费", "本级政府财政预算", .local⟩
theorem rule_ba3efecb2ba9_5 (l : Ledger) :
    covered check_ba3efecb2ba9_5 l = true ↔ l.applies check_ba3efecb2ba9_5.expense = true ∧
      l.identified check_ba3efecb2ba9_5.budget .local = true ∧ l.listComplete = true ∧ l.required ≠ [] ∧
      ∀ key ∈ l.required, (key, check_ba3efecb2ba9_5.expense) ∈ l.records :=
  covered_iff check_ba3efecb2ba9_5 l
example : tests check_ba3efecb2ba9_5 =
    [true, false, false, false, false, false, false, false, false, true] := by rfl

end LocalLaw.Supplement
