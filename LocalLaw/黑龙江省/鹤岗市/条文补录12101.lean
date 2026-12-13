import LocalLaw.BudgetEntries

/- 只核对所引经费是否在对应的每份预算中列明。先在外部核对单位、年份、地区、层级和经费项目，
按同一口径给每份预算唯一编号。前段用作经费项目与前提的定位键。“各级”须列出所有适用层级。
记录不足时不确认。预算列入、实际拨款、经费用途及是否足额分别核实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BudgetEntries

/- 《鹤岗市城市公共厕所管理办法》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183d403630a3aa6
原文节选
第七条（节选）　市政公厕的规划、建设、管理、维护所需经费列入本级财政预算。
本级或同级预算列入核对
-/
def check_1f9db7944e8a_7 : Rule :=
  ⟨"市政公厕的规划、建设、管理、维护所需经费", "本级财政预算", .local⟩
theorem rule_1f9db7944e8a_7 (l : Ledger) :
    covered check_1f9db7944e8a_7 l = true ↔ l.applies check_1f9db7944e8a_7.expense = true ∧
      l.identified check_1f9db7944e8a_7.budget .local = true ∧ l.listComplete = true ∧ l.required ≠ [] ∧
      ∀ key ∈ l.required, (key, check_1f9db7944e8a_7.expense) ∈ l.records :=
  covered_iff check_1f9db7944e8a_7 l
example : tests check_1f9db7944e8a_7 =
    [true, false, false, false, false, false, false, false, false, true] := by rfl

end LocalLaw.Supplement
