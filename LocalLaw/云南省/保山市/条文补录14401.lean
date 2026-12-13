import LocalLaw.NamedOffices

/- 明示经办主体及事项的局部核对。共同条件和例外须先确认。列明多个机关时按原文整体核实分工。
批准、决定和协同办理分支还须分别核对实际结果或参与。其余事项依完整原文核对办理记录。
本组不推定专属职权、替代授权或办理结果的法律效力。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.NamedOffices

/- 《保山市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b06f879892f70
原文节选
第六条（节选）　鼓励自然人、法人和非法人组织以捐赠、捐助、举办养老服务机构、提供志愿服务、设立慈善基金等形式参与或者支持养老服务。
指定主体实际经办的核对
-/
def check_a71f237d9f2d_6 : Rule :=
  ⟨"鼓励自然人、法人和非法人", "鼓励自然人、法人和非法人", "组织以捐赠、捐助、举办养老服务机构、提供志愿服务、设立慈善基金等形式参与或者支持养老服务", .routine⟩
theorem rule_a71f237d9f2d_6 (e : Evidence) :
    completed check_a71f237d9f2d_6 e = true ↔ e.sameMatter = true ∧ e.conditions check_a71f237d9f2d_6.scope = .yes ∧
    e.identity check_a71f237d9f2d_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_a71f237d9f2d_6.office check_a71f237d9f2d_6.task = .yes ∧
    e.recorded check_a71f237d9f2d_6.office check_a71f237d9f2d_6.task = .yes ∧ routeCheck check_a71f237d9f2d_6.route e = .yes :=
  completed_iff check_a71f237d9f2d_6 e
example : tests check_a71f237d9f2d_6 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement
