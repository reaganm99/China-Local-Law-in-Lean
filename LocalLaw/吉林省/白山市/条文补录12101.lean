import LocalLaw.BudgetEntries

/- 只核对所引经费是否在对应的每份预算中列明。先在外部核对单位、年份、地区、层级和经费项目，
按同一口径给每份预算唯一编号。前段用作经费项目与前提的定位键。“各级”须列出所有适用层级。
记录不足时不确认。预算列入、实际拨款、经费用途及是否足额分别核实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BudgetEntries

/- 《白山市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2bbe53af3a18
原文节选
第六条（节选）　市、县（市、区）人民政府加大对农村人居环境治理的财政投入力度，将农村人居环境治理所需经费列入本级财政预算。
本级或同级预算列入核对
-/
def check_1b4b68a579c9_6 : Rule :=
  ⟨"市、县（市、区）人民政府加大对农村人居环境治理的财政投入力度，将农村人居环境治理所需经费", "本级财政预算", .local⟩
theorem rule_1b4b68a579c9_6 (l : Ledger) :
    covered check_1b4b68a579c9_6 l = true ↔ l.applies check_1b4b68a579c9_6.expense = true ∧
      l.identified check_1b4b68a579c9_6.budget .local = true ∧ l.listComplete = true ∧ l.required ≠ [] ∧
      ∀ key ∈ l.required, (key, check_1b4b68a579c9_6.expense) ∈ l.records :=
  covered_iff check_1b4b68a579c9_6 l
example : tests check_1b4b68a579c9_6 =
    [true, false, false, false, false, false, false, false, false, true] := by rfl

end LocalLaw.Supplement
