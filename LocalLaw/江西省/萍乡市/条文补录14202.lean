import LocalLaw.NamedOffices

/- 明示经办主体及事项的局部核对。共同条件和例外须先确认。列明多个机关时按原文整体核实分工。
批准、决定和协同办理分支还须分别核对实际结果或参与。其余事项依完整原文核对办理记录。
本组不推定专属职权、替代授权或办理结果的法律效力。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.NamedOffices

/- 《萍乡市雷电灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b38aa2686391c
原文节选
第十三条（节选）　公路、水路、铁路、民航、水利、电力、核电、通信等专业建设工程雷电灾害防御管理，由各专业部门负责。
指定主体实际经办的核对
-/
def check_b44bc086ec0b_13 : Rule :=
  ⟨"公路、水路、铁路、民航、水利、电力、核电、通信等专业建设工程雷电灾害防御管理，由", "各专业部门", "负责", .routine⟩
theorem rule_b44bc086ec0b_13 (e : Evidence) :
    completed check_b44bc086ec0b_13 e = true ↔ e.sameMatter = true ∧ e.conditions check_b44bc086ec0b_13.scope = .yes ∧
    e.identity check_b44bc086ec0b_13.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_b44bc086ec0b_13.office check_b44bc086ec0b_13.task = .yes ∧
    e.recorded check_b44bc086ec0b_13.office check_b44bc086ec0b_13.task = .yes ∧ routeCheck check_b44bc086ec0b_13.route e = .yes :=
  completed_iff check_b44bc086ec0b_13 e
example : tests check_b44bc086ec0b_13 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement
