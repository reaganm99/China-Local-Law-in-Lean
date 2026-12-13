import LocalLaw.BudgetEntries

/- 只核对所引经费是否在对应的每份预算中列明。先在外部核对单位、年份、地区、层级和经费项目，
按同一口径给每份预算唯一编号。前段用作经费项目与前提的定位键。“各级”须列出所有适用层级。
记录不足时不确认。预算列入、实际拨款、经费用途及是否足额分别核实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BudgetEntries

/- 《四川省乡镇人民代表大会主席团工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818345fada018359f0fa203617
原文节选
第十二条（节选）　乡、民族乡、镇人民代表大会主席团工作经费和代表活动经费，列入本级预算。
本级或同级预算列入核对
-/
def check_f551fca05c1d_12 : Rule :=
  ⟨"乡、民族乡、镇人民代表大会主席团工作经费和代表活动经费，", "本级预算", .local⟩
theorem rule_f551fca05c1d_12 (l : Ledger) :
    covered check_f551fca05c1d_12 l = true ↔ l.applies check_f551fca05c1d_12.expense = true ∧
      l.identified check_f551fca05c1d_12.budget .local = true ∧ l.listComplete = true ∧ l.required ≠ [] ∧
      ∀ key ∈ l.required, (key, check_f551fca05c1d_12.expense) ∈ l.records :=
  covered_iff check_f551fca05c1d_12 l
example : tests check_f551fca05c1d_12 =
    [true, false, false, false, false, false, false, false, false, true] := by rfl

/- 《四川省河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281ef5c5605a
原文节选
第六条（节选）　河道采砂规划及年度实施方案、规程规范编制，河道管理及执法能力建设等相关经费纳入同级财政预算予以保障。
本级或同级预算列入核对
-/
def check_eed328498255_6 : Rule :=
  ⟨"河道采砂规划及年度实施方案、规程规范编制，河道管理及执法能力建设等相关经费", "同级财政预算", .local⟩
theorem rule_eed328498255_6 (l : Ledger) :
    covered check_eed328498255_6 l = true ↔ l.applies check_eed328498255_6.expense = true ∧
      l.identified check_eed328498255_6.budget .local = true ∧ l.listComplete = true ∧ l.required ≠ [] ∧
      ∀ key ∈ l.required, (key, check_eed328498255_6.expense) ∈ l.records :=
  covered_iff check_eed328498255_6 l
example : tests check_eed328498255_6 =
    [true, false, false, false, false, false, false, false, false, true] := by rfl

/- 《四川省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb801890b84da9a5fe6
原文节选
第五条（节选）　食品安全工作所需经费列入本级人民政府财政预算。
本级或同级预算列入核对
-/
def check_d040942681ff_5 : Rule :=
  ⟨"食品安全工作所需经费", "本级人民政府财政预算", .local⟩
theorem rule_d040942681ff_5 (l : Ledger) :
    covered check_d040942681ff_5 l = true ↔ l.applies check_d040942681ff_5.expense = true ∧
      l.identified check_d040942681ff_5.budget .local = true ∧ l.listComplete = true ∧ l.required ≠ [] ∧
      ∀ key ∈ l.required, (key, check_d040942681ff_5.expense) ∈ l.records :=
  covered_iff check_d040942681ff_5 l
example : tests check_d040942681ff_5 =
    [true, false, false, false, false, false, false, false, false, true] := by rfl

end LocalLaw.Supplement
