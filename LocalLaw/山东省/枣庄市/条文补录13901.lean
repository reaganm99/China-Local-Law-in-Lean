import LocalLaw.NamedOffices

/- 明示经办主体及事项的局部核对。共同条件和例外须先确认。列明多个机关时按原文整体核实分工。
批准、决定和协同办理分支还须分别核对实际结果或参与。其余事项依完整原文核对办理记录。
本组不推定专属职权、替代授权或办理结果的法律效力。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.NamedOffices

/- 《枣庄市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f7b7890560e9
原文节选
第十六条（节选）　市人民政府对入选枣庄传统村落名录的村庄给予资金支持，用于传统村落的保护和发展。
指定主体实际经办的核对
-/
def check_0d3a89d2005b_16 : Rule :=
  ⟨"市人民政府", "市人民政府", "对入选枣庄传统村落名录的村庄给予资金支持，用于传统村落的保护和发展", .routine⟩
theorem rule_0d3a89d2005b_16 (e : Evidence) :
    completed check_0d3a89d2005b_16 e = true ↔ e.sameMatter = true ∧ e.conditions check_0d3a89d2005b_16.scope = .yes ∧
    e.identity check_0d3a89d2005b_16.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_0d3a89d2005b_16.office check_0d3a89d2005b_16.task = .yes ∧
    e.recorded check_0d3a89d2005b_16.office check_0d3a89d2005b_16.task = .yes ∧ routeCheck check_0d3a89d2005b_16.route e = .yes :=
  completed_iff check_0d3a89d2005b_16 e
example : tests check_0d3a89d2005b_16 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《枣庄市环城绿道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8b6b017b6299a67f0a62
原文节选
第六条（节选）　镇人民政府、街道办事处在职责范围内做好本辖区内环城绿道相关工作。
指定主体实际经办的核对
-/
def check_dfeeb3f234f6_6 : Rule :=
  ⟨"镇人民政府、街道办事处", "镇人民政府、街道办事处", "在职责范围内做好本辖区内环城绿道相关工作", .routine⟩
theorem rule_dfeeb3f234f6_6 (e : Evidence) :
    completed check_dfeeb3f234f6_6 e = true ↔ e.sameMatter = true ∧ e.conditions check_dfeeb3f234f6_6.scope = .yes ∧
    e.identity check_dfeeb3f234f6_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_dfeeb3f234f6_6.office check_dfeeb3f234f6_6.task = .yes ∧
    e.recorded check_dfeeb3f234f6_6.office check_dfeeb3f234f6_6.task = .yes ∧ routeCheck check_dfeeb3f234f6_6.route e = .yes :=
  completed_iff check_dfeeb3f234f6_6 e
example : tests check_dfeeb3f234f6_6 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement
