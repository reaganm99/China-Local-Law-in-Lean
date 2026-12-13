import LocalLaw.BudgetEntries

/- 只核对所引经费是否在对应的每份预算中列明。先在外部核对单位、年份、地区、层级和经费项目，
按同一口径给每份预算唯一编号。前段用作经费项目与前提的定位键。“各级”须列出所有适用层级。
记录不足时不确认。预算列入、实际拨款、经费用途及是否足额分别核实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BudgetEntries

/- 《宁夏回族自治区实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f093101940718b775253a
原文节选
第十四条（节选）　编制水资源流域综合规划和区域综合规划所需经费，列入本级财政预算。
本级或同级预算列入核对
-/
def check_0422c44dafe8_14 : Rule :=
  ⟨"编制水资源流域综合规划和区域综合规划所需经费，", "本级财政预算", .local⟩
theorem rule_0422c44dafe8_14 (l : Ledger) :
    covered check_0422c44dafe8_14 l = true ↔ l.applies check_0422c44dafe8_14.expense = true ∧
      l.identified check_0422c44dafe8_14.budget .local = true ∧ l.listComplete = true ∧ l.required ≠ [] ∧
      ∀ key ∈ l.required, (key, check_0422c44dafe8_14.expense) ∈ l.records :=
  covered_iff check_0422c44dafe8_14 l
example : tests check_0422c44dafe8_14 =
    [true, false, false, false, false, false, false, false, false, true] := by rfl

end LocalLaw.Supplement
