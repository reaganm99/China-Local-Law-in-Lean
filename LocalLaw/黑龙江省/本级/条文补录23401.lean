import LocalLaw.BudgetEntries

/- 只核对所引经费是否在对应的每份预算中列明。先在外部核对单位、年份、地区、层级和经费项目，
按同一口径给每份预算唯一编号。前段用作经费项目与前提的定位键。“各级”须列出所有适用层级。
记录不足时不确认。预算列入、实际拨款、经费用途及是否足额分别核实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BudgetEntries

/- 《黑龙江省人民代表大会常务委员会大兴安岭地区工作委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190b921273d0085
原文节选
第十三条（节选）　地区人大工委的经费列入地区财政预算。
指定经费与列支范围之明示预算列入核对
-/
def check_4327833460a0_13 : Rule :=
  ⟨"地区人大工委的经费", "地区财政预算", .named⟩
theorem rule_4327833460a0_13 (l : Ledger) :
    covered check_4327833460a0_13 l = true ↔ l.applies check_4327833460a0_13.expense = true ∧
      l.identified check_4327833460a0_13.budget .named = true ∧ l.listComplete = true ∧ l.required ≠ [] ∧
      ∀ key ∈ l.required, (key, check_4327833460a0_13.expense) ∈ l.records :=
  covered_iff check_4327833460a0_13 l
example : tests check_4327833460a0_13 =
    [true, false, false, false, false, false, false, false, false, true] := by rfl

/- 《黑龙江省县、乡两级人民代表大会代表选举工作实施细则》
https://flk.npc.gov.cn/detail?id=ff80808176f4df37017704d3a4801b2e
原文节选
第七条（节选）　选举经费列入财政预算，由国库开支。
指定经费与列支范围之明示预算列入核对
-/
def check_187968d4aeae_7 : Rule :=
  ⟨"选举经费", "财政预算", .named⟩
theorem rule_187968d4aeae_7 (l : Ledger) :
    covered check_187968d4aeae_7 l = true ↔ l.applies check_187968d4aeae_7.expense = true ∧
      l.identified check_187968d4aeae_7.budget .named = true ∧ l.listComplete = true ∧ l.required ≠ [] ∧
      ∀ key ∈ l.required, (key, check_187968d4aeae_7.expense) ∈ l.records :=
  covered_iff check_187968d4aeae_7 l
example : tests check_187968d4aeae_7 =
    [true, false, false, false, false, false, false, false, false, true] := by rfl

/- 《黑龙江省实施《中华人民共和国红十字会法》条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d25fa611c0
原文节选
第十六条（节选）　地方各级财政部门将红十字会经费列入年度预算，专款专用;
指定经费与列支范围之明示预算列入核对
-/
def check_bc1c7fcb64f3_16 : Rule :=
  ⟨"地方各级财政部门将红十字会经费", "年度预算", .named⟩
theorem rule_bc1c7fcb64f3_16 (l : Ledger) :
    covered check_bc1c7fcb64f3_16 l = true ↔ l.applies check_bc1c7fcb64f3_16.expense = true ∧
      l.identified check_bc1c7fcb64f3_16.budget .named = true ∧ l.listComplete = true ∧ l.required ≠ [] ∧
      ∀ key ∈ l.required, (key, check_bc1c7fcb64f3_16.expense) ∈ l.records :=
  covered_iff check_bc1c7fcb64f3_16 l
example : tests check_bc1c7fcb64f3_16 =
    [true, false, false, false, false, false, false, false, false, true] := by rfl

end LocalLaw.Supplement
