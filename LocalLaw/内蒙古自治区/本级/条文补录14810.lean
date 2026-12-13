import LocalLaw.NamedOffices

/- 明示经办主体及事项的局部核对。共同条件和例外须先确认。列明多个机关时按原文整体核实分工。
批准、决定和协同办理分支还须分别核对实际结果或参与。其余事项依完整原文核对办理记录。
本组不推定专属职权、替代授权或办理结果的法律效力。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.NamedOffices

/- 《内蒙古自治区专利促进与保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b50bf9bf977e4
原文节选
第三十四条（节选）　自治区人民政府管理专利工作的部门负责对自治区范围内重大、复杂、有较大影响的专利侵权纠纷案件进行行政裁决。
指定主体实际经办的核对
-/
def check_732d5ae21aba_34 : Rule :=
  ⟨"自治区人民政府", "自治区人民政府", "管理专利工作的部门负责对自治区范围内重大、复杂、有较大影响的专利侵权纠纷案件进行行政裁决", .routine⟩
theorem rule_732d5ae21aba_34 (e : Evidence) :
    completed check_732d5ae21aba_34 e = true ↔ e.sameMatter = true ∧ e.conditions check_732d5ae21aba_34.scope = .yes ∧
    e.identity check_732d5ae21aba_34.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_732d5ae21aba_34.office check_732d5ae21aba_34.task = .yes ∧
    e.recorded check_732d5ae21aba_34.office check_732d5ae21aba_34.task = .yes ∧ routeCheck check_732d5ae21aba_34.route e = .yes :=
  completed_iff check_732d5ae21aba_34 e
example : tests check_732d5ae21aba_34 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement
