import LocalLaw.NamedOffices

/- 明示经办主体及事项的局部核对。共同条件和例外须先确认。列明多个机关时按原文整体核实分工。
批准、决定和协同办理分支还须分别核对实际结果或参与。其余事项依完整原文核对办理记录。
本组不推定专属职权、替代授权或办理结果的法律效力。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.NamedOffices

/- 《德州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01742dc86ccd786f
原文节选
第三条（节选）　养犬管理遵循政府部门管理、养犬人自律、基层组织参与、社会公众监督相结合的原则。
指定主体实际经办的核对
-/
def check_8d0b85326c95_3 : Rule :=
  ⟨"养犬管理遵循政府部门", "养犬管理遵循政府部门", "管理、养犬人自律、基层组织参与、社会公众监督相结合的原则", .routine⟩
theorem rule_8d0b85326c95_3 (e : Evidence) :
    completed check_8d0b85326c95_3 e = true ↔ e.sameMatter = true ∧ e.conditions check_8d0b85326c95_3.scope = .yes ∧
    e.identity check_8d0b85326c95_3.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_8d0b85326c95_3.office check_8d0b85326c95_3.task = .yes ∧
    e.recorded check_8d0b85326c95_3.office check_8d0b85326c95_3.task = .yes ∧ routeCheck check_8d0b85326c95_3.route e = .yes :=
  completed_iff check_8d0b85326c95_3 e
example : tests check_8d0b85326c95_3 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement
