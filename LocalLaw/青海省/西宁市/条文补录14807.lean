import LocalLaw.NamedOffices

/- 明示经办主体及事项的局部核对。共同条件和例外须先确认。列明多个机关时按原文整体核实分工。
批准、决定和协同办理分支还须分别核对实际结果或参与。其余事项依完整原文核对办理记录。
本组不推定专属职权、替代授权或办理结果的法律效力。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.NamedOffices

/- 《西宁市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179f404ed9176fe
原文节选
第二十四条（节选）　遗体存放费、火化费由民政部门承担或者先行垫付。
指定主体实际经办的核对
-/
def check_907ec1880fad_24 : Rule :=
  ⟨"遗体存放费、火化费由", "民政部门", "承担或者先行垫付", .routine⟩
theorem rule_907ec1880fad_24 (e : Evidence) :
    completed check_907ec1880fad_24 e = true ↔ e.sameMatter = true ∧ e.conditions check_907ec1880fad_24.scope = .yes ∧
    e.identity check_907ec1880fad_24.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_907ec1880fad_24.office check_907ec1880fad_24.task = .yes ∧
    e.recorded check_907ec1880fad_24.office check_907ec1880fad_24.task = .yes ∧ routeCheck check_907ec1880fad_24.route e = .yes :=
  completed_iff check_907ec1880fad_24 e
example : tests check_907ec1880fad_24 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement
