import LocalLaw.BudgetEntries

/- 只核对所引经费是否在对应的每份预算中列明。先在外部核对单位、年份、地区、层级和经费项目，
按同一口径给每份预算唯一编号。前段用作经费项目与前提的定位键。“各级”须列出所有适用层级。
记录不足时不确认。预算列入、实际拨款、经费用途及是否足额分别核实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BudgetEntries

/- 《福建省乡镇人民代表大会主席团工作规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ff1c364056
原文节选
第八条（节选）　主席团工作经费列入乡镇财政预算。
指定经费与列支范围之明示预算列入核对
-/
def check_69dc0f3d9009_8 : Rule :=
  ⟨"主席团工作经费", "乡镇财政预算", .named⟩
theorem rule_69dc0f3d9009_8 (l : Ledger) :
    covered check_69dc0f3d9009_8 l = true ↔ l.applies check_69dc0f3d9009_8.expense = true ∧
      l.identified check_69dc0f3d9009_8.budget .named = true ∧ l.listComplete = true ∧ l.required ≠ [] ∧
      ∀ key ∈ l.required, (key, check_69dc0f3d9009_8.expense) ∈ l.records :=
  covered_iff check_69dc0f3d9009_8 l
example : tests check_69dc0f3d9009_8 =
    [true, false, false, false, false, false, false, false, false, true] := by rfl

/- 《福建省县、乡两级人民代表大会代表直接选举实施细则》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401768ee4463b1212
原文节选
第七条（节选）　县、乡两级人民代表大会选举经费，列入地方各级财政预算，由国库开支。
指定经费与列支范围之各级预算列入核对
-/
def check_27c48bbf3fdd_7 : Rule :=
  ⟨"县、乡两级人民代表大会选举经费，", "地方各级财政预算", .levels⟩
theorem rule_27c48bbf3fdd_7 (l : Ledger) :
    covered check_27c48bbf3fdd_7 l = true ↔ l.applies check_27c48bbf3fdd_7.expense = true ∧
      l.identified check_27c48bbf3fdd_7.budget .levels = true ∧ l.listComplete = true ∧ l.required ≠ [] ∧
      ∀ key ∈ l.required, (key, check_27c48bbf3fdd_7.expense) ∈ l.records :=
  covered_iff check_27c48bbf3fdd_7 l
example : tests check_27c48bbf3fdd_7 =
    [true, false, false, false, false, false, false, false, false, true] := by rfl

/- 《福建省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed53847e60d19
原文节选
第三十二条（节选）　代表活动经费，由县级以上的地方各级人民代表大会常务委员会，乡、民族乡、镇的人民代表大会主席团，根据代表活动的实际需要制定计划，列入本级财政预算，由财政部门专项拨给，专款专用。
指定经费与列支范围之本级或同级预算列入核对
-/
def check_79188b42c64e_32 : Rule :=
  ⟨"代表活动经费，由县级以上的地方各级人民代表大会常务委员会，乡、民族乡、镇的人民代表大会主席团，根据代表活动的实际需要制定计划，", "本级财政预算", .local⟩
theorem rule_79188b42c64e_32 (l : Ledger) :
    covered check_79188b42c64e_32 l = true ↔ l.applies check_79188b42c64e_32.expense = true ∧
      l.identified check_79188b42c64e_32.budget .local = true ∧ l.listComplete = true ∧ l.required ≠ [] ∧
      ∀ key ∈ l.required, (key, check_79188b42c64e_32.expense) ∈ l.records :=
  covered_iff check_79188b42c64e_32 l
example : tests check_79188b42c64e_32 =
    [true, false, false, false, false, false, false, false, false, true] := by rfl

end LocalLaw.Supplement
