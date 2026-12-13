import LocalLaw.NamedOffices

/- 明示经办主体及事项的局部核对。共同条件和例外须先确认。列明多个机关时按原文整体核实分工。
批准、决定和协同办理分支还须分别核对实际结果或参与。其余事项依完整原文核对办理记录。
本组不推定专属职权、替代授权或办理结果的法律效力。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.NamedOffices

/- 《昌都市爱国卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401766fedd2f7761b
原文节选
第三条（节选）　爱国卫生工作实行政府组织、属地管理、单位负责、全民参与、科学治理、社会监督的原则。
指定主体实际经办的核对
-/
def check_3f81fb051c07_3 : Rule :=
  ⟨"爱国卫生工作实行政府组织、属地管理、单位", "爱国卫生工作实行政府组织、属地管理、单位", "负责、全民参与、科学治理、社会监督的原则", .routine⟩
theorem rule_3f81fb051c07_3 (e : Evidence) :
    completed check_3f81fb051c07_3 e = true ↔ e.sameMatter = true ∧ e.conditions check_3f81fb051c07_3.scope = .yes ∧
    e.identity check_3f81fb051c07_3.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_3f81fb051c07_3.office check_3f81fb051c07_3.task = .yes ∧
    e.recorded check_3f81fb051c07_3.office check_3f81fb051c07_3.task = .yes ∧ routeCheck check_3f81fb051c07_3.route e = .yes :=
  completed_iff check_3f81fb051c07_3 e
example : tests check_3f81fb051c07_3 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement
