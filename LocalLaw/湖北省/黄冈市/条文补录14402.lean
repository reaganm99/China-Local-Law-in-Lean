import LocalLaw.NamedOffices

/- 明示经办主体及事项的局部核对。共同条件和例外须先确认。列明多个机关时按原文整体核实分工。
批准、决定和协同办理分支还须分别核对实际结果或参与。其余事项依完整原文核对办理记录。
本组不推定专属职权、替代授权或办理结果的法律效力。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.NamedOffices

/- 《黄冈市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cf72d378a1557
原文节选
第三条（节选）　养犬管理实行养犬人自律、政府部门依法监管、基层组织参与、社会公众监督相结合的原则。
指定主体实际经办的核对
-/
def check_e9d04fe8975e_3 : Rule :=
  ⟨"养犬管理实行养犬人自律、政府部门", "养犬管理实行养犬人自律、政府部门", "依法监管、基层组织参与、社会公众监督相结合的原则", .routine⟩
theorem rule_e9d04fe8975e_3 (e : Evidence) :
    completed check_e9d04fe8975e_3 e = true ↔ e.sameMatter = true ∧ e.conditions check_e9d04fe8975e_3.scope = .yes ∧
    e.identity check_e9d04fe8975e_3.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_e9d04fe8975e_3.office check_e9d04fe8975e_3.task = .yes ∧
    e.recorded check_e9d04fe8975e_3.office check_e9d04fe8975e_3.task = .yes ∧ routeCheck check_e9d04fe8975e_3.route e = .yes :=
  completed_iff check_e9d04fe8975e_3 e
example : tests check_e9d04fe8975e_3 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement
