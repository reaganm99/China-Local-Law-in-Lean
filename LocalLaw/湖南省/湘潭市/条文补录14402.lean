import LocalLaw.NamedOffices

/- 明示经办主体及事项的局部核对。共同条件和例外须先确认。列明多个机关时按原文整体核实分工。
批准、决定和协同办理分支还须分别核对实际结果或参与。其余事项依完整原文核对办理记录。
本组不推定专属职权、替代授权或办理结果的法律效力。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.NamedOffices

/- 《湘潭市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016cd64c33c91801
原文节选
第三条（节选）　爱国卫生工作实行政府领导、部门负责、属地管理、科学治理、全民参与、社会监督的原则。
指定主体实际经办的核对
-/
def check_5665a8b31a23_3 : Rule :=
  ⟨"爱国卫生工作实行政府", "爱国卫生工作实行政府", "领导、部门负责、属地管理、科学治理、全民参与、社会监督的原则", .routine⟩
theorem rule_5665a8b31a23_3 (e : Evidence) :
    completed check_5665a8b31a23_3 e = true ↔ e.sameMatter = true ∧ e.conditions check_5665a8b31a23_3.scope = .yes ∧
    e.identity check_5665a8b31a23_3.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_5665a8b31a23_3.office check_5665a8b31a23_3.task = .yes ∧
    e.recorded check_5665a8b31a23_3.office check_5665a8b31a23_3.task = .yes ∧ routeCheck check_5665a8b31a23_3.route e = .yes :=
  completed_iff check_5665a8b31a23_3 e
example : tests check_5665a8b31a23_3 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement
