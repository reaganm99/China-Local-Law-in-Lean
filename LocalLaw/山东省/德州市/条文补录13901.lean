import LocalLaw.NamedOffices

/- 明示经办主体及事项的局部核对。共同条件和例外须先确认。列明多个机关时按原文整体核实分工。
批准、决定和协同办理分支还须分别核对实际结果或参与。其余事项依完整原文核对办理记录。
本组不推定专属职权、替代授权或办理结果的法律效力。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.NamedOffices

/- 《德州市文物保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd01686003a03612ff
原文节选
第六条（节选）　市、县（市、区）文物行政部门对本行政区域内文物保护工作实施监督管理。
指定主体实际经办的核对
-/
def check_493a620375db_6 : Rule :=
  ⟨"市、县（市、区）文物行政部门", "市、县（市、区）文物行政部门", "对本行政区域内文物保护工作实施监督管理", .routine⟩
theorem rule_493a620375db_6 (e : Evidence) :
    completed check_493a620375db_6 e = true ↔ e.sameMatter = true ∧ e.conditions check_493a620375db_6.scope = .yes ∧
    e.identity check_493a620375db_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_493a620375db_6.office check_493a620375db_6.task = .yes ∧
    e.recorded check_493a620375db_6.office check_493a620375db_6.task = .yes ∧ routeCheck check_493a620375db_6.route e = .yes :=
  completed_iff check_493a620375db_6 e
example : tests check_493a620375db_6 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement
