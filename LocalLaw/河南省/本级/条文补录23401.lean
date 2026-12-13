import LocalLaw.BudgetEntries

/- 只核对所引经费是否在对应的每份预算中列明。先在外部核对单位、年份、地区、层级和经费项目，
按同一口径给每份预算唯一编号。前段用作经费项目与前提的定位键。“各级”须列出所有适用层级。
记录不足时不确认。预算列入、实际拨款、经费用途及是否足额分别核实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BudgetEntries

/- 《河南省街道人大工作条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0195c741f8da3282
原文节选
第十五条（节选）　人大街道工委的工作经费、街道居民议事组织的活动经费，列入县级财政预算。
指定经费与列支范围之明示预算列入核对
-/
def check_b24ce65ddeb5_15 : Rule :=
  ⟨"人大街道工委的工作经费、街道居民议事组织的活动经费，", "县级财政预算", .named⟩
theorem rule_b24ce65ddeb5_15 (l : Ledger) :
    covered check_b24ce65ddeb5_15 l = true ↔ l.applies check_b24ce65ddeb5_15.expense = true ∧
      l.identified check_b24ce65ddeb5_15.budget .named = true ∧ l.listComplete = true ∧ l.required ≠ [] ∧
      ∀ key ∈ l.required, (key, check_b24ce65ddeb5_15.expense) ∈ l.records :=
  covered_iff check_b24ce65ddeb5_15 l
example : tests check_b24ce65ddeb5_15 =
    [true, false, false, false, false, false, false, false, false, true] := by rfl

/- 《河南省黄河河道管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b140187c5f564a614e8
原文节选
第二十二条（节选）　黄河河道防洪工程和设施维修养护经费，按照分级管理的原则，列入各级人民政府年度财政预算。
指定经费与列支范围之各级预算列入核对
-/
def check_af5bc69ebd3e_22 : Rule :=
  ⟨"黄河河道防洪工程和设施维修养护经费，按照分级管理的原则，", "各级人民政府年度财政预算", .levels⟩
theorem rule_af5bc69ebd3e_22 (l : Ledger) :
    covered check_af5bc69ebd3e_22 l = true ↔ l.applies check_af5bc69ebd3e_22.expense = true ∧
      l.identified check_af5bc69ebd3e_22.budget .levels = true ∧ l.listComplete = true ∧ l.required ≠ [] ∧
      ∀ key ∈ l.required, (key, check_af5bc69ebd3e_22.expense) ∈ l.records :=
  covered_iff check_af5bc69ebd3e_22 l
example : tests check_af5bc69ebd3e_22 =
    [true, false, false, false, false, false, false, false, false, true] := by rfl

end LocalLaw.Supplement
