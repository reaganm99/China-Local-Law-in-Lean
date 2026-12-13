import LocalLaw.NamedOffices

/- 明示经办主体及事项的局部核对。共同条件和例外须先确认。列明多个机关时按原文整体核实分工。
批准、决定和协同办理分支还须分别核对实际结果或参与。其余事项依完整原文核对办理记录。
本组不推定专属职权、替代授权或办理结果的法律效力。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.NamedOffices

/- 《哈密市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b1401881ed3dac149a9
原文节选
第七条（节选）　民政部门负责居家养老服务业务指导、管理和监督工作，建立和完善特殊困难老年人探访关爱服务机制。
指定主体实际经办的核对
-/
def check_794d13e6434f_7 : Rule :=
  ⟨"民政部门", "民政部门", "负责居家养老服务业务指导、管理和监督工作，建立和完善特殊困难老年人探访关爱服务机制", .routine⟩
theorem rule_794d13e6434f_7 (e : Evidence) :
    completed check_794d13e6434f_7 e = true ↔ e.sameMatter = true ∧ e.conditions check_794d13e6434f_7.scope = .yes ∧
    e.identity check_794d13e6434f_7.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_794d13e6434f_7.office check_794d13e6434f_7.task = .yes ∧
    e.recorded check_794d13e6434f_7.office check_794d13e6434f_7.task = .yes ∧ routeCheck check_794d13e6434f_7.route e = .yes :=
  completed_iff check_794d13e6434f_7 e
example : tests check_794d13e6434f_7 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement
