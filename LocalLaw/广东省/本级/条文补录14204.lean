import LocalLaw.NamedOffices

/- 明示经办主体及事项的局部核对。共同条件和例外须先确认。列明多个机关时按原文整体核实分工。
批准、决定和协同办理分支还须分别核对实际结果或参与。其余事项依完整原文核对办理记录。
本组不推定专属职权、替代授权或办理结果的法律效力。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.NamedOffices

/- 《广东省航道管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d4e77113ed
原文节选
第三十六条（节选）　1987年2月12日省人民政府制定的《广东省航道管理办法》同时废止。
指定主体实际经办的核对
-/
def check_07285a1726b2_36 : Rule :=
  ⟨"1987年2月12日省人民政府", "1987年2月12日省人民政府", "制定的《广东省航道管理办法》同时废止", .routine⟩
theorem rule_07285a1726b2_36 (e : Evidence) :
    completed check_07285a1726b2_36 e = true ↔ e.sameMatter = true ∧ e.conditions check_07285a1726b2_36.scope = .yes ∧
    e.identity check_07285a1726b2_36.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_07285a1726b2_36.office check_07285a1726b2_36.task = .yes ∧
    e.recorded check_07285a1726b2_36.office check_07285a1726b2_36.task = .yes ∧ routeCheck check_07285a1726b2_36.route e = .yes :=
  completed_iff check_07285a1726b2_36 e
example : tests check_07285a1726b2_36 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement
