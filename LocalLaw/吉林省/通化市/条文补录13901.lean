import LocalLaw.NamedOffices

/- 明示经办主体及事项的局部核对。共同条件和例外须先确认。列明多个机关时按原文整体核实分工。
批准、决定和协同办理分支还须分别核对实际结果或参与。其余事项依完整原文核对办理记录。
本组不推定专属职权、替代授权或办理结果的法律效力。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.NamedOffices

/- 《通化市人民代表大会常务委员会主任会议工作规则》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ef41aaa40679e
原文节选
第三十八条（节选）　讨论县（市、区）人民代表大会常务委员会提出的需要答复的有关事项，提出处理意见。
指定主体实际经办的核对
-/
def check_9b4706e3e2e7_38 : Rule :=
  ⟨"讨论县（市、区）人民代表大会常务委员会", "讨论县（市、区）人民代表大会常务委员会", "提出的需要答复的有关事项，提出处理意见", .routine⟩
theorem rule_9b4706e3e2e7_38 (e : Evidence) :
    completed check_9b4706e3e2e7_38 e = true ↔ e.sameMatter = true ∧ e.conditions check_9b4706e3e2e7_38.scope = .yes ∧
    e.identity check_9b4706e3e2e7_38.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_9b4706e3e2e7_38.office check_9b4706e3e2e7_38.task = .yes ∧
    e.recorded check_9b4706e3e2e7_38.office check_9b4706e3e2e7_38.task = .yes ∧ routeCheck check_9b4706e3e2e7_38.route e = .yes :=
  completed_iff check_9b4706e3e2e7_38 e
example : tests check_9b4706e3e2e7_38 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《通化市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ef40e90926677
原文节选
第四条（节选）　市人民代表大会常务委员会审议议案、决定问题，实行民主集中制原则，充分发扬民主，集体行使职权。
指定主体实际经办的核对
-/
def check_f389d2a4726d_4 : Rule :=
  ⟨"市人民代表大会常务委员会", "市人民代表大会常务委员会", "审议议案、决定问题，实行民主集中制原则，充分发扬民主，集体行使职权", .routine⟩
theorem rule_f389d2a4726d_4 (e : Evidence) :
    completed check_f389d2a4726d_4 e = true ↔ e.sameMatter = true ∧ e.conditions check_f389d2a4726d_4.scope = .yes ∧
    e.identity check_f389d2a4726d_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_f389d2a4726d_4.office check_f389d2a4726d_4.task = .yes ∧
    e.recorded check_f389d2a4726d_4.office check_f389d2a4726d_4.task = .yes ∧ routeCheck check_f389d2a4726d_4.route e = .yes :=
  completed_iff check_f389d2a4726d_4 e
example : tests check_f389d2a4726d_4 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement
