import LocalLaw.BudgetEntries

/- 只核对所引经费是否在对应的每份预算中列明。先在外部核对单位、年份、地区、层级和经费项目，
按同一口径给每份预算唯一编号。前段用作经费项目与前提的定位键。“各级”须列出所有适用层级。
记录不足时不确认。预算列入、实际拨款、经费用途及是否足额分别核实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BudgetEntries

/- 《云南省县乡两级人民代表大会代表选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a66920eec391d
原文节选
第七条（节选）　县乡两级人大代表的选举经费列入县级财政预算，由县级财政开支，省、州（市）级财政给予补助。
指定经费与列支范围之明示预算列入核对
-/
def check_dbd3652ddcc7_7 : Rule :=
  ⟨"县乡两级人大代表的选举经费", "县级财政预算", .named⟩
theorem rule_dbd3652ddcc7_7 (l : Ledger) :
    covered check_dbd3652ddcc7_7 l = true ↔ l.applies check_dbd3652ddcc7_7.expense = true ∧
      l.identified check_dbd3652ddcc7_7.budget .named = true ∧ l.listComplete = true ∧ l.required ≠ [] ∧
      ∀ key ∈ l.required, (key, check_dbd3652ddcc7_7.expense) ∈ l.records :=
  covered_iff check_dbd3652ddcc7_7 l
example : tests check_dbd3652ddcc7_7 =
    [true, false, false, false, false, false, false, false, false, true] := by rfl

/- 《云南省工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dc9fc81b69
原文节选
第三十条（节选）　工会劳动法律监督员履行职责所需经费依法纳入本级工会预算。
指定经费与列支范围之本级或同级预算列入核对
-/
def check_b1b055269ebd_30 : Rule :=
  ⟨"工会劳动法律监督员履行职责所需经费依法", "本级工会预算", .local⟩
theorem rule_b1b055269ebd_30 (l : Ledger) :
    covered check_b1b055269ebd_30 l = true ↔ l.applies check_b1b055269ebd_30.expense = true ∧
      l.identified check_b1b055269ebd_30.budget .local = true ∧ l.listComplete = true ∧ l.required ≠ [] ∧
      ∀ key ∈ l.required, (key, check_b1b055269ebd_30.expense) ∈ l.records :=
  covered_iff check_b1b055269ebd_30 l
example : tests check_b1b055269ebd_30 =
    [true, false, false, false, false, false, false, false, false, true] := by rfl

end LocalLaw.Supplement
