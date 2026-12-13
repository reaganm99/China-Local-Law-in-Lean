import LocalLaw.NamedOffices

/- 明示经办主体及事项的局部核对。共同条件和例外须先确认。列明多个机关时按原文整体核实分工。
批准、决定和协同办理分支还须分别核对实际结果或参与。其余事项依完整原文核对办理记录。
本组不推定专属职权、替代授权或办理结果的法律效力。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.NamedOffices

/- 《白银市农作物秸秆露天禁烧和利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0426428225f9f
原文节选
第八条（节选）　市、县（区）人民政府建立农作物秸秆露天禁烧和利用工作联席会议制度，协调解决农作物秸秆露天禁烧和利用工作中的重大问题。
指定主体实际经办的核对
-/
def check_16ae6e7e3757_8 : Rule :=
  ⟨"市、县（区）人民政府", "市、县（区）人民政府", "建立农作物秸秆露天禁烧和利用工作联席会议制度，协调解决农作物秸秆露天禁烧和利用工作中的重大问题", .routine⟩
theorem rule_16ae6e7e3757_8 (e : Evidence) :
    completed check_16ae6e7e3757_8 e = true ↔ e.sameMatter = true ∧ e.conditions check_16ae6e7e3757_8.scope = .yes ∧
    e.identity check_16ae6e7e3757_8.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_16ae6e7e3757_8.office check_16ae6e7e3757_8.task = .yes ∧
    e.recorded check_16ae6e7e3757_8.office check_16ae6e7e3757_8.task = .yes ∧ routeCheck check_16ae6e7e3757_8.route e = .yes :=
  completed_iff check_16ae6e7e3757_8 e
example : tests check_16ae6e7e3757_8 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement
