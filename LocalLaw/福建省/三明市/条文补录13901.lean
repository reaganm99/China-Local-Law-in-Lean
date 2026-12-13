import LocalLaw.NamedOffices

/- 明示经办主体及事项的局部核对。共同条件和例外须先确认。列明多个机关时按原文整体核实分工。
批准、决定和协同办理分支还须分别核对实际结果或参与。其余事项依完整原文核对办理记录。
本组不推定专属职权、替代授权或办理结果的法律效力。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.NamedOffices

/- 《三明市泰宁历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197a068ef637a4e
原文节选
第四条（节选）　市人民政府及其有关主管部门负责指导和监督名城的保护工作，并依法给予相关政策支持。
指定主体实际经办的核对
-/
def check_f75aaeb10db0_4 : Rule :=
  ⟨"市人民政府及其有关主管部门", "市人民政府及其有关主管部门", "负责指导和监督名城的保护工作，并依法给予相关政策支持", .routine⟩
theorem rule_f75aaeb10db0_4 (e : Evidence) :
    completed check_f75aaeb10db0_4 e = true ↔ e.sameMatter = true ∧ e.conditions check_f75aaeb10db0_4.scope = .yes ∧
    e.identity check_f75aaeb10db0_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_f75aaeb10db0_4.office check_f75aaeb10db0_4.task = .yes ∧
    e.recorded check_f75aaeb10db0_4.office check_f75aaeb10db0_4.task = .yes ∧ routeCheck check_f75aaeb10db0_4.route e = .yes :=
  completed_iff check_f75aaeb10db0_4 e
example : tests check_f75aaeb10db0_4 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement
