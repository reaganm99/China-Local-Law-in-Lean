import LocalLaw.BudgetEntries

/- 只核对所引经费是否在对应的每份预算中列明。先在外部核对单位、年份、地区、层级和经费项目，
按同一口径给每份预算唯一编号。前段用作经费项目与前提的定位键。“各级”须列出所有适用层级。
记录不足时不确认。预算列入、实际拨款、经费用途及是否足额分别核实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BudgetEntries

/- 《云南省征兵工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612844562b03c5
原文节选
第五条（节选）　征兵工作经费列入同级财政预算。
本级或同级预算列入核对
-/
def check_4cf538d97d2c_5 : Rule :=
  ⟨"征兵工作经费", "同级财政预算", .local⟩
theorem rule_4cf538d97d2c_5 (l : Ledger) :
    covered check_4cf538d97d2c_5 l = true ↔ l.applies check_4cf538d97d2c_5.expense = true ∧
      l.identified check_4cf538d97d2c_5.budget .local = true ∧ l.listComplete = true ∧ l.required ≠ [] ∧
      ∀ key ∈ l.required, (key, check_4cf538d97d2c_5.expense) ∈ l.records :=
  covered_iff check_4cf538d97d2c_5 l
example : tests check_4cf538d97d2c_5 =
    [true, false, false, false, false, false, false, false, false, true] := by rfl

/- 《云南省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b12c889e2d8e
原文节选
第五条（节选）　各级人民政府组织、指导村民委员会换届选举工作所需经费纳入本级财政预算。
本级或同级预算列入核对
-/
def check_b17795a7fa49_5 : Rule :=
  ⟨"各级人民政府组织、指导村民委员会换届选举工作所需经费", "本级财政预算", .local⟩
theorem rule_b17795a7fa49_5 (l : Ledger) :
    covered check_b17795a7fa49_5 l = true ↔ l.applies check_b17795a7fa49_5.expense = true ∧
      l.identified check_b17795a7fa49_5.budget .local = true ∧ l.listComplete = true ∧ l.required ≠ [] ∧
      ∀ key ∈ l.required, (key, check_b17795a7fa49_5.expense) ∈ l.records :=
  covered_iff check_b17795a7fa49_5 l
example : tests check_b17795a7fa49_5 =
    [true, false, false, false, false, false, false, false, false, true] := by rfl

/- 《云南省违法建筑处置规定》
https://flk.npc.gov.cn/detail?id=ff8081817d283474017d46b4a3836f3a
原文节选
第四条（节选）　县级以上人民政府统一领导违法建筑的处置工作，建立健全工作责任制、协调联动制、评议考核制和行政问责制，并将违法建筑处置工作所需经费纳入财政预算。
明示预算列入核对
-/
def check_4ed51133e6c5_4 : Rule :=
  ⟨"县级以上人民政府统一领导违法建筑的处置工作，建立健全工作责任制、协调联动制、评议考核制和行政问责制，并将违法建筑处置工作所需经费", "财政预算", .named⟩
theorem rule_4ed51133e6c5_4 (l : Ledger) :
    covered check_4ed51133e6c5_4 l = true ↔ l.applies check_4ed51133e6c5_4.expense = true ∧
      l.identified check_4ed51133e6c5_4.budget .named = true ∧ l.listComplete = true ∧ l.required ≠ [] ∧
      ∀ key ∈ l.required, (key, check_4ed51133e6c5_4.expense) ∈ l.records :=
  covered_iff check_4ed51133e6c5_4 l
example : tests check_4ed51133e6c5_4 =
    [true, false, false, false, false, false, false, false, false, true] := by rfl

end LocalLaw.Supplement
