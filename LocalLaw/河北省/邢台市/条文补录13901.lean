import LocalLaw.NamedOffices

/- 明示经办主体及事项的局部核对。共同条件和例外须先确认。列明多个机关时按原文整体核实分工。
批准、决定和协同办理分支还须分别核对实际结果或参与。其余事项依完整原文核对办理记录。
本组不推定专属职权、替代授权或办理结果的法律效力。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.NamedOffices

/- 《邢台市社会信用促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818180929401818aa15b876041
原文节选
第十四条（节选）　法人和非法人组织公共信用信息的归集以统一社会信用代码作为关联匹配信用信息的标识。
指定主体实际经办的核对
-/
def check_14e16e130e0d_14 : Rule :=
  ⟨"法人和非法人", "法人和非法人", "组织公共信用信息的归集以统一社会信用代码作为关联匹配信用信息的标识", .routine⟩
theorem rule_14e16e130e0d_14 (e : Evidence) :
    completed check_14e16e130e0d_14 e = true ↔ e.sameMatter = true ∧ e.conditions check_14e16e130e0d_14.scope = .yes ∧
    e.identity check_14e16e130e0d_14.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_14e16e130e0d_14.office check_14e16e130e0d_14.task = .yes ∧
    e.recorded check_14e16e130e0d_14.office check_14e16e130e0d_14.task = .yes ∧ routeCheck check_14e16e130e0d_14.route e = .yes :=
  completed_iff check_14e16e130e0d_14 e
example : tests check_14e16e130e0d_14 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement
