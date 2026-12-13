import LocalLaw.NamedOffices

/- 明示经办主体及事项的局部核对。共同条件和例外须先确认。列明多个机关时按原文整体核实分工。
批准、决定和协同办理分支还须分别核对实际结果或参与。其余事项依完整原文核对办理记录。
本组不推定专属职权、替代授权或办理结果的法律效力。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.NamedOffices

/- 《荆门市民用建筑装饰装修管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd2739d018bfebe28172326
原文节选
第四条（节选）　住房和城乡建设主管部门主管民用建筑装饰装修活动的监督管理工作。
指定主体实际经办的核对
-/
def check_b688ea95188a_4 : Rule :=
  ⟨"住房和城乡建设主管部门", "住房和城乡建设主管部门", "主管民用建筑装饰装修活动的监督管理工作", .routine⟩
theorem rule_b688ea95188a_4 (e : Evidence) :
    completed check_b688ea95188a_4 e = true ↔ e.sameMatter = true ∧ e.conditions check_b688ea95188a_4.scope = .yes ∧
    e.identity check_b688ea95188a_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_b688ea95188a_4.office check_b688ea95188a_4.task = .yes ∧
    e.recorded check_b688ea95188a_4.office check_b688ea95188a_4.task = .yes ∧ routeCheck check_b688ea95188a_4.route e = .yes :=
  completed_iff check_b688ea95188a_4 e
example : tests check_b688ea95188a_4 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement
