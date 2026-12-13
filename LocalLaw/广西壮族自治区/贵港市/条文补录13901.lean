import LocalLaw.NamedOffices

/- 明示经办主体及事项的局部核对。共同条件和例外须先确认。列明多个机关时按原文整体核实分工。
批准、决定和协同办理分支还须分别核对实际结果或参与。其余事项依完整原文核对办理记录。
本组不推定专属职权、替代授权或办理结果的法律效力。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.NamedOffices

/- 《贵港市太平天国金田起义遗址保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01638b2084a54ce4
原文节选
第七条（节选）　县级文物行政部门根据需要指定有关管理机构或者专门人员负责本行政区域内金田起义遗址的日常保护和管理工作。
指定主体实际经办的核对
-/
def check_39860db91a69_7 : Rule :=
  ⟨"县级文物行政部门", "县级文物行政部门", "根据需要指定有关管理机构或者专门人员负责本行政区域内金田起义遗址的日常保护和管理工作", .routine⟩
theorem rule_39860db91a69_7 (e : Evidence) :
    completed check_39860db91a69_7 e = true ↔ e.sameMatter = true ∧ e.conditions check_39860db91a69_7.scope = .yes ∧
    e.identity check_39860db91a69_7.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_39860db91a69_7.office check_39860db91a69_7.task = .yes ∧
    e.recorded check_39860db91a69_7.office check_39860db91a69_7.task = .yes ∧ routeCheck check_39860db91a69_7.route e = .yes :=
  completed_iff check_39860db91a69_7 e
example : tests check_39860db91a69_7 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement
