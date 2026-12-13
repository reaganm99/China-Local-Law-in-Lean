import LocalLaw.NamedOffices

/- 明示经办主体及事项的局部核对。共同条件和例外须先确认。列明多个机关时按原文整体核实分工。
批准、决定和协同办理分支还须分别核对实际结果或参与。其余事项依完整原文核对办理记录。
本组不推定专属职权、替代授权或办理结果的法律效力。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.NamedOffices

/- 《池州市古建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283644017d2b649a9f0459
原文节选
第六条（节选）　住房城乡建设部门负责古建筑保护利用的监督管理工作，指导和实施古建筑的结构安全、维修养护等工作。
指定主体实际经办的核对
-/
def check_d8df5b731ae0_6 : Rule :=
  ⟨"住房城乡建设部门", "住房城乡建设部门", "负责古建筑保护利用的监督管理工作，指导和实施古建筑的结构安全、维修养护等工作", .routine⟩
theorem rule_d8df5b731ae0_6 (e : Evidence) :
    completed check_d8df5b731ae0_6 e = true ↔ e.sameMatter = true ∧ e.conditions check_d8df5b731ae0_6.scope = .yes ∧
    e.identity check_d8df5b731ae0_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_d8df5b731ae0_6.office check_d8df5b731ae0_6.task = .yes ∧
    e.recorded check_d8df5b731ae0_6.office check_d8df5b731ae0_6.task = .yes ∧ routeCheck check_d8df5b731ae0_6.route e = .yes :=
  completed_iff check_d8df5b731ae0_6 e
example : tests check_d8df5b731ae0_6 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement
