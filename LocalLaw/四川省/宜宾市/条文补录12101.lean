import LocalLaw.BudgetEntries

/- 只核对所引经费是否在对应的每份预算中列明。先在外部核对单位、年份、地区、层级和经费项目，
按同一口径给每份预算唯一编号。前段用作经费项目与前提的定位键。“各级”须列出所有适用层级。
记录不足时不确认。预算列入、实际拨款、经费用途及是否足额分别核实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BudgetEntries

/- 《宜宾市城市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0475508fc74d7
原文节选
第三十八条（节选）　地下管线综合管理信息系统运行维护经费纳入同级政府财政预算。
本级或同级预算列入核对
-/
def check_5791222809b9_38 : Rule :=
  ⟨"地下管线综合管理信息系统运行维护经费", "同级政府财政预算", .local⟩
theorem rule_5791222809b9_38 (l : Ledger) :
    covered check_5791222809b9_38 l = true ↔ l.applies check_5791222809b9_38.expense = true ∧
      l.identified check_5791222809b9_38.budget .local = true ∧ l.listComplete = true ∧ l.required ≠ [] ∧
      ∀ key ∈ l.required, (key, check_5791222809b9_38.expense) ∈ l.records :=
  covered_iff check_5791222809b9_38 l
example : tests check_5791222809b9_38 =
    [true, false, false, false, false, false, false, false, false, true] := by rfl

end LocalLaw.Supplement
