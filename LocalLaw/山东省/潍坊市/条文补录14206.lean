import LocalLaw.NamedOffices

/- 明示经办主体及事项的局部核对。共同条件和例外须先确认。列明多个机关时按原文整体核实分工。
批准、决定和协同办理分支还须分别核对实际结果或参与。其余事项依完整原文核对办理记录。
本组不推定专属职权、替代授权或办理结果的法律效力。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.NamedOffices

/- 《潍坊市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f214a63017f24dadc0e1fc2
原文节选
第七十七条（节选）　县（市、区）人民政府物业主管部门为住房和城乡建设主管部门以外的其他部门的，由县（市、区）人民政府确定的其他部门负责本行政区域内物业管理活动的监督管理工作。
指定主体实际经办的核对
-/
def check_979647aa11db_77 : Rule :=
  ⟨"县（市、区）人民政府物业主管部门为住房和城乡建设主管部门以外的其他部门的，由", "县（市、区）人民政府", "确定的其他部门负责本行政区域内物业管理活动的监督管理工作", .routine⟩
theorem rule_979647aa11db_77 (e : Evidence) :
    completed check_979647aa11db_77 e = true ↔ e.sameMatter = true ∧ e.conditions check_979647aa11db_77.scope = .yes ∧
    e.identity check_979647aa11db_77.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_979647aa11db_77.office check_979647aa11db_77.task = .yes ∧
    e.recorded check_979647aa11db_77.office check_979647aa11db_77.task = .yes ∧ routeCheck check_979647aa11db_77.route e = .yes :=
  completed_iff check_979647aa11db_77 e
example : tests check_979647aa11db_77 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement
