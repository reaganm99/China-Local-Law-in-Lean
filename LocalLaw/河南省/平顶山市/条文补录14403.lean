import LocalLaw.NamedOffices

/- 明示经办主体及事项的局部核对。共同条件和例外须先确认。列明多个机关时按原文整体核实分工。
批准、决定和协同办理分支还须分别核对实际结果或参与。其余事项依完整原文核对办理记录。
本组不推定专属职权、替代授权或办理结果的法律效力。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.NamedOffices

/- 《平顶山市汝瓷文化保护条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184d2351b322711
原文节选
第九条（节选）　市和有条件的县（市）、区人民政府设立汝瓷文化保护发展基金。
指定主体实际经办的核对
-/
def check_501c16c9925d_9 : Rule :=
  ⟨"市和有条件的县（市）、区人民政府", "市和有条件的县（市）、区人民政府", "设立汝瓷文化保护发展基金", .routine⟩
theorem rule_501c16c9925d_9 (e : Evidence) :
    completed check_501c16c9925d_9 e = true ↔ e.sameMatter = true ∧ e.conditions check_501c16c9925d_9.scope = .yes ∧
    e.identity check_501c16c9925d_9.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_501c16c9925d_9.office check_501c16c9925d_9.task = .yes ∧
    e.recorded check_501c16c9925d_9.office check_501c16c9925d_9.task = .yes ∧ routeCheck check_501c16c9925d_9.route e = .yes :=
  completed_iff check_501c16c9925d_9 e
example : tests check_501c16c9925d_9 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement
