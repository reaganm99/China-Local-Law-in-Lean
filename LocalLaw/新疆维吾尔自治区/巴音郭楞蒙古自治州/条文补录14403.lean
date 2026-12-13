import LocalLaw.NamedOffices

/- 明示经办主体及事项的局部核对。共同条件和例外须先确认。列明多个机关时按原文整体核实分工。
批准、决定和协同办理分支还须分别核对实际结果或参与。其余事项依完整原文核对办理记录。
本组不推定专属职权、替代授权或办理结果的法律效力。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.NamedOffices

/- 《巴音郭楞蒙古自治州农田防护林建设保护条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b5001881eb1c9a957a5
原文节选
第六条（节选）　具体办法由自治州林业和草原部门制定。
指定主体实际经办的核对
-/
def check_7174ab8b42b3_6 : Rule :=
  ⟨"具体办法由", "自治州林业和草原部门", "制定", .routine⟩
theorem rule_7174ab8b42b3_6 (e : Evidence) :
    completed check_7174ab8b42b3_6 e = true ↔ e.sameMatter = true ∧ e.conditions check_7174ab8b42b3_6.scope = .yes ∧
    e.identity check_7174ab8b42b3_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_7174ab8b42b3_6.office check_7174ab8b42b3_6.task = .yes ∧
    e.recorded check_7174ab8b42b3_6.office check_7174ab8b42b3_6.task = .yes ∧ routeCheck check_7174ab8b42b3_6.route e = .yes :=
  completed_iff check_7174ab8b42b3_6 e
example : tests check_7174ab8b42b3_6 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement
