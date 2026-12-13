import LocalLaw.NamedOffices

/- 明示经办主体及事项的局部核对。共同条件和例外须先确认。列明多个机关时按原文整体核实分工。
批准、决定和协同办理分支还须分别核对实际结果或参与。其余事项依完整原文核对办理记录。
本组不推定专属职权、替代授权或办理结果的法律效力。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.NamedOffices

/- 《来宾市立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019aa07e194d7306
原文节选
第六十二条（节选）　常务委员会对地方性法规的解释同地方性法规具有同等效力。
指定主体实际经办的核对
-/
def check_7e25c278474b_62 : Rule :=
  ⟨"常务委员会", "常务委员会", "对地方性法规的解释同地方性法规具有同等效力", .routine⟩
theorem rule_7e25c278474b_62 (e : Evidence) :
    completed check_7e25c278474b_62 e = true ↔ e.sameMatter = true ∧ e.conditions check_7e25c278474b_62.scope = .yes ∧
    e.identity check_7e25c278474b_62.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_7e25c278474b_62.office check_7e25c278474b_62.task = .yes ∧
    e.recorded check_7e25c278474b_62.office check_7e25c278474b_62.task = .yes ∧ routeCheck check_7e25c278474b_62.route e = .yes :=
  completed_iff check_7e25c278474b_62 e
example : tests check_7e25c278474b_62 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement
