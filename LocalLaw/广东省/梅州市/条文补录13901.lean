import LocalLaw.NamedOffices

/- 明示经办主体及事项的局部核对。共同条件和例外须先确认。列明多个机关时按原文整体核实分工。
批准、决定和协同办理分支还须分别核对实际结果或参与。其余事项依完整原文核对办理记录。
本组不推定专属职权、替代授权或办理结果的法律效力。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.NamedOffices

/- 《梅州市森林火源管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b01892e1b7cc1542b
原文节选
第四条（节选）　镇人民政府、街道办事处负责本辖区内的森林火源管理具体工作。
指定主体实际经办的核对
-/
def check_5a80f99b64eb_4 : Rule :=
  ⟨"镇人民政府、街道办事处", "镇人民政府、街道办事处", "负责本辖区内的森林火源管理具体工作", .routine⟩
theorem rule_5a80f99b64eb_4 (e : Evidence) :
    completed check_5a80f99b64eb_4 e = true ↔ e.sameMatter = true ∧ e.conditions check_5a80f99b64eb_4.scope = .yes ∧
    e.identity check_5a80f99b64eb_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_5a80f99b64eb_4.office check_5a80f99b64eb_4.task = .yes ∧
    e.recorded check_5a80f99b64eb_4.office check_5a80f99b64eb_4.task = .yes ∧ routeCheck check_5a80f99b64eb_4.route e = .yes :=
  completed_iff check_5a80f99b64eb_4 e
example : tests check_5a80f99b64eb_4 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement
