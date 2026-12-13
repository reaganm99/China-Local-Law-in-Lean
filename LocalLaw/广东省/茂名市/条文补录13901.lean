import LocalLaw.NamedOffices

/- 明示经办主体及事项的局部核对。共同条件和例外须先确认。列明多个机关时按原文整体核实分工。
批准、决定和协同办理分支还须分别核对实际结果或参与。其余事项依完整原文核对办理记录。
本组不推定专属职权、替代授权或办理结果的法律效力。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.NamedOffices

/- 《茂名市古荔枝树保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a20b99abca1bd8
原文节选
第六条（节选）　林业主管部门负责城市绿化用地外的古荔枝树保护工作，城市管理主管部门负责城市绿化用地内的古荔枝树保护工作。
指定主体实际经办的核对
-/
def check_d84363101a41_6 : Rule :=
  ⟨"林业主管部门", "林业主管部门", "负责城市绿化用地外的古荔枝树保护工作，城市管理主管部门负责城市绿化用地内的古荔枝树保护工作", .routine⟩
theorem rule_d84363101a41_6 (e : Evidence) :
    completed check_d84363101a41_6 e = true ↔ e.sameMatter = true ∧ e.conditions check_d84363101a41_6.scope = .yes ∧
    e.identity check_d84363101a41_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_d84363101a41_6.office check_d84363101a41_6.task = .yes ∧
    e.recorded check_d84363101a41_6.office check_d84363101a41_6.task = .yes ∧ routeCheck check_d84363101a41_6.route e = .yes :=
  completed_iff check_d84363101a41_6 e
example : tests check_d84363101a41_6 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement
