import LocalLaw.BudgetEntries

/- 只核对所引经费是否在对应的每份预算中列明。先在外部核对单位、年份、地区、层级和经费项目，
按同一口径给每份预算唯一编号。前段用作经费项目与前提的定位键。“各级”须列出所有适用层级。
记录不足时不确认。预算列入、实际拨款、经费用途及是否足额分别核实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BudgetEntries

/- 《山西省一枚印章管审批条例》
https://flk.npc.gov.cn/detail?id=ff808181799def980179ad29b81c14b5
原文节选
第十八条（节选）　行政审批过程中的专家评审、现场踏勘、现场核查、证照印制等相关费用，纳入同级财政预算。
指定经费与列支范围之本级或同级预算列入核对
-/
def check_674456536423_18 : Rule :=
  ⟨"行政审批过程中的专家评审、现场踏勘、现场核查、证照印制等相关费用，", "同级财政预算", .local⟩
theorem rule_674456536423_18 (l : Ledger) :
    covered check_674456536423_18 l = true ↔ l.applies check_674456536423_18.expense = true ∧
      l.identified check_674456536423_18.budget .local = true ∧ l.listComplete = true ∧ l.required ≠ [] ∧
      ∀ key ∈ l.required, (key, check_674456536423_18.expense) ∈ l.records :=
  covered_iff check_674456536423_18 l
example : tests check_674456536423_18 =
    [true, false, false, false, false, false, false, false, false, true] := by rfl

/- 《山西省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172df131a031337
原文节选
第三十条（节选）　利用财政资金设立的研究开发机构、高等院校转化科技成果的收入全部留归本单位，纳入单位预算，不上缴财政。
指定经费与列支范围之部门预算列入核对
-/
def check_fdba6997c789_30 : Rule :=
  ⟨"利用财政资金设立的研究开发机构、高等院校转化科技成果的收入全部留归本单位，", "单位预算", .office⟩
theorem rule_fdba6997c789_30 (l : Ledger) :
    covered check_fdba6997c789_30 l = true ↔ l.applies check_fdba6997c789_30.expense = true ∧
      l.identified check_fdba6997c789_30.budget .office = true ∧ l.listComplete = true ∧ l.required ≠ [] ∧
      ∀ key ∈ l.required, (key, check_fdba6997c789_30.expense) ∈ l.records :=
  covered_iff check_fdba6997c789_30 l
example : tests check_fdba6997c789_30 =
    [true, false, false, false, false, false, false, false, false, true] := by rfl

end LocalLaw.Supplement
