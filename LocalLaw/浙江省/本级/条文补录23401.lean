import LocalLaw.BudgetEntries

/- 只核对所引经费是否在对应的每份预算中列明。先在外部核对单位、年份、地区、层级和经费项目，
按同一口径给每份预算唯一编号。前段用作经费项目与前提的定位键。“各级”须列出所有适用层级。
记录不足时不确认。预算列入、实际拨款、经费用途及是否足额分别核实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BudgetEntries

/- 《浙江省县、乡两级人民代表大会代表选举实施细则》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fc8a0b9a48e5
原文节选
第九条（节选）　县、乡两级人民代表大会的选举经费，列入财政预算,由财政开支。
指定经费与列支范围之明示预算列入核对
-/
def check_9ec180083ac7_9 : Rule :=
  ⟨"县、乡两级人民代表大会的选举经费，", "财政预算", .named⟩
theorem rule_9ec180083ac7_9 (l : Ledger) :
    covered check_9ec180083ac7_9 l = true ↔ l.applies check_9ec180083ac7_9.expense = true ∧
      l.identified check_9ec180083ac7_9.budget .named = true ∧ l.listComplete = true ∧ l.required ≠ [] ∧
      ∀ key ∈ l.required, (key, check_9ec180083ac7_9.expense) ∈ l.records :=
  covered_iff check_9ec180083ac7_9 l
example : tests check_9ec180083ac7_9 =
    [true, false, false, false, false, false, false, false, false, true] := by rfl

/- 《浙江省街道人大工作条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101709aa0b4652b69
原文节选
第二十条（节选）　人大街道工委的工作经费、街道居民议事组织的活动经费，纳入街道预算。
指定经费与列支范围之明示预算列入核对
-/
def check_ce53aa3e66e1_20 : Rule :=
  ⟨"人大街道工委的工作经费、街道居民议事组织的活动经费，", "街道预算", .named⟩
theorem rule_ce53aa3e66e1_20 (l : Ledger) :
    covered check_ce53aa3e66e1_20 l = true ↔ l.applies check_ce53aa3e66e1_20.expense = true ∧
      l.identified check_ce53aa3e66e1_20.budget .named = true ∧ l.listComplete = true ∧ l.required ≠ [] ∧
      ∀ key ∈ l.required, (key, check_ce53aa3e66e1_20.expense) ∈ l.records :=
  covered_iff check_ce53aa3e66e1_20 l
example : tests check_ce53aa3e66e1_20 =
    [true, false, false, false, false, false, false, false, false, true] := by rfl

end LocalLaw.Supplement
