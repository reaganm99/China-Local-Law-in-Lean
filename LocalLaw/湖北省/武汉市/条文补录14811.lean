import LocalLaw.NamedOffices

/- 明示经办主体及事项的局部核对。共同条件和例外须先确认。列明多个机关时按原文整体核实分工。
批准、决定和协同办理分支还须分别核对实际结果或参与。其余事项依完整原文核对办理记录。
本组不推定专属职权、替代授权或办理结果的法律效力。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.NamedOffices

/- 《武汉市控制吸烟条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f2283f98a06e1
原文节选
第二十六条（节选）　民航、铁路管理部门依照国家有关规定，负责民用航空器、火车等公共交通工具及其等候场所等公共场所、工作场所的控制吸烟工作。
指定主体实际经办的核对
-/
def check_a55396d5dbd2_26 : Rule :=
  ⟨"民航、铁路管理部门", "民航、铁路管理部门", "依照国家有关规定，负责民用航空器、火车等公共交通工具及其等候场所等公共场所、工作场所的控制吸烟工作", .routine⟩
theorem rule_a55396d5dbd2_26 (e : Evidence) :
    completed check_a55396d5dbd2_26 e = true ↔ e.sameMatter = true ∧ e.conditions check_a55396d5dbd2_26.scope = .yes ∧
    e.identity check_a55396d5dbd2_26.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_a55396d5dbd2_26.office check_a55396d5dbd2_26.task = .yes ∧
    e.recorded check_a55396d5dbd2_26.office check_a55396d5dbd2_26.task = .yes ∧ routeCheck check_a55396d5dbd2_26.route e = .yes :=
  completed_iff check_a55396d5dbd2_26 e
example : tests check_a55396d5dbd2_26 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement
