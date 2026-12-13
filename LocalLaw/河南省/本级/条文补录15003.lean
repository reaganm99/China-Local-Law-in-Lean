import LocalLaw.NamedOffices

/- 明示经办主体及事项的局部核对。共同条件和例外须先确认。列明多个机关时按原文整体核实分工。
批准、决定和协同办理分支还须分别核对实际结果或参与。其余事项依完整原文核对办理记录。
本组不推定专属职权、替代授权或办理结果的法律效力。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.NamedOffices

/- 《河南省气象条例》
https://flk.npc.gov.cn/detail?id=ff8081817a33336d017a37e4ad6c0753
原文节选
第二十三条（节选）　各级气象主管机构在本级人民政府的领导和协调下，负责人工影响天气的日常管理工作。
指定主体实际经办的核对
-/
def check_62eec632d8a4_23 : Rule :=
  ⟨"各级气象主管机构", "各级气象主管机构", "在本级人民政府的领导和协调下，负责人工影响天气的日常管理工作", .routine⟩
theorem rule_62eec632d8a4_23 (e : Evidence) :
    completed check_62eec632d8a4_23 e = true ↔ e.sameMatter = true ∧ e.conditions check_62eec632d8a4_23.scope = .yes ∧
    e.identity check_62eec632d8a4_23.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_62eec632d8a4_23.office check_62eec632d8a4_23.task = .yes ∧
    e.recorded check_62eec632d8a4_23.office check_62eec632d8a4_23.task = .yes ∧ routeCheck check_62eec632d8a4_23.route e = .yes :=
  completed_iff check_62eec632d8a4_23 e
example : tests check_62eec632d8a4_23 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement
