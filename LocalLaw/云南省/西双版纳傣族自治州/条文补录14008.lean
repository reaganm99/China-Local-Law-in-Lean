import LocalLaw.NamedOffices

/- 明示经办主体及事项的局部核对。共同条件和例外须先确认。列明多个机关时按原文整体核实分工。
批准、决定和协同办理分支还须分别核对实际结果或参与。其余事项依完整原文核对办理记录。
本组不推定专属职权、替代授权或办理结果的法律效力。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.NamedOffices

/- 《西双版纳傣族自治州乡村清洁条例》
https://flk.npc.gov.cn/detail?id=ff80818181951ad50181951dd0840064
原文节选
第七条（节选）　自治州、县（市）人民政府农业农村行政主管部门负责乡村清洁工作的统筹协调、服务指导和监督管理。
指定主体实际经办的核对
-/
def check_7444f6a4f3d9_7 : Rule :=
  ⟨"自治州、县（市）人民政府农业农村行政主管部门", "自治州、县（市）人民政府农业农村行政主管部门", "负责乡村清洁工作的统筹协调、服务指导和监督管理", .routine⟩
theorem rule_7444f6a4f3d9_7 (e : Evidence) :
    completed check_7444f6a4f3d9_7 e = true ↔ e.sameMatter = true ∧ e.conditions check_7444f6a4f3d9_7.scope = .yes ∧
    e.identity check_7444f6a4f3d9_7.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_7444f6a4f3d9_7.office check_7444f6a4f3d9_7.task = .yes ∧
    e.recorded check_7444f6a4f3d9_7.office check_7444f6a4f3d9_7.task = .yes ∧ routeCheck check_7444f6a4f3d9_7.route e = .yes :=
  completed_iff check_7444f6a4f3d9_7 e
example : tests check_7444f6a4f3d9_7 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement
