import LocalLaw.NamedOffices

/- 明示经办主体及事项的局部核对。共同条件和例外须先确认。列明多个机关时按原文整体核实分工。
批准、决定和协同办理分支还须分别核对实际结果或参与。其余事项依完整原文核对办理记录。
本组不推定专属职权、替代授权或办理结果的法律效力。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.NamedOffices

/- 《果洛藏族自治州全域无垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a04797309208ee
原文节选
第五条（节选）　州、县人民政府负责本行政区域内城乡垃圾的管理工作。
指定主体实际经办的核对
-/
def check_1710a407b6c0_5 : Rule :=
  ⟨"州、县人民政府", "州、县人民政府", "负责本行政区域内城乡垃圾的管理工作", .routine⟩
theorem rule_1710a407b6c0_5 (e : Evidence) :
    completed check_1710a407b6c0_5 e = true ↔ e.sameMatter = true ∧ e.conditions check_1710a407b6c0_5.scope = .yes ∧
    e.identity check_1710a407b6c0_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_1710a407b6c0_5.office check_1710a407b6c0_5.task = .yes ∧
    e.recorded check_1710a407b6c0_5.office check_1710a407b6c0_5.task = .yes ∧ routeCheck check_1710a407b6c0_5.route e = .yes :=
  completed_iff check_1710a407b6c0_5 e
example : tests check_1710a407b6c0_5 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement
