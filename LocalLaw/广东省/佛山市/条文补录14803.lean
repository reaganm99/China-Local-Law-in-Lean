import LocalLaw.NamedOffices

/- 明示经办主体及事项的局部核对。共同条件和例外须先确认。列明多个机关时按原文整体核实分工。
批准、决定和协同办理分支还须分别核对实际结果或参与。其余事项依完整原文核对办理记录。
本组不推定专属职权、替代授权或办理结果的法律效力。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.NamedOffices

/- 《佛山市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181809e313801809e727c8300ff
原文节选
第三十二条（节选）　鼓励用人单位在同等条件下优先招录、聘用见义勇为人员、道德模范、有良好志愿服务记录的志愿者等先进人物。
指定主体实际经办的核对
-/
def check_8449a2a20fc1_32 : Rule :=
  ⟨"鼓励用人单位", "鼓励用人单位", "在同等条件下优先招录、聘用见义勇为人员、道德模范、有良好志愿服务记录的志愿者等先进人物", .routine⟩
theorem rule_8449a2a20fc1_32 (e : Evidence) :
    completed check_8449a2a20fc1_32 e = true ↔ e.sameMatter = true ∧ e.conditions check_8449a2a20fc1_32.scope = .yes ∧
    e.identity check_8449a2a20fc1_32.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_8449a2a20fc1_32.office check_8449a2a20fc1_32.task = .yes ∧
    e.recorded check_8449a2a20fc1_32.office check_8449a2a20fc1_32.task = .yes ∧ routeCheck check_8449a2a20fc1_32.route e = .yes :=
  completed_iff check_8449a2a20fc1_32 e
example : tests check_8449a2a20fc1_32 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement
