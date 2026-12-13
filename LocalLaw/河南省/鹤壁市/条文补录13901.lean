import LocalLaw.NamedOffices

/- 明示经办主体及事项的局部核对。共同条件和例外须先确认。列明多个机关时按原文整体核实分工。
批准、决定和协同办理分支还须分别核对实际结果或参与。其余事项依完整原文核对办理记录。
本组不推定专属职权、替代授权或办理结果的法律效力。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.NamedOffices

/- 《鹤壁市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12c6b4019f444e52bc5aa4
原文节选
第五十八条（节选）　市人民代表大会及其常务委员会制定的地方性法规效力高于市人民政府制定的规章。
指定主体实际经办的核对
-/
def check_5839faa4836e_58 : Rule :=
  ⟨"市人民代表大会及其常务委员会", "市人民代表大会及其常务委员会", "制定的地方性法规效力高于市人民政府制定的规章", .routine⟩
theorem rule_5839faa4836e_58 (e : Evidence) :
    completed check_5839faa4836e_58 e = true ↔ e.sameMatter = true ∧ e.conditions check_5839faa4836e_58.scope = .yes ∧
    e.identity check_5839faa4836e_58.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_5839faa4836e_58.office check_5839faa4836e_58.task = .yes ∧
    e.recorded check_5839faa4836e_58.office check_5839faa4836e_58.task = .yes ∧ routeCheck check_5839faa4836e_58.route e = .yes :=
  completed_iff check_5839faa4836e_58 e
example : tests check_5839faa4836e_58 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement
