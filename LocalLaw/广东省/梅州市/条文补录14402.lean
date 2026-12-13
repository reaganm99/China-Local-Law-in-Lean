import LocalLaw.NamedOffices

/- 明示经办主体及事项的局部核对。共同条件和例外须先确认。列明多个机关时按原文整体核实分工。
批准、决定和协同办理分支还须分别核对实际结果或参与。其余事项依完整原文核对办理记录。
本组不推定专属职权、替代授权或办理结果的法律效力。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.NamedOffices

/- 《梅州市客家围龙屋保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cc1d76e5f282a
原文节选
第四条（节选）　市、县级人民政府负责本行政区域内客家围龙屋的保护工作，将客家围龙屋保护纳入本级国民经济和社会发展规划，建立客家围龙屋保护工作责任制和联动工作机制，统筹做好城乡建设发展中客家围龙屋保护工作。
指定主体实际经办的核对
-/
def check_45641bf89798_4 : Rule :=
  ⟨"市、县级人民政府", "市、县级人民政府", "负责本行政区域内客家围龙屋的保护工作，将客家围龙屋保护纳入本级国民经济和社会发展规划，建立客家围龙屋保护工作责任制和联动工作机制，统筹做好城乡建设发展中客家围龙屋保护工作", .routine⟩
theorem rule_45641bf89798_4 (e : Evidence) :
    completed check_45641bf89798_4 e = true ↔ e.sameMatter = true ∧ e.conditions check_45641bf89798_4.scope = .yes ∧
    e.identity check_45641bf89798_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_45641bf89798_4.office check_45641bf89798_4.task = .yes ∧
    e.recorded check_45641bf89798_4.office check_45641bf89798_4.task = .yes ∧ routeCheck check_45641bf89798_4.route e = .yes :=
  completed_iff check_45641bf89798_4 e
example : tests check_45641bf89798_4 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement
