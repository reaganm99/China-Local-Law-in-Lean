import LocalLaw.NamedOffices

/- 明示经办主体及事项的局部核对。共同条件和例外须先确认。列明多个机关时按原文整体核实分工。
批准、决定和协同办理分支还须分别核对实际结果或参与。其余事项依完整原文核对办理记录。
本组不推定专属职权、替代授权或办理结果的法律效力。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.NamedOffices

/- 《十堰市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e35d49d7158
原文节选
第五条（节选）　市人民政府统一领导全市扬尘污染防治工作，制定扬尘污染防治总体方案，建立部门协调配合和信息共享工作机制，协调解决跨区域的重大防治事项，将扬尘污染防治工作纳入生态环境保护目标责任考核。
指定主体实际经办的核对
-/
def check_9ac9a2dbc9d8_5 : Rule :=
  ⟨"市人民政府", "市人民政府", "统一领导全市扬尘污染防治工作，制定扬尘污染防治总体方案，建立部门协调配合和信息共享工作机制，协调解决跨区域的重大防治事项，将扬尘污染防治工作纳入生态环境保护目标责任考核", .routine⟩
theorem rule_9ac9a2dbc9d8_5 (e : Evidence) :
    completed check_9ac9a2dbc9d8_5 e = true ↔ e.sameMatter = true ∧ e.conditions check_9ac9a2dbc9d8_5.scope = .yes ∧
    e.identity check_9ac9a2dbc9d8_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_9ac9a2dbc9d8_5.office check_9ac9a2dbc9d8_5.task = .yes ∧
    e.recorded check_9ac9a2dbc9d8_5.office check_9ac9a2dbc9d8_5.task = .yes ∧ routeCheck check_9ac9a2dbc9d8_5.route e = .yes :=
  completed_iff check_9ac9a2dbc9d8_5 e
example : tests check_9ac9a2dbc9d8_5 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement
