import LocalLaw.NamedOffices

/- 明示经办主体及事项的局部核对。共同条件和例外须先确认。列明多个机关时按原文整体核实分工。
批准、决定和协同办理分支还须分别核对实际结果或参与。其余事项依完整原文核对办理记录。
本组不推定专属职权、替代授权或办理结果的法律效力。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.NamedOffices

/- 《珠海市水上交通安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3287a2229
原文节选
第十五条（节选）　海事机构依法对所辖水域渡船实施安全监管。
指定主体实际经办的核对
-/
def check_3c4dcfe661fa_15 : Rule :=
  ⟨"海事机构", "海事机构", "依法对所辖水域渡船实施安全监管", .routine⟩
theorem rule_3c4dcfe661fa_15 (e : Evidence) :
    completed check_3c4dcfe661fa_15 e = true ↔ e.sameMatter = true ∧ e.conditions check_3c4dcfe661fa_15.scope = .yes ∧
    e.identity check_3c4dcfe661fa_15.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_3c4dcfe661fa_15.office check_3c4dcfe661fa_15.task = .yes ∧
    e.recorded check_3c4dcfe661fa_15.office check_3c4dcfe661fa_15.task = .yes ∧ routeCheck check_3c4dcfe661fa_15.route e = .yes :=
  completed_iff check_3c4dcfe661fa_15 e
example : tests check_3c4dcfe661fa_15 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement
