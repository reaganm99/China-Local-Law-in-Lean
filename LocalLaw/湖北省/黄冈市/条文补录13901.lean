import LocalLaw.NamedOffices

/- 明示经办主体及事项的局部核对。共同条件和例外须先确认。列明多个机关时按原文整体核实分工。
批准、决定和协同办理分支还须分别核对实际结果或参与。其余事项依完整原文核对办理记录。
本组不推定专属职权、替代授权或办理结果的法律效力。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.NamedOffices

/- 《黄冈市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae1301661381887d0153
原文节选
第四条（节选）　城市管理执法部门负责本行政区域内的城市市容和环境卫生管理工作，负责市容环境卫生联席会议日常工作。
指定主体实际经办的核对
-/
def check_4a8c5ce4c918_4 : Rule :=
  ⟨"城市管理执法部门", "城市管理执法部门", "负责本行政区域内的城市市容和环境卫生管理工作，负责市容环境卫生联席会议日常工作", .routine⟩
theorem rule_4a8c5ce4c918_4 (e : Evidence) :
    completed check_4a8c5ce4c918_4 e = true ↔ e.sameMatter = true ∧ e.conditions check_4a8c5ce4c918_4.scope = .yes ∧
    e.identity check_4a8c5ce4c918_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_4a8c5ce4c918_4.office check_4a8c5ce4c918_4.task = .yes ∧
    e.recorded check_4a8c5ce4c918_4.office check_4a8c5ce4c918_4.task = .yes ∧ routeCheck check_4a8c5ce4c918_4.route e = .yes :=
  completed_iff check_4a8c5ce4c918_4 e
example : tests check_4a8c5ce4c918_4 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement
