import LocalLaw.NamedOffices

/- 明示经办主体及事项的局部核对。共同条件和例外须先确认。列明多个机关时按原文整体核实分工。
批准、决定和协同办理分支还须分别核对实际结果或参与。其余事项依完整原文核对办理记录。
本组不推定专属职权、替代授权或办理结果的法律效力。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.NamedOffices

/- 《松原市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff80818181a9352f0181b359638b11a3
原文节选
第四条（节选）　爱国卫生工作实行政府主导、属地管理、部门协调、全民参与、科学治理、社会监督的方针。
指定主体实际经办的核对
-/
def check_a3af22f897c6_4 : Rule :=
  ⟨"爱国卫生工作实行政府主导、属地管理、部门", "爱国卫生工作实行政府主导、属地管理、部门", "协调、全民参与、科学治理、社会监督的方针", .routine⟩
theorem rule_a3af22f897c6_4 (e : Evidence) :
    completed check_a3af22f897c6_4 e = true ↔ e.sameMatter = true ∧ e.conditions check_a3af22f897c6_4.scope = .yes ∧
    e.identity check_a3af22f897c6_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_a3af22f897c6_4.office check_a3af22f897c6_4.task = .yes ∧
    e.recorded check_a3af22f897c6_4.office check_a3af22f897c6_4.task = .yes ∧ routeCheck check_a3af22f897c6_4.route e = .yes :=
  completed_iff check_a3af22f897c6_4 e
example : tests check_a3af22f897c6_4 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《松原市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff80818181a9352f0181b359638b11a3
原文节选
第十二条（节选）　市、县（市、区）爱卫会职责由爱卫办或人民政府授权部门组织实施。
指定主体实际经办的核对
-/
def check_a3af22f897c6_12 : Rule :=
  ⟨"市、县（市、区）爱卫会职责由", "爱卫办或人民政府", "授权部门组织实施", .routine⟩
theorem rule_a3af22f897c6_12 (e : Evidence) :
    completed check_a3af22f897c6_12 e = true ↔ e.sameMatter = true ∧ e.conditions check_a3af22f897c6_12.scope = .yes ∧
    e.identity check_a3af22f897c6_12.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_a3af22f897c6_12.office check_a3af22f897c6_12.task = .yes ∧
    e.recorded check_a3af22f897c6_12.office check_a3af22f897c6_12.task = .yes ∧ routeCheck check_a3af22f897c6_12.route e = .yes :=
  completed_iff check_a3af22f897c6_12 e
example : tests check_a3af22f897c6_12 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement
