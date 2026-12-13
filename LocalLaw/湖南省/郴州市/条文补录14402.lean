import LocalLaw.NamedOffices

/- 明示经办主体及事项的局部核对。共同条件和例外须先确认。列明多个机关时按原文整体核实分工。
批准、决定和协同办理分支还须分别核对实际结果或参与。其余事项依完整原文核对办理记录。
本组不推定专属职权、替代授权或办理结果的法律效力。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.NamedOffices

/- 《郴州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a1edb205a81c97
原文节选
第二十七条（节选）　相关单位和部门负责处理不文明行为的举报、投诉，并及时反馈处理结果。
指定主体实际经办的核对
-/
def check_d2315485ce1c_27 : Rule :=
  ⟨"相关单位和部门", "相关单位和部门", "负责处理不文明行为的举报、投诉，并及时反馈处理结果", .routine⟩
theorem rule_d2315485ce1c_27 (e : Evidence) :
    completed check_d2315485ce1c_27 e = true ↔ e.sameMatter = true ∧ e.conditions check_d2315485ce1c_27.scope = .yes ∧
    e.identity check_d2315485ce1c_27.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_d2315485ce1c_27.office check_d2315485ce1c_27.task = .yes ∧
    e.recorded check_d2315485ce1c_27.office check_d2315485ce1c_27.task = .yes ∧ routeCheck check_d2315485ce1c_27.route e = .yes :=
  completed_iff check_d2315485ce1c_27 e
example : tests check_d2315485ce1c_27 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement
