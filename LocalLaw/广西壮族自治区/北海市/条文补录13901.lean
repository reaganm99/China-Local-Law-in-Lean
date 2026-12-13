import LocalLaw.NamedOffices

/- 明示经办主体及事项的局部核对。共同条件和例外须先确认。列明多个机关时按原文整体核实分工。
批准、决定和协同办理分支还须分别核对实际结果或参与。其余事项依完整原文核对办理记录。
本组不推定专属职权、替代授权或办理结果的法律效力。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.NamedOffices

/- 《北海市重点历史文化街区保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb67fb081801680c30adf3004c
原文节选
第七条（节选）　市人民政府设立重点历史文化街区保护专家咨询委员会，参与制定、审查涉及重点历史文化街区保护相关的重大策略、规划、项目等事项，针对保护与建设中的重大问题提供咨询意见。
指定主体实际经办的核对
-/
def check_8ac48433caf4_7 : Rule :=
  ⟨"市人民政府", "市人民政府", "设立重点历史文化街区保护专家咨询委员会，参与制定、审查涉及重点历史文化街区保护相关的重大策略、规划、项目等事项，针对保护与建设中的重大问题提供咨询意见", .routine⟩
theorem rule_8ac48433caf4_7 (e : Evidence) :
    completed check_8ac48433caf4_7 e = true ↔ e.sameMatter = true ∧ e.conditions check_8ac48433caf4_7.scope = .yes ∧
    e.identity check_8ac48433caf4_7.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_8ac48433caf4_7.office check_8ac48433caf4_7.task = .yes ∧
    e.recorded check_8ac48433caf4_7.office check_8ac48433caf4_7.task = .yes ∧ routeCheck check_8ac48433caf4_7.route e = .yes :=
  completed_iff check_8ac48433caf4_7 e
example : tests check_8ac48433caf4_7 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement
