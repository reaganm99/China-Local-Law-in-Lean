import LocalLaw.NamedOffices

/- 明示经办主体及事项的局部核对。共同条件和例外须先确认。列明多个机关时按原文整体核实分工。
批准、决定和协同办理分支还须分别核对实际结果或参与。其余事项依完整原文核对办理记录。
本组不推定专属职权、替代授权或办理结果的法律效力。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.NamedOffices

/- 《泰州市献血条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0ac244372932
原文节选
第二十六条（节选）　财政部门对血站承担的免费用血费用给予专项经费补助。
指定主体实际经办的核对
-/
def check_75d69d44958f_26 : Rule :=
  ⟨"财政部门", "财政部门", "对血站承担的免费用血费用给予专项经费补助", .routine⟩
theorem rule_75d69d44958f_26 (e : Evidence) :
    completed check_75d69d44958f_26 e = true ↔ e.sameMatter = true ∧ e.conditions check_75d69d44958f_26.scope = .yes ∧
    e.identity check_75d69d44958f_26.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_75d69d44958f_26.office check_75d69d44958f_26.task = .yes ∧
    e.recorded check_75d69d44958f_26.office check_75d69d44958f_26.task = .yes ∧ routeCheck check_75d69d44958f_26.route e = .yes :=
  completed_iff check_75d69d44958f_26 e
example : tests check_75d69d44958f_26 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement
