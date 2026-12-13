import LocalLaw.NamedOffices

/- 明示经办主体及事项的局部核对。共同条件和例外须先确认。列明多个机关时按原文整体核实分工。
批准、决定和协同办理分支还须分别核对实际结果或参与。其余事项依完整原文核对办理记录。
本组不推定专属职权、替代授权或办理结果的法律效力。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.NamedOffices

/- 《玉溪市革命遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13416bbee7a89
原文节选
第十一条（节选）　市、县（市、区）人民政府根据革命遗址的历史价值、教育作用、纪念意义和保护现状等，分别确定市级、县级革命遗址保护名录并核定公布。
指定主体实际经办的核对
-/
def check_5db6512e4cd0_11 : Rule :=
  ⟨"市、县（市、区）人民政府", "市、县（市、区）人民政府", "根据革命遗址的历史价值、教育作用、纪念意义和保护现状等，分别确定市级、县级革命遗址保护名录并核定公布", .routine⟩
theorem rule_5db6512e4cd0_11 (e : Evidence) :
    completed check_5db6512e4cd0_11 e = true ↔ e.sameMatter = true ∧ e.conditions check_5db6512e4cd0_11.scope = .yes ∧
    e.identity check_5db6512e4cd0_11.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_5db6512e4cd0_11.office check_5db6512e4cd0_11.task = .yes ∧
    e.recorded check_5db6512e4cd0_11.office check_5db6512e4cd0_11.task = .yes ∧ routeCheck check_5db6512e4cd0_11.route e = .yes :=
  completed_iff check_5db6512e4cd0_11 e
example : tests check_5db6512e4cd0_11 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement
