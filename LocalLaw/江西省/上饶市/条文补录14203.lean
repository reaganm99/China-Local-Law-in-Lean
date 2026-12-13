import LocalLaw.NamedOffices

/- 明示经办主体及事项的局部核对。共同条件和例外须先确认。列明多个机关时按原文整体核实分工。
批准、决定和协同办理分支还须分别核对实际结果或参与。其余事项依完整原文核对办理记录。
本组不推定专属职权、替代授权或办理结果的法律效力。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.NamedOffices

/- 《上饶市历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016ab58421200d1a
原文节选
第四十二条（节选）　上饶高新技术开发区等园区的管理机构对辖区内的历史建筑履行本条例规定的乡（镇）人民政府保护和监督管理职责。
指定主体实际经办的核对
-/
def check_1df13cb0f7ea_42 : Rule :=
  ⟨"上饶高新技术开发区等园区的管理机构", "上饶高新技术开发区等园区的管理机构", "对辖区内的历史建筑履行本条例规定的乡（镇）人民政府保护和监督管理职责", .routine⟩
theorem rule_1df13cb0f7ea_42 (e : Evidence) :
    completed check_1df13cb0f7ea_42 e = true ↔ e.sameMatter = true ∧ e.conditions check_1df13cb0f7ea_42.scope = .yes ∧
    e.identity check_1df13cb0f7ea_42.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_1df13cb0f7ea_42.office check_1df13cb0f7ea_42.task = .yes ∧
    e.recorded check_1df13cb0f7ea_42.office check_1df13cb0f7ea_42.task = .yes ∧ routeCheck check_1df13cb0f7ea_42.route e = .yes :=
  completed_iff check_1df13cb0f7ea_42 e
example : tests check_1df13cb0f7ea_42 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement
