import LocalLaw.NamedOffices

/- 明示经办主体及事项的局部核对。共同条件和例外须先确认。列明多个机关时按原文整体核实分工。
批准、决定和协同办理分支还须分别核对实际结果或参与。其余事项依完整原文核对办理记录。
本组不推定专属职权、替代授权或办理结果的法律效力。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.NamedOffices

/- 《云南省外来投资促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eb60472afc
原文节选
第八条（节选）　省人民政府根据促进外来投资规划适时调整鼓励的投资领域和投资项目，并向社会公布。
指定主体实际经办的核对
-/
def check_29ddc9b31494_8 : Rule :=
  ⟨"省人民政府", "省人民政府", "根据促进外来投资规划适时调整鼓励的投资领域和投资项目，并向社会公布", .routine⟩
theorem rule_29ddc9b31494_8 (e : Evidence) :
    completed check_29ddc9b31494_8 e = true ↔ e.sameMatter = true ∧ e.conditions check_29ddc9b31494_8.scope = .yes ∧
    e.identity check_29ddc9b31494_8.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_29ddc9b31494_8.office check_29ddc9b31494_8.task = .yes ∧
    e.recorded check_29ddc9b31494_8.office check_29ddc9b31494_8.task = .yes ∧ routeCheck check_29ddc9b31494_8.route e = .yes :=
  completed_iff check_29ddc9b31494_8 e
example : tests check_29ddc9b31494_8 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement
