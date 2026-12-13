import LocalLaw.NamedOffices

/- 明示经办主体及事项的局部核对。共同条件和例外须先确认。列明多个机关时按原文整体核实分工。
批准、决定和协同办理分支还须分别核对实际结果或参与。其余事项依完整原文核对办理记录。
本组不推定专属职权、替代授权或办理结果的法律效力。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.NamedOffices

/- 《许昌市机动车和非道路移动机械排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06f55a3be55b8
原文节选
第六条（节选）　生态环境主管部门对机动车和非道路移动机械排气污染防治实施统一监督管理。
指定主体实际经办的核对
-/
def check_52e7d72d2274_6 : Rule :=
  ⟨"生态环境主管部门", "生态环境主管部门", "对机动车和非道路移动机械排气污染防治实施统一监督管理", .routine⟩
theorem rule_52e7d72d2274_6 (e : Evidence) :
    completed check_52e7d72d2274_6 e = true ↔ e.sameMatter = true ∧ e.conditions check_52e7d72d2274_6.scope = .yes ∧
    e.identity check_52e7d72d2274_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_52e7d72d2274_6.office check_52e7d72d2274_6.task = .yes ∧
    e.recorded check_52e7d72d2274_6.office check_52e7d72d2274_6.task = .yes ∧ routeCheck check_52e7d72d2274_6.route e = .yes :=
  completed_iff check_52e7d72d2274_6 e
example : tests check_52e7d72d2274_6 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement
