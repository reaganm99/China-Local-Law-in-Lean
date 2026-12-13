import LocalLaw.NamedOffices

/- 明示经办主体及事项的局部核对。共同条件和例外须先确认。列明多个机关时按原文整体核实分工。
批准、决定和协同办理分支还须分别核对实际结果或参与。其余事项依完整原文核对办理记录。
本组不推定专属职权、替代授权或办理结果的法律效力。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.NamedOffices

/- 《双鸭山市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7fb7017be2cf84613831
原文节选
第二十一条（节选）　建设单位在物业管理活动中以未售物业业主身份享有相应权利，承担相关义务。
指定主体实际经办的核对
-/
def check_a18a1f7e6601_21 : Rule :=
  ⟨"建设单位", "建设单位", "在物业管理活动中以未售物业业主身份享有相应权利，承担相关义务", .routine⟩
theorem rule_a18a1f7e6601_21 (e : Evidence) :
    completed check_a18a1f7e6601_21 e = true ↔ e.sameMatter = true ∧ e.conditions check_a18a1f7e6601_21.scope = .yes ∧
    e.identity check_a18a1f7e6601_21.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_a18a1f7e6601_21.office check_a18a1f7e6601_21.task = .yes ∧
    e.recorded check_a18a1f7e6601_21.office check_a18a1f7e6601_21.task = .yes ∧ routeCheck check_a18a1f7e6601_21.route e = .yes :=
  completed_iff check_a18a1f7e6601_21 e
example : tests check_a18a1f7e6601_21 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement
