import LocalLaw.NamedOffices

/- 明示经办主体及事项的局部核对。共同条件和例外须先确认。列明多个机关时按原文整体核实分工。
批准、决定和协同办理分支还须分别核对实际结果或参与。其余事项依完整原文核对办理记录。
本组不推定专属职权、替代授权或办理结果的法律效力。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.NamedOffices

/- 《景德镇市陶瓷文化传承创新条例》
https://flk.npc.gov.cn/detail?id=ff8081817cea682c017d090547e4107d
原文节选
第十一条（节选）　市人民政府对陶瓷文化资源实行名录保护。
指定主体实际经办的核对
-/
def check_1b8a3df69929_11 : Rule :=
  ⟨"市人民政府", "市人民政府", "对陶瓷文化资源实行名录保护", .routine⟩
theorem rule_1b8a3df69929_11 (e : Evidence) :
    completed check_1b8a3df69929_11 e = true ↔ e.sameMatter = true ∧ e.conditions check_1b8a3df69929_11.scope = .yes ∧
    e.identity check_1b8a3df69929_11.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_1b8a3df69929_11.office check_1b8a3df69929_11.task = .yes ∧
    e.recorded check_1b8a3df69929_11.office check_1b8a3df69929_11.task = .yes ∧ routeCheck check_1b8a3df69929_11.route e = .yes :=
  completed_iff check_1b8a3df69929_11 e
example : tests check_1b8a3df69929_11 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement
