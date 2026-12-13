import LocalLaw.BudgetEntries

/- 只核对所引经费是否在对应的每份预算中列明。先在外部核对单位、年份、地区、层级和经费项目，
按同一口径给每份预算唯一编号。前段用作经费项目与前提的定位键。“各级”须列出所有适用层级。
记录不足时不确认。预算列入、实际拨款、经费用途及是否足额分别核实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BudgetEntries

/- 《枣庄市网格化服务管理条例》
https://flk.npc.gov.cn/detail?id=ff808181862ee02d0186353b43b12270
原文节选
第七条（节选）　网格化服务管理工作经费，列入同级人民政府财政预算。
本级或同级预算列入核对
-/
def check_6cfade724379_7 : Rule :=
  ⟨"网格化服务管理工作经费，", "同级人民政府财政预算", .local⟩
theorem rule_6cfade724379_7 (l : Ledger) :
    covered check_6cfade724379_7 l = true ↔ l.applies check_6cfade724379_7.expense = true ∧
      l.identified check_6cfade724379_7.budget .local = true ∧ l.listComplete = true ∧ l.required ≠ [] ∧
      ∀ key ∈ l.required, (key, check_6cfade724379_7.expense) ∈ l.records :=
  covered_iff check_6cfade724379_7 l
example : tests check_6cfade724379_7 =
    [true, false, false, false, false, false, false, false, false, true] := by rfl

end LocalLaw.Supplement
