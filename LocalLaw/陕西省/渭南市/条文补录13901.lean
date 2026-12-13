import LocalLaw.NamedOffices

/- 明示经办主体及事项的局部核对。共同条件和例外须先确认。列明多个机关时按原文整体核实分工。
批准、决定和协同办理分支还须分别核对实际结果或参与。其余事项依完整原文核对办理记录。
本组不推定专属职权、替代授权或办理结果的法律效力。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.NamedOffices

/- 《渭南市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fd665827038a5
原文节选
第四条（节选）　市、县（市、区）生态环境行政主管部门依法对饮用水水源地保护实施统一监督管理，拟定饮用水水源地保护区和保护范围的划定方案。
指定主体实际经办的核对
-/
def check_a51a1a7c7a97_4 : Rule :=
  ⟨"市、县（市、区）生态环境行政主管部门", "市、县（市、区）生态环境行政主管部门", "依法对饮用水水源地保护实施统一监督管理，拟定饮用水水源地保护区和保护范围的划定方案", .routine⟩
theorem rule_a51a1a7c7a97_4 (e : Evidence) :
    completed check_a51a1a7c7a97_4 e = true ↔ e.sameMatter = true ∧ e.conditions check_a51a1a7c7a97_4.scope = .yes ∧
    e.identity check_a51a1a7c7a97_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_a51a1a7c7a97_4.office check_a51a1a7c7a97_4.task = .yes ∧
    e.recorded check_a51a1a7c7a97_4.office check_a51a1a7c7a97_4.task = .yes ∧ routeCheck check_a51a1a7c7a97_4.route e = .yes :=
  completed_iff check_a51a1a7c7a97_4 e
example : tests check_a51a1a7c7a97_4 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement
