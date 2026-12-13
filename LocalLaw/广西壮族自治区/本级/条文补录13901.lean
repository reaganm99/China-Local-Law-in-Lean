import LocalLaw.NamedOffices

/- 明示经办主体及事项的局部核对。共同条件和例外须先确认。列明多个机关时按原文整体核实分工。
批准、决定和协同办理分支还须分别核对实际结果或参与。其余事项依完整原文核对办理记录。
本组不推定专属职权、替代授权或办理结果的法律效力。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.NamedOffices

/- 《广西壮族自治区人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017ef63f8ef54791
原文节选
第四十二条（节选）　自治区人民代表大会各专门委员会的主任委员、副主任委员和委员的人选，由主席团在代表中提名，经大会全体会议通过。
指定主体实际经办的核对
-/
def check_b0c84ee8f95e_42 : Rule :=
  ⟨"自治区人民代表大会各专门委员会的主任委员、副主任委员和委员的人选，由", "主席团", "在代表中提名，经大会全体会议通过", .routine⟩
theorem rule_b0c84ee8f95e_42 (e : Evidence) :
    completed check_b0c84ee8f95e_42 e = true ↔ e.sameMatter = true ∧ e.conditions check_b0c84ee8f95e_42.scope = .yes ∧
    e.identity check_b0c84ee8f95e_42.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_b0c84ee8f95e_42.office check_b0c84ee8f95e_42.task = .yes ∧
    e.recorded check_b0c84ee8f95e_42.office check_b0c84ee8f95e_42.task = .yes ∧ routeCheck check_b0c84ee8f95e_42.route e = .yes :=
  completed_iff check_b0c84ee8f95e_42 e
example : tests check_b0c84ee8f95e_42 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《广西壮族自治区立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101943ec144a45ae8
原文节选
第六十六条（节选）　自治区人民代表大会及其常务委员会制定的地方性法规和自治区人民代表大会制定的自治条例、单行条例的解释权属于自治区人民代表大会常务委员会。
指定主体实际经办的核对
-/
def check_0c4bde179be1_66 : Rule :=
  ⟨"自治区人民代表大会及其常务委员会", "自治区人民代表大会及其常务委员会", "制定的地方性法规和自治区人民代表大会制定的自治条例、单行条例的解释权属于自治区人民代表大会常务委员会", .routine⟩
theorem rule_0c4bde179be1_66 (e : Evidence) :
    completed check_0c4bde179be1_66 e = true ↔ e.sameMatter = true ∧ e.conditions check_0c4bde179be1_66.scope = .yes ∧
    e.identity check_0c4bde179be1_66.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_0c4bde179be1_66.office check_0c4bde179be1_66.task = .yes ∧
    e.recorded check_0c4bde179be1_66.office check_0c4bde179be1_66.task = .yes ∧ routeCheck check_0c4bde179be1_66.route e = .yes :=
  completed_iff check_0c4bde179be1_66 e
example : tests check_0c4bde179be1_66 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《广西壮族自治区立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101943ec144a45ae8
原文节选
第七十一条（节选）　自治区人民代表大会常务委员会对地方性法规、自治条例、单行条例的解释同地方性法规、自治条例、单行条例具有同等效力。
指定主体实际经办的核对
-/
def check_0c4bde179be1_71 : Rule :=
  ⟨"自治区人民代表大会常务委员会", "自治区人民代表大会常务委员会", "对地方性法规、自治条例、单行条例的解释同地方性法规、自治条例、单行条例具有同等效力", .routine⟩
theorem rule_0c4bde179be1_71 (e : Evidence) :
    completed check_0c4bde179be1_71 e = true ↔ e.sameMatter = true ∧ e.conditions check_0c4bde179be1_71.scope = .yes ∧
    e.identity check_0c4bde179be1_71.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_0c4bde179be1_71.office check_0c4bde179be1_71.task = .yes ∧
    e.recorded check_0c4bde179be1_71.office check_0c4bde179be1_71.task = .yes ∧ routeCheck check_0c4bde179be1_71.route e = .yes :=
  completed_iff check_0c4bde179be1_71 e
example : tests check_0c4bde179be1_71 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement
