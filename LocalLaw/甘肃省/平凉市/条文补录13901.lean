import LocalLaw.NamedOffices

/- 明示经办主体及事项的局部核对。共同条件和例外须先确认。列明多个机关时按原文整体核实分工。
批准、决定和协同办理分支还须分别核对实际结果或参与。其余事项依完整原文核对办理记录。
本组不推定专属职权、替代授权或办理结果的法律效力。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.NamedOffices

/- 《平凉市烟花爆竹燃放管理规定》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd0168598177d50e57
原文节选
第四条（节选）　本规定由市人民政府负责组织实施。
指定主体实际经办的核对
-/
def check_aa4beb8c4c6f_4 : Rule :=
  ⟨"本规定由", "市人民政府", "负责组织实施", .routine⟩
theorem rule_aa4beb8c4c6f_4 (e : Evidence) :
    completed check_aa4beb8c4c6f_4 e = true ↔ e.sameMatter = true ∧ e.conditions check_aa4beb8c4c6f_4.scope = .yes ∧
    e.identity check_aa4beb8c4c6f_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_aa4beb8c4c6f_4.office check_aa4beb8c4c6f_4.task = .yes ∧
    e.recorded check_aa4beb8c4c6f_4.office check_aa4beb8c4c6f_4.task = .yes ∧ routeCheck check_aa4beb8c4c6f_4.route e = .yes :=
  completed_iff check_aa4beb8c4c6f_4 e
example : tests check_aa4beb8c4c6f_4 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement
