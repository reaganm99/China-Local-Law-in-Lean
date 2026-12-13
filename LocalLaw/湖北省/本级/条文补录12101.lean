import LocalLaw.BudgetEntries

/- 只核对所引经费是否在对应的每份预算中列明。先在外部核对单位、年份、地区、层级和经费项目，
按同一口径给每份预算唯一编号。前段用作经费项目与前提的定位键。“各级”须列出所有适用层级。
记录不足时不确认。预算列入、实际拨款、经费用途及是否足额分别核实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BudgetEntries

/- 《湖北省劳动和社会保障监察条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802ad46444c
原文节选
第六条（节选）　劳动和社会保障监察工作经费列入同级财政预算。
本级或同级预算列入核对
-/
def check_09dc49391441_6 : Rule :=
  ⟨"劳动和社会保障监察工作经费", "同级财政预算", .local⟩
theorem rule_09dc49391441_6 (l : Ledger) :
    covered check_09dc49391441_6 l = true ↔ l.applies check_09dc49391441_6.expense = true ∧
      l.identified check_09dc49391441_6.budget .local = true ∧ l.listComplete = true ∧ l.required ≠ [] ∧
      ∀ key ∈ l.required, (key, check_09dc49391441_6.expense) ∈ l.records :=
  covered_iff check_09dc49391441_6 l
example : tests check_09dc49391441_6 =
    [true, false, false, false, false, false, false, false, false, true] := by rfl

/- 《湖北省居民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03295694b1087
原文节选
第七条（节选）　组织、指导居民委员会换届选举工作所需经费，纳入本级财政预算。
本级或同级预算列入核对
-/
def check_a588f2b4c5d3_7 : Rule :=
  ⟨"组织、指导居民委员会换届选举工作所需经费，", "本级财政预算", .local⟩
theorem rule_a588f2b4c5d3_7 (l : Ledger) :
    covered check_a588f2b4c5d3_7 l = true ↔ l.applies check_a588f2b4c5d3_7.expense = true ∧
      l.identified check_a588f2b4c5d3_7.budget .local = true ∧ l.listComplete = true ∧ l.required ≠ [] ∧
      ∀ key ∈ l.required, (key, check_a588f2b4c5d3_7.expense) ∈ l.records :=
  covered_iff check_a588f2b4c5d3_7 l
example : tests check_a588f2b4c5d3_7 =
    [true, false, false, false, false, false, false, false, false, true] := by rfl

/- 《湖北省行政执法条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285d2ec61c6a
原文节选
第八条（节选）　行政执法机关的行政执法经费纳入财政预算，予以保障。
明示预算列入核对
-/
def check_5c25e84629db_8 : Rule :=
  ⟨"行政执法机关的行政执法经费", "财政预算", .named⟩
theorem rule_5c25e84629db_8 (l : Ledger) :
    covered check_5c25e84629db_8 l = true ↔ l.applies check_5c25e84629db_8.expense = true ∧
      l.identified check_5c25e84629db_8.budget .named = true ∧ l.listComplete = true ∧ l.required ≠ [] ∧
      ∀ key ∈ l.required, (key, check_5c25e84629db_8.expense) ∈ l.records :=
  covered_iff check_5c25e84629db_8 l
example : tests check_5c25e84629db_8 =
    [true, false, false, false, false, false, false, false, false, true] := by rfl

end LocalLaw.Supplement
