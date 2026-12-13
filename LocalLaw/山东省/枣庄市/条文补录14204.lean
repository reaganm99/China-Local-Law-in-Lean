import LocalLaw.NamedOffices

/- 明示经办主体及事项的局部核对。共同条件和例外须先确认。列明多个机关时按原文整体核实分工。
批准、决定和协同办理分支还须分别核对实际结果或参与。其余事项依完整原文核对办理记录。
本组不推定专属职权、替代授权或办理结果的法律效力。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.NamedOffices

/- 《枣庄市锂电产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189fcabbc7e2786
原文节选
第八条（节选）　产业链链主一般由行业龙头企业担任，引领带动产业链上下游企业协同发展。
指定主体实际经办的核对
-/
def check_b0b9e1d36b95_8 : Rule :=
  ⟨"产业链链主一般由", "行业龙头企业", "担任，引领带动产业链上下游企业协同发展", .routine⟩
theorem rule_b0b9e1d36b95_8 (e : Evidence) :
    completed check_b0b9e1d36b95_8 e = true ↔ e.sameMatter = true ∧ e.conditions check_b0b9e1d36b95_8.scope = .yes ∧
    e.identity check_b0b9e1d36b95_8.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_b0b9e1d36b95_8.office check_b0b9e1d36b95_8.task = .yes ∧
    e.recorded check_b0b9e1d36b95_8.office check_b0b9e1d36b95_8.task = .yes ∧ routeCheck check_b0b9e1d36b95_8.route e = .yes :=
  completed_iff check_b0b9e1d36b95_8 e
example : tests check_b0b9e1d36b95_8 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement
