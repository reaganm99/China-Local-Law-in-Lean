import LocalLaw.BudgetEntries

/- 只核对所引经费是否在对应的每份预算中列明。先在外部核对单位、年份、地区、层级和经费项目，
按同一口径给每份预算唯一编号。前段用作经费项目与前提的定位键。“各级”须列出所有适用层级。
记录不足时不确认。预算列入、实际拨款、经费用途及是否足额分别核实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BudgetEntries

/- 《安徽省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ece76a34803cb
原文节选
第二十三条（节选）　乡镇人民代表大会及主席团、主席、副主席的工作经费和代表活动经费，列入本级财政预算，专款专用。
本级或同级预算列入核对
-/
def check_c2c6ff74b783_23 : Rule :=
  ⟨"乡镇人民代表大会及主席团、主席、副主席的工作经费和代表活动经费，", "本级财政预算", .local⟩
theorem rule_c2c6ff74b783_23 (l : Ledger) :
    covered check_c2c6ff74b783_23 l = true ↔ l.applies check_c2c6ff74b783_23.expense = true ∧
      l.identified check_c2c6ff74b783_23.budget .local = true ∧ l.listComplete = true ∧ l.required ≠ [] ∧
      ∀ key ∈ l.required, (key, check_c2c6ff74b783_23.expense) ∈ l.records :=
  covered_iff check_c2c6ff74b783_23 l
example : tests check_c2c6ff74b783_23 =
    [true, false, false, false, false, false, false, false, false, true] := by rfl

/- 《安徽省各级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8081817a9a35ae017aa28875192f28
原文节选
第七条（节选）　地方各级人民代表大会的选举经费，列入财政预算。
明示预算列入核对
-/
def check_8238333422ae_7 : Rule :=
  ⟨"地方各级人民代表大会的选举经费，", "财政预算", .named⟩
theorem rule_8238333422ae_7 (l : Ledger) :
    covered check_8238333422ae_7 l = true ↔ l.applies check_8238333422ae_7.expense = true ∧
      l.identified check_8238333422ae_7.budget .named = true ∧ l.listComplete = true ∧ l.required ≠ [] ∧
      ∀ key ∈ l.required, (key, check_8238333422ae_7.expense) ∈ l.records :=
  covered_iff check_8238333422ae_7 l
example : tests check_8238333422ae_7 =
    [true, false, false, false, false, false, false, false, false, true] := by rfl

/- 《安徽省街道人大工作条例》
https://flk.npc.gov.cn/detail?id=ff808181842c27da01843dbfceb63008
原文节选
第十四条（节选）　街道人大工委的工作经费，列入本级财政预算，专款专用。
本级或同级预算列入核对
-/
def check_ec58fb61238f_14 : Rule :=
  ⟨"街道人大工委的工作经费，", "本级财政预算", .local⟩
theorem rule_ec58fb61238f_14 (l : Ledger) :
    covered check_ec58fb61238f_14 l = true ↔ l.applies check_ec58fb61238f_14.expense = true ∧
      l.identified check_ec58fb61238f_14.budget .local = true ∧ l.listComplete = true ∧ l.required ≠ [] ∧
      ∀ key ∈ l.required, (key, check_ec58fb61238f_14.expense) ∈ l.records :=
  covered_iff check_ec58fb61238f_14 l
example : tests check_ec58fb61238f_14 =
    [true, false, false, false, false, false, false, false, false, true] := by rfl

end LocalLaw.Supplement
