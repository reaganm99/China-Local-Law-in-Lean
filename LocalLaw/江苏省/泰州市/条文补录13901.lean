import LocalLaw.NamedOffices

/- 明示经办主体及事项的局部核对。共同条件和例外须先确认。列明多个机关时按原文整体核实分工。
批准、决定和协同办理分支还须分别核对实际结果或参与。其余事项依完整原文核对办理记录。
本组不推定专属职权、替代授权或办理结果的法律效力。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.NamedOffices

/- 《泰州市标准化条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703ccd492855b8
原文节选
第五条（节选）　市、县级市（区）标准化行政主管部门统一管理本行政区域内的标准化工作。
指定主体实际经办的核对
-/
def check_8b345bf64c37_5 : Rule :=
  ⟨"市、县级市（区）标准化行政主管部门", "市、县级市（区）标准化行政主管部门", "统一管理本行政区域内的标准化工作", .routine⟩
theorem rule_8b345bf64c37_5 (e : Evidence) :
    completed check_8b345bf64c37_5 e = true ↔ e.sameMatter = true ∧ e.conditions check_8b345bf64c37_5.scope = .yes ∧
    e.identity check_8b345bf64c37_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_8b345bf64c37_5.office check_8b345bf64c37_5.task = .yes ∧
    e.recorded check_8b345bf64c37_5.office check_8b345bf64c37_5.task = .yes ∧ routeCheck check_8b345bf64c37_5.route e = .yes :=
  completed_iff check_8b345bf64c37_5 e
example : tests check_8b345bf64c37_5 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement
