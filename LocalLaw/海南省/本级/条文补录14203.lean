import LocalLaw.NamedOffices

/- 明示经办主体及事项的局部核对。共同条件和例外须先确认。列明多个机关时按原文整体核实分工。
批准、决定和协同办理分支还须分别核对实际结果或参与。其余事项依完整原文核对办理记录。
本组不推定专属职权、替代授权或办理结果的法律效力。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.NamedOffices

/- 《海南省森林防火条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802a5fc4444
原文节选
第六十一条（节选）　本条例具体应用问题由省人民政府负责解释。
指定主体实际经办的核对
-/
def check_e9152350f818_61 : Rule :=
  ⟨"本条例具体应用问题由", "省人民政府", "负责解释", .routine⟩
theorem rule_e9152350f818_61 (e : Evidence) :
    completed check_e9152350f818_61 e = true ↔ e.sameMatter = true ∧ e.conditions check_e9152350f818_61.scope = .yes ∧
    e.identity check_e9152350f818_61.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_e9152350f818_61.office check_e9152350f818_61.task = .yes ∧
    e.recorded check_e9152350f818_61.office check_e9152350f818_61.task = .yes ∧ routeCheck check_e9152350f818_61.route e = .yes :=
  completed_iff check_e9152350f818_61 e
example : tests check_e9152350f818_61 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement
