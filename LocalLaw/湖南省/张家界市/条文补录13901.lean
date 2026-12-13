import LocalLaw.NamedOffices

/- 明示经办主体及事项的局部核对。共同条件和例外须先确认。列明多个机关时按原文整体核实分工。
批准、决定和协同办理分支还须分别核对实际结果或参与。其余事项依完整原文核对办理记录。
本组不推定专属职权、替代授权或办理结果的法律效力。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.NamedOffices

/- 《张家界市全域旅游促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d4016855fef9b30e1b
原文节选
第五条（节选）　市、区县旅游主管部门负责旅游市场开拓、旅游资源保护和开发的指导协调、旅游安全监督管理、旅游者合法权益保护，以及对旅游经营活动的指导和监督管理等。
指定主体实际经办的核对
-/
def check_3511dabcf897_5 : Rule :=
  ⟨"市、区县旅游主管部门", "市、区县旅游主管部门", "负责旅游市场开拓、旅游资源保护和开发的指导协调、旅游安全监督管理、旅游者合法权益保护，以及对旅游经营活动的指导和监督管理等", .routine⟩
theorem rule_3511dabcf897_5 (e : Evidence) :
    completed check_3511dabcf897_5 e = true ↔ e.sameMatter = true ∧ e.conditions check_3511dabcf897_5.scope = .yes ∧
    e.identity check_3511dabcf897_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_3511dabcf897_5.office check_3511dabcf897_5.task = .yes ∧
    e.recorded check_3511dabcf897_5.office check_3511dabcf897_5.task = .yes ∧ routeCheck check_3511dabcf897_5.route e = .yes :=
  completed_iff check_3511dabcf897_5 e
example : tests check_3511dabcf897_5 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement
