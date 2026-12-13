import LocalLaw.NamedOffices

/- 明示经办主体及事项的局部核对。共同条件和例外须先确认。列明多个机关时按原文整体核实分工。
批准、决定和协同办理分支还须分别核对实际结果或参与。其余事项依完整原文核对办理记录。
本组不推定专属职权、替代授权或办理结果的法律效力。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.NamedOffices

/- 《泰安市献血条例》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8b6b017b6293a8d10a38
原文节选
第二十二条（节选）　4.免费享受每年一次由所在地基层卫生服务机构提供的基本项目健康体检。
指定主体实际经办的核对
-/
def check_9d554cd35a04_22 : Rule :=
  ⟨"4.免费享受每年一次由", "所在地基层卫生服务机构", "提供的基本项目健康体检", .routine⟩
theorem rule_9d554cd35a04_22 (e : Evidence) :
    completed check_9d554cd35a04_22 e = true ↔ e.sameMatter = true ∧ e.conditions check_9d554cd35a04_22.scope = .yes ∧
    e.identity check_9d554cd35a04_22.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_9d554cd35a04_22.office check_9d554cd35a04_22.task = .yes ∧
    e.recorded check_9d554cd35a04_22.office check_9d554cd35a04_22.task = .yes ∧ routeCheck check_9d554cd35a04_22.route e = .yes :=
  completed_iff check_9d554cd35a04_22 e
example : tests check_9d554cd35a04_22 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement
