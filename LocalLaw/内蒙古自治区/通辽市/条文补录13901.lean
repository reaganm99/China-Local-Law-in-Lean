import LocalLaw.NamedOffices

/- 明示经办主体及事项的局部核对。共同条件和例外须先确认。列明多个机关时按原文整体核实分工。
批准、决定和协同办理分支还须分别核对实际结果或参与。其余事项依完整原文核对办理记录。
本组不推定专属职权、替代授权或办理结果的法律效力。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.NamedOffices

/- 《通辽市校外托管机构管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a29a343731138
原文节选
第四条（节选）　旗县级人民政府建立相应的校外托管机构管理沟通协调机制，统筹本辖区校外托管机构管理工作。
指定主体实际经办的核对
-/
def check_de3ca5baed3b_4 : Rule :=
  ⟨"旗县级人民政府", "旗县级人民政府", "建立相应的校外托管机构管理沟通协调机制，统筹本辖区校外托管机构管理工作", .routine⟩
theorem rule_de3ca5baed3b_4 (e : Evidence) :
    completed check_de3ca5baed3b_4 e = true ↔ e.sameMatter = true ∧ e.conditions check_de3ca5baed3b_4.scope = .yes ∧
    e.identity check_de3ca5baed3b_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_de3ca5baed3b_4.office check_de3ca5baed3b_4.task = .yes ∧
    e.recorded check_de3ca5baed3b_4.office check_de3ca5baed3b_4.task = .yes ∧ routeCheck check_de3ca5baed3b_4.route e = .yes :=
  completed_iff check_de3ca5baed3b_4 e
example : tests check_de3ca5baed3b_4 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement
