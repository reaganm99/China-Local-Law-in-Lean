import LocalLaw.NamedOffices

/- 明示经办主体及事项的局部核对。共同条件和例外须先确认。列明多个机关时按原文整体核实分工。
批准、决定和协同办理分支还须分别核对实际结果或参与。其余事项依完整原文核对办理记录。
本组不推定专属职权、替代授权或办理结果的法律效力。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.NamedOffices

/- 《日喀则市河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193c8b6678a1f78
原文节选
第七条（节选）　各级河（湖）长组织领导相应河湖（段）河道采砂管理、保护等工作。
指定主体实际经办的核对
-/
def check_014df20eb905_7 : Rule :=
  ⟨"各级河（湖）长组织", "各级河（湖）长组织", "领导相应河湖（段）河道采砂管理、保护等工作", .routine⟩
theorem rule_014df20eb905_7 (e : Evidence) :
    completed check_014df20eb905_7 e = true ↔ e.sameMatter = true ∧ e.conditions check_014df20eb905_7.scope = .yes ∧
    e.identity check_014df20eb905_7.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_014df20eb905_7.office check_014df20eb905_7.task = .yes ∧
    e.recorded check_014df20eb905_7.office check_014df20eb905_7.task = .yes ∧ routeCheck check_014df20eb905_7.route e = .yes :=
  completed_iff check_014df20eb905_7 e
example : tests check_014df20eb905_7 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement
