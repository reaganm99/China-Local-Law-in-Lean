import LocalLaw.NamedOffices

/- 明示经办主体及事项的局部核对。共同条件和例外须先确认。列明多个机关时按原文整体核实分工。
批准、决定和协同办理分支还须分别核对实际结果或参与。其余事项依完整原文核对办理记录。
本组不推定专属职权、替代授权或办理结果的法律效力。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.NamedOffices

/- 《无锡市养犬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612888fea34003
原文节选
第四十五条（节选）　1994年11月4日无锡市人民政府制定的《无锡市犬类管理办法》同时废止。
指定主体实际经办的核对
-/
def check_5109e43796b2_45 : Rule :=
  ⟨"1994年11月4日无锡市人民政府", "1994年11月4日无锡市人民政府", "制定的《无锡市犬类管理办法》同时废止", .routine⟩
theorem rule_5109e43796b2_45 (e : Evidence) :
    completed check_5109e43796b2_45 e = true ↔ e.sameMatter = true ∧ e.conditions check_5109e43796b2_45.scope = .yes ∧
    e.identity check_5109e43796b2_45.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_5109e43796b2_45.office check_5109e43796b2_45.task = .yes ∧
    e.recorded check_5109e43796b2_45.office check_5109e43796b2_45.task = .yes ∧ routeCheck check_5109e43796b2_45.route e = .yes :=
  completed_iff check_5109e43796b2_45 e
example : tests check_5109e43796b2_45 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement
