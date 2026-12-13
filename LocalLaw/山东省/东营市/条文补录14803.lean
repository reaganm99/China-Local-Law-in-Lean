import LocalLaw.NamedOffices

/- 明示经办主体及事项的局部核对。共同条件和例外须先确认。列明多个机关时按原文整体核实分工。
批准、决定和协同办理分支还须分别核对实际结果或参与。其余事项依完整原文核对办理记录。
本组不推定专属职权、替代授权或办理结果的法律效力。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.NamedOffices

/- 《东营市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019648262ec8248c
原文节选
第十一条（节选）　市人民代表大会制定和修改本市行政区域特别重大事项的地方性法规。
指定主体实际经办的核对
-/
def check_797c8ad1598d_11 : Rule :=
  ⟨"市人民代表大会", "市人民代表大会", "制定和修改本市行政区域特别重大事项的地方性法规", .routine⟩
theorem rule_797c8ad1598d_11 (e : Evidence) :
    completed check_797c8ad1598d_11 e = true ↔ e.sameMatter = true ∧ e.conditions check_797c8ad1598d_11.scope = .yes ∧
    e.identity check_797c8ad1598d_11.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_797c8ad1598d_11.office check_797c8ad1598d_11.task = .yes ∧
    e.recorded check_797c8ad1598d_11.office check_797c8ad1598d_11.task = .yes ∧ routeCheck check_797c8ad1598d_11.route e = .yes :=
  completed_iff check_797c8ad1598d_11 e
example : tests check_797c8ad1598d_11 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement
