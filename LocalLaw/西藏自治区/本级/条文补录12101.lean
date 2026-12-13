import LocalLaw.BudgetEntries

/- 只核对所引经费是否在对应的每份预算中列明。先在外部核对单位、年份、地区、层级和经费项目，
按同一口径给每份预算唯一编号。前段用作经费项目与前提的定位键。“各级”须列出所有适用层级。
记录不足时不确认。预算列入、实际拨款、经费用途及是否足额分别核实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BudgetEntries

/- 《西藏自治区实施《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》细则》
https://flk.npc.gov.cn/detail?id=ff808081773f35b501774348714f06cf
原文节选
第六条（节选）　自治区各级人民代表大会的选举经费，列入本级财政预算。
本级或同级预算列入核对
-/
def check_758e72528b0c_6 : Rule :=
  ⟨"自治区各级人民代表大会的选举经费，", "本级财政预算", .local⟩
theorem rule_758e72528b0c_6 (l : Ledger) :
    covered check_758e72528b0c_6 l = true ↔ l.applies check_758e72528b0c_6.expense = true ∧
      l.identified check_758e72528b0c_6.budget .local = true ∧ l.listComplete = true ∧ l.required ≠ [] ∧
      ∀ key ∈ l.required, (key, check_758e72528b0c_6.expense) ∈ l.records :=
  covered_iff check_758e72528b0c_6 l
example : tests check_758e72528b0c_6 =
    [true, false, false, false, false, false, false, false, false, true] := by rfl

/- 《西藏自治区水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab019752f133494531
原文节选
第二十六条（节选）　防洪、灌溉、治涝、水资源保护、水土保持等公益性水利工程，其所需管理人员经费、维修养护经费及更新改造费用纳入同级政府财政预算。
本级或同级预算列入核对
-/
def check_f40b13485c62_26 : Rule :=
  ⟨"防洪、灌溉、治涝、水资源保护、水土保持等公益性水利工程，其所需管理人员经费、维修养护经费及更新改造费用", "同级政府财政预算", .local⟩
theorem rule_f40b13485c62_26 (l : Ledger) :
    covered check_f40b13485c62_26 l = true ↔ l.applies check_f40b13485c62_26.expense = true ∧
      l.identified check_f40b13485c62_26.budget .local = true ∧ l.listComplete = true ∧ l.required ≠ [] ∧
      ∀ key ∈ l.required, (key, check_f40b13485c62_26.expense) ∈ l.records :=
  covered_iff check_f40b13485c62_26 l
example : tests check_f40b13485c62_26 =
    [true, false, false, false, false, false, false, false, false, true] := by rfl

end LocalLaw.Supplement
