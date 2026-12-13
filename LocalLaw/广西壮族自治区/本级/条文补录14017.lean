import LocalLaw.BudgetEntries

/- 只核对所引经费是否在对应的每份预算中列明。先在外部核对单位、年份、地区、层级和经费项目，
按同一口径给每份预算唯一编号。前段用作经费项目与前提的定位键。“各级”须列出所有适用层级。
记录不足时不确认。预算列入、实际拨款、经费用途及是否足额分别核实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BudgetEntries

/- 《广西壮族自治区乡、民族乡、镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff80818181d8254f0182106ea352275c
原文节选
第六条（节选）　乡、民族乡、镇人民代表大会会议经费、选举经费、代表活动经费以及主席团履行职责所需经费，列入预算，专项使用，并根据实际情况合理确定和调整经费标准。
明示预算列入核对
-/
def check_d4a1151fe19d_6 : Rule :=
  ⟨"乡、民族乡、镇人民代表大会会议经费、选举经费、代表活动经费以及主席团履行职责所需经费，", "预算", .named⟩
theorem rule_d4a1151fe19d_6 (l : Ledger) :
    covered check_d4a1151fe19d_6 l = true ↔ l.applies check_d4a1151fe19d_6.expense = true ∧
      l.identified check_d4a1151fe19d_6.budget .named = true ∧ l.listComplete = true ∧ l.required ≠ [] ∧
      ∀ key ∈ l.required, (key, check_d4a1151fe19d_6.expense) ∈ l.records :=
  covered_iff check_d4a1151fe19d_6 l
example : tests check_d4a1151fe19d_6 =
    [true, false, false, false, false, false, false, false, false, true] := by rfl

/- 《广西壮族自治区企业投资项目承诺制规定》
https://flk.npc.gov.cn/detail?id=ff80818182b59eac0182c327a11c10ab
原文节选
第六条（节选）　县级以上人民政府有关部门办理区域评估、政府统一服务事项所需费用纳入同级预算。
本级或同级预算列入核对
-/
def check_971ee6c30b3c_6 : Rule :=
  ⟨"县级以上人民政府有关部门办理区域评估、政府统一服务事项所需费用", "同级预算", .local⟩
theorem rule_971ee6c30b3c_6 (l : Ledger) :
    covered check_971ee6c30b3c_6 l = true ↔ l.applies check_971ee6c30b3c_6.expense = true ∧
      l.identified check_971ee6c30b3c_6.budget .local = true ∧ l.listComplete = true ∧ l.required ≠ [] ∧
      ∀ key ∈ l.required, (key, check_971ee6c30b3c_6.expense) ∈ l.records :=
  covered_iff check_971ee6c30b3c_6 l
example : tests check_971ee6c30b3c_6 =
    [true, false, false, false, false, false, false, false, false, true] := by rfl

/- 《广西壮族自治区实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb5fa508f340e
原文节选
第二十三条（节选）　乡、民族乡、镇人民代表大会代表开展视察、调研，参加学习培训、代表小组活动以及其他代表履职活动所需经费，应当列入本级财政预算，切实予以保障，专款专用。
本级或同级预算列入核对
-/
def check_ffa403c61c12_23 : Rule :=
  ⟨"乡、民族乡、镇人民代表大会代表开展视察、调研，参加学习培训、代表小组活动以及其他代表履职活动所需经费，应当", "本级财政预算", .local⟩
theorem rule_ffa403c61c12_23 (l : Ledger) :
    covered check_ffa403c61c12_23 l = true ↔ l.applies check_ffa403c61c12_23.expense = true ∧
      l.identified check_ffa403c61c12_23.budget .local = true ∧ l.listComplete = true ∧ l.required ≠ [] ∧
      ∀ key ∈ l.required, (key, check_ffa403c61c12_23.expense) ∈ l.records :=
  covered_iff check_ffa403c61c12_23 l
example : tests check_ffa403c61c12_23 =
    [true, false, false, false, false, false, false, false, false, true] := by rfl

end LocalLaw.Supplement
