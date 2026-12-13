import LocalLaw.NamedOffices

/- 明示经办主体及事项的局部核对。共同条件和例外须先确认。列明多个机关时按原文整体核实分工。
批准、决定和协同办理分支还须分别核对实际结果或参与。其余事项依完整原文核对办理记录。
本组不推定专属职权、替代授权或办理结果的法律效力。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.NamedOffices

/- 《郑州市公路路政管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284851cf0760
原文节选
第三十三条（节选）　本条例的具体应用问题由市交通行政管理部门负责解释。
指定主体实际经办的核对
-/
def check_af0f8ff53a8a_33 : Rule :=
  ⟨"本条例的具体应用问题由", "市交通行政管理部门", "负责解释", .routine⟩
theorem rule_af0f8ff53a8a_33 (e : Evidence) :
    completed check_af0f8ff53a8a_33 e = true ↔ e.sameMatter = true ∧ e.conditions check_af0f8ff53a8a_33.scope = .yes ∧
    e.identity check_af0f8ff53a8a_33.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_af0f8ff53a8a_33.office check_af0f8ff53a8a_33.task = .yes ∧
    e.recorded check_af0f8ff53a8a_33.office check_af0f8ff53a8a_33.task = .yes ∧ routeCheck check_af0f8ff53a8a_33.route e = .yes :=
  completed_iff check_af0f8ff53a8a_33 e
example : tests check_af0f8ff53a8a_33 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement
