import LocalLaw.BudgetEntries

/- 只核对所引经费是否在对应的每份预算中列明。先在外部核对单位、年份、地区、层级和经费项目，
按同一口径给每份预算唯一编号。前段用作经费项目与前提的定位键。“各级”须列出所有适用层级。
记录不足时不确认。预算列入、实际拨款、经费用途及是否足额分别核实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BudgetEntries

/- 《西安市周丰镐、秦阿房宫、汉长安城和唐大明宫遗址保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a64019ffa476af922c4
原文节选
第九条（节选）　遗址文物保护经费纳入各级人民政府财政预算。
各级预算列入核对
-/
def check_ae25c5f531da_9 : Rule :=
  ⟨"遗址文物保护经费", "各级人民政府财政预算", .levels⟩
theorem rule_ae25c5f531da_9 (l : Ledger) :
    covered check_ae25c5f531da_9 l = true ↔ l.applies check_ae25c5f531da_9.expense = true ∧
      l.identified check_ae25c5f531da_9.budget .levels = true ∧ l.listComplete = true ∧ l.required ≠ [] ∧
      ∀ key ∈ l.required, (key, check_ae25c5f531da_9.expense) ∈ l.records :=
  covered_iff check_ae25c5f531da_9 l
example : tests check_ae25c5f531da_9 =
    [true, false, false, false, false, false, false, false, false, true] := by rfl

end LocalLaw.Supplement
