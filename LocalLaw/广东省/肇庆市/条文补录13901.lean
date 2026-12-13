import LocalLaw.NamedOffices

/- 明示经办主体及事项的局部核对。共同条件和例外须先确认。列明多个机关时按原文整体核实分工。
批准、决定和协同办理分支还须分别核对实际结果或参与。其余事项依完整原文核对办理记录。
本组不推定专属职权、替代授权或办理结果的法律效力。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.NamedOffices

/- 《肇庆市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dd839b292543f
原文节选
第五条（节选）　市、县（市、区）人民政府住房和城乡建设主管部门会同同级文物主管部门，负责本行政区域内历史文化名城的保护和监督管理，并组织实施本条例。
指定主体共同办理的核对
-/
def check_89a2459f3a48_5 : Rule :=
  ⟨"市、县（市、区）人民政府住房和城乡建设主管部门", "市、县（市、区）人民政府住房和城乡建设主管部门", "会同同级文物主管部门，负责本行政区域内历史文化名城的保护和监督管理，并组织实施本条例", .coordination⟩
theorem rule_89a2459f3a48_5 (e : Evidence) :
    completed check_89a2459f3a48_5 e = true ↔ e.sameMatter = true ∧ e.conditions check_89a2459f3a48_5.scope = .yes ∧
    e.identity check_89a2459f3a48_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_89a2459f3a48_5.office check_89a2459f3a48_5.task = .yes ∧
    e.recorded check_89a2459f3a48_5.office check_89a2459f3a48_5.task = .yes ∧ routeCheck check_89a2459f3a48_5.route e = .yes :=
  completed_iff check_89a2459f3a48_5 e
example : tests check_89a2459f3a48_5 =
    [true, false, false, false, false, false, false, true, true, false] := by rfl

end LocalLaw.Supplement
