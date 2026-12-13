import LocalLaw.BudgetEntries

/- 只核对所引经费是否在对应的每份预算中列明。先在外部核对单位、年份、地区、层级和经费项目，
按同一口径给每份预算唯一编号。前段用作经费项目与前提的定位键。“各级”须列出所有适用层级。
记录不足时不确认。预算列入、实际拨款、经费用途及是否足额分别核实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BudgetEntries

/- 《甘肃省居民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b506db251505e
原文节选
第九条（节选）　组织实施居民委员会换届选举工作所需经费，纳入各级人民政府财政预算。
各级预算列入核对
-/
def check_844369fb9bf6_9 : Rule :=
  ⟨"组织实施居民委员会换届选举工作所需经费，", "各级人民政府财政预算", .levels⟩
theorem rule_844369fb9bf6_9 (l : Ledger) :
    covered check_844369fb9bf6_9 l = true ↔ l.applies check_844369fb9bf6_9.expense = true ∧
      l.identified check_844369fb9bf6_9.budget .levels = true ∧ l.listComplete = true ∧ l.required ≠ [] ∧
      ∀ key ∈ l.required, (key, check_844369fb9bf6_9.expense) ∈ l.records :=
  covered_iff check_844369fb9bf6_9 l
example : tests check_844369fb9bf6_9 =
    [true, false, false, false, false, false, false, false, false, true] := by rfl

/- 《甘肃省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b50503d2c55e1
原文节选
第九条（节选）　组织实施村民委员会换届选举工作所需经费，纳入各级人民政府财政预算。
各级预算列入核对
-/
def check_6171613955d9_9 : Rule :=
  ⟨"组织实施村民委员会换届选举工作所需经费，", "各级人民政府财政预算", .levels⟩
theorem rule_6171613955d9_9 (l : Ledger) :
    covered check_6171613955d9_9 l = true ↔ l.applies check_6171613955d9_9.expense = true ∧
      l.identified check_6171613955d9_9.budget .levels = true ∧ l.listComplete = true ∧ l.required ≠ [] ∧
      ∀ key ∈ l.required, (key, check_6171613955d9_9.expense) ∈ l.records :=
  covered_iff check_6171613955d9_9 l
example : tests check_6171613955d9_9 =
    [true, false, false, false, false, false, false, false, false, true] := by rfl

end LocalLaw.Supplement
