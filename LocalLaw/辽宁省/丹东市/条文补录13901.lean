import LocalLaw.NamedOffices

/- 明示经办主体及事项的局部核对。共同条件和例外须先确认。列明多个机关时按原文整体核实分工。
批准、决定和协同办理分支还须分别核对实际结果或参与。其余事项依完整原文核对办理记录。
本组不推定专属职权、替代授权或办理结果的法律效力。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.NamedOffices

/- 《丹东市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179c536146d0814
原文节选
第四条（节选）　市、县（市、区）精神文明建设指导委员会领导、统筹推进本行政区域内的文明行为促进工作。
指定主体实际经办的核对
-/
def check_2de90f02b8fc_4 : Rule :=
  ⟨"市、县（市、区）精神文明建设指导委员会", "市、县（市、区）精神文明建设指导委员会", "领导、统筹推进本行政区域内的文明行为促进工作", .routine⟩
theorem rule_2de90f02b8fc_4 (e : Evidence) :
    completed check_2de90f02b8fc_4 e = true ↔ e.sameMatter = true ∧ e.conditions check_2de90f02b8fc_4.scope = .yes ∧
    e.identity check_2de90f02b8fc_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_2de90f02b8fc_4.office check_2de90f02b8fc_4.task = .yes ∧
    e.recorded check_2de90f02b8fc_4.office check_2de90f02b8fc_4.task = .yes ∧ routeCheck check_2de90f02b8fc_4.route e = .yes :=
  completed_iff check_2de90f02b8fc_4 e
example : tests check_2de90f02b8fc_4 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《丹东市红色资源保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8081818f9594d6018fa593879971a0
原文节选
第二十九条（节选）　市文化和旅游主管部门建立文化和旅游领域内红色地名名录，由市民政主管部门负责备案和公告。
指定主体实际经办的核对
-/
def check_c4f8dae6f95c_29 : Rule :=
  ⟨"市文化和旅游主管部门建立文化和旅游领域内红色地名名录，由", "市民政主管部门", "负责备案和公告", .routine⟩
theorem rule_c4f8dae6f95c_29 (e : Evidence) :
    completed check_c4f8dae6f95c_29 e = true ↔ e.sameMatter = true ∧ e.conditions check_c4f8dae6f95c_29.scope = .yes ∧
    e.identity check_c4f8dae6f95c_29.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_c4f8dae6f95c_29.office check_c4f8dae6f95c_29.task = .yes ∧
    e.recorded check_c4f8dae6f95c_29.office check_c4f8dae6f95c_29.task = .yes ∧ routeCheck check_c4f8dae6f95c_29.route e = .yes :=
  completed_iff check_c4f8dae6f95c_29 e
example : tests check_c4f8dae6f95c_29 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement
