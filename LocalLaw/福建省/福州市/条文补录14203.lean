import LocalLaw.NamedOffices

/- 明示经办主体及事项的局部核对。共同条件和例外须先确认。列明多个机关时按原文整体核实分工。
批准、决定和协同办理分支还须分别核对实际结果或参与。其余事项依完整原文核对办理记录。
本组不推定专属职权、替代授权或办理结果的法律效力。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.NamedOffices

/- 《福州市燃气管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285d9a281cd2
原文节选
第六条（节选）　各县(市)的燃气专业规划，由各县(市)燃气行政主管部门组织编制，并按规定程序批准后实施。
指定主体实际经办的核对
-/
def check_101afdfa5aa6_6 : Rule :=
  ⟨"各县(市)的燃气专业规划，由", "各县(市)燃气行政主管部门", "组织编制，并按规定程序批准后实施", .routine⟩
theorem rule_101afdfa5aa6_6 (e : Evidence) :
    completed check_101afdfa5aa6_6 e = true ↔ e.sameMatter = true ∧ e.conditions check_101afdfa5aa6_6.scope = .yes ∧
    e.identity check_101afdfa5aa6_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_101afdfa5aa6_6.office check_101afdfa5aa6_6.task = .yes ∧
    e.recorded check_101afdfa5aa6_6.office check_101afdfa5aa6_6.task = .yes ∧ routeCheck check_101afdfa5aa6_6.route e = .yes :=
  completed_iff check_101afdfa5aa6_6 e
example : tests check_101afdfa5aa6_6 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement
