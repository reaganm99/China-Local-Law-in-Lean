import LocalLaw.NamedOffices

/- 明示经办主体及事项的局部核对。共同条件和例外须先确认。列明多个机关时按原文整体核实分工。
批准、决定和协同办理分支还须分别核对实际结果或参与。其余事项依完整原文核对办理记录。
本组不推定专属职权、替代授权或办理结果的法律效力。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.NamedOffices

/- 《厦门市生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a181b2b38720be
原文节选
第四条（节选）　市生态环境主管部门在其职责范围内对全市生态环境保护工作实施统一监督管理。
指定主体实际经办的核对
-/
def check_993539fdd7ec_4 : Rule :=
  ⟨"市生态环境主管部门", "市生态环境主管部门", "在其职责范围内对全市生态环境保护工作实施统一监督管理", .routine⟩
theorem rule_993539fdd7ec_4 (e : Evidence) :
    completed check_993539fdd7ec_4 e = true ↔ e.sameMatter = true ∧ e.conditions check_993539fdd7ec_4.scope = .yes ∧
    e.identity check_993539fdd7ec_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_993539fdd7ec_4.office check_993539fdd7ec_4.task = .yes ∧
    e.recorded check_993539fdd7ec_4.office check_993539fdd7ec_4.task = .yes ∧ routeCheck check_993539fdd7ec_4.route e = .yes :=
  completed_iff check_993539fdd7ec_4 e
example : tests check_993539fdd7ec_4 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement
