import LocalLaw.NamedOffices

/- 明示经办主体及事项的局部核对。共同条件和例外须先确认。列明多个机关时按原文整体核实分工。
批准、决定和协同办理分支还须分别核对实际结果或参与。其余事项依完整原文核对办理记录。
本组不推定专属职权、替代授权或办理结果的法律效力。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.NamedOffices

/- 《大连市城市环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101727e4bd6a67ed6
原文节选
第九条（节选）　市及区（市）县人民政府对在环境卫生工作中做出显著成绩的单位和个人给予奖励。
指定主体实际经办的核对
-/
def check_48e1b85af5a7_9 : Rule :=
  ⟨"市及区（市）县人民政府", "市及区（市）县人民政府", "对在环境卫生工作中做出显著成绩的单位和个人给予奖励", .routine⟩
theorem rule_48e1b85af5a7_9 (e : Evidence) :
    completed check_48e1b85af5a7_9 e = true ↔ e.sameMatter = true ∧ e.conditions check_48e1b85af5a7_9.scope = .yes ∧
    e.identity check_48e1b85af5a7_9.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_48e1b85af5a7_9.office check_48e1b85af5a7_9.task = .yes ∧
    e.recorded check_48e1b85af5a7_9.office check_48e1b85af5a7_9.task = .yes ∧ routeCheck check_48e1b85af5a7_9.route e = .yes :=
  completed_iff check_48e1b85af5a7_9 e
example : tests check_48e1b85af5a7_9 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement
