import LocalLaw.BudgetEntries

/- 只核对所引经费是否在对应的每份预算中列明。先在外部核对单位、年份、地区、层级和经费项目，
按同一口径给每份预算唯一编号。前段用作经费项目与前提的定位键。“各级”须列出所有适用层级。
记录不足时不确认。预算列入、实际拨款、经费用途及是否足额分别核实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BudgetEntries

/- 《吉林省水网建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190c89489300e08
原文节选
第二十二条（节选）　无收益的纯公益性水网工程和准公益性水网工程的公益性部分的运行管护经费纳入本级财政预算；
指定经费与列支范围之本级或同级预算列入核对
-/
def check_c24229e3dc52_22 : Rule :=
  ⟨"无收益的纯公益性水网工程和准公益性水网工程的公益性部分的运行管护经费", "本级财政预算", .local⟩
theorem rule_c24229e3dc52_22 (l : Ledger) :
    covered check_c24229e3dc52_22 l = true ↔ l.applies check_c24229e3dc52_22.expense = true ∧
      l.identified check_c24229e3dc52_22.budget .local = true ∧ l.listComplete = true ∧ l.required ≠ [] ∧
      ∀ key ∈ l.required, (key, check_c24229e3dc52_22.expense) ∈ l.records :=
  covered_iff check_c24229e3dc52_22 l
example : tests check_c24229e3dc52_22 =
    [true, false, false, false, false, false, false, false, false, true] := by rfl

end LocalLaw.Supplement
