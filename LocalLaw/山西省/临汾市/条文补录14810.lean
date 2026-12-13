import LocalLaw.NamedOffices

/- 明示经办主体及事项的局部核对。共同条件和例外须先确认。列明多个机关时按原文整体核实分工。
批准、决定和协同办理分支还须分别核对实际结果或参与。其余事项依完整原文核对办理记录。
本组不推定专属职权、替代授权或办理结果的法律效力。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.NamedOffices

/- 《临汾市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818996dd3d01899bdb04785a6d
原文节选
第十四条（节选）　建设单位对海绵城市建设工程质量承担责任。
指定主体实际经办的核对
-/
def check_8fd637efd0d6_14 : Rule :=
  ⟨"建设单位", "建设单位", "对海绵城市建设工程质量承担责任", .routine⟩
theorem rule_8fd637efd0d6_14 (e : Evidence) :
    completed check_8fd637efd0d6_14 e = true ↔ e.sameMatter = true ∧ e.conditions check_8fd637efd0d6_14.scope = .yes ∧
    e.identity check_8fd637efd0d6_14.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_8fd637efd0d6_14.office check_8fd637efd0d6_14.task = .yes ∧
    e.recorded check_8fd637efd0d6_14.office check_8fd637efd0d6_14.task = .yes ∧ routeCheck check_8fd637efd0d6_14.route e = .yes :=
  completed_iff check_8fd637efd0d6_14 e
example : tests check_8fd637efd0d6_14 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement
