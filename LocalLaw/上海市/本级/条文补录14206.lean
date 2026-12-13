import LocalLaw.NamedOffices

/- 明示经办主体及事项的局部核对。共同条件和例外须先确认。列明多个机关时按原文整体核实分工。
批准、决定和协同办理分支还须分别核对实际结果或参与。其余事项依完整原文核对办理记录。
本组不推定专属职权、替代授权或办理结果的法律效力。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.NamedOffices

/- 《上海市劳动合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ec28ac2bdf
原文节选
第七条（节选）　劳动保障行政部门对劳动合同制度的实施，负有指导和监督检查的职责。
指定主体实际经办的核对
-/
def check_0c5515efa38c_7 : Rule :=
  ⟨"劳动保障行政部门", "劳动保障行政部门", "对劳动合同制度的实施，负有指导和监督检查的职责", .routine⟩
theorem rule_0c5515efa38c_7 (e : Evidence) :
    completed check_0c5515efa38c_7 e = true ↔ e.sameMatter = true ∧ e.conditions check_0c5515efa38c_7.scope = .yes ∧
    e.identity check_0c5515efa38c_7.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_0c5515efa38c_7.office check_0c5515efa38c_7.task = .yes ∧
    e.recorded check_0c5515efa38c_7.office check_0c5515efa38c_7.task = .yes ∧ routeCheck check_0c5515efa38c_7.route e = .yes :=
  completed_iff check_0c5515efa38c_7 e
example : tests check_0c5515efa38c_7 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement
