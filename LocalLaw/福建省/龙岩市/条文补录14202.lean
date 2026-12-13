import LocalLaw.NamedOffices

/- 明示经办主体及事项的局部核对。共同条件和例外须先确认。列明多个机关时按原文整体核实分工。
批准、决定和协同办理分支还须分别核对实际结果或参与。其余事项依完整原文核对办理记录。
本组不推定专属职权、替代授权或办理结果的法律效力。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.NamedOffices

/- 《龙岩市长汀历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401757278f3954077
原文节选
第七条（节选）　长汀历史文化名城保护管理机构设立历史文化名城保护专家委员会。
指定主体实际经办的核对
-/
def check_2a2e8e301f15_7 : Rule :=
  ⟨"长汀历史文化名城保护管理机构", "长汀历史文化名城保护管理机构", "设立历史文化名城保护专家委员会", .routine⟩
theorem rule_2a2e8e301f15_7 (e : Evidence) :
    completed check_2a2e8e301f15_7 e = true ↔ e.sameMatter = true ∧ e.conditions check_2a2e8e301f15_7.scope = .yes ∧
    e.identity check_2a2e8e301f15_7.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_2a2e8e301f15_7.office check_2a2e8e301f15_7.task = .yes ∧
    e.recorded check_2a2e8e301f15_7.office check_2a2e8e301f15_7.task = .yes ∧ routeCheck check_2a2e8e301f15_7.route e = .yes :=
  completed_iff check_2a2e8e301f15_7 e
example : tests check_2a2e8e301f15_7 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement
