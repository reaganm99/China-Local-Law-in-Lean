import LocalLaw.NamedOffices

/- 明示经办主体及事项的局部核对。共同条件和例外须先确认。列明多个机关时按原文整体核实分工。
批准、决定和协同办理分支还须分别核对实际结果或参与。其余事项依完整原文核对办理记录。
本组不推定专属职权、替代授权或办理结果的法律效力。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.NamedOffices

/- 《商丘市农田机井沟渠管护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a76f4bf5a2049
原文节选
第十二条（节选）　市人民政府协调跨县（市）、区、跨部门管理的沟渠及其配套设施管护工作。
指定主体实际经办的核对
-/
def check_436f31576348_12 : Rule :=
  ⟨"市人民政府", "市人民政府", "协调跨县（市）、区、跨部门管理的沟渠及其配套设施管护工作", .routine⟩
theorem rule_436f31576348_12 (e : Evidence) :
    completed check_436f31576348_12 e = true ↔ e.sameMatter = true ∧ e.conditions check_436f31576348_12.scope = .yes ∧
    e.identity check_436f31576348_12.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_436f31576348_12.office check_436f31576348_12.task = .yes ∧
    e.recorded check_436f31576348_12.office check_436f31576348_12.task = .yes ∧ routeCheck check_436f31576348_12.route e = .yes :=
  completed_iff check_436f31576348_12 e
example : tests check_436f31576348_12 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement
