import LocalLaw.NamedOffices

/- 明示经办主体及事项的局部核对。共同条件和例外须先确认。列明多个机关时按原文整体核实分工。
批准、决定和协同办理分支还须分别核对实际结果或参与。其余事项依完整原文核对办理记录。
本组不推定专属职权、替代授权或办理结果的法律效力。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.NamedOffices

/- 《驻马店市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=ff8081817a9a3557017aa99101ba4ce0
原文节选
第三十七条（节选）　市人民政府设立的各类开发区管理机构按照授权做好本辖区内中小学校、幼儿园规划建设的相关工作。
指定主体实际经办的核对
-/
def check_2e9d104412a2_37 : Rule :=
  ⟨"市人民政府设立的各类开发区管理机构", "市人民政府设立的各类开发区管理机构", "按照授权做好本辖区内中小学校、幼儿园规划建设的相关工作", .routine⟩
theorem rule_2e9d104412a2_37 (e : Evidence) :
    completed check_2e9d104412a2_37 e = true ↔ e.sameMatter = true ∧ e.conditions check_2e9d104412a2_37.scope = .yes ∧
    e.identity check_2e9d104412a2_37.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_2e9d104412a2_37.office check_2e9d104412a2_37.task = .yes ∧
    e.recorded check_2e9d104412a2_37.office check_2e9d104412a2_37.task = .yes ∧ routeCheck check_2e9d104412a2_37.route e = .yes :=
  completed_iff check_2e9d104412a2_37 e
example : tests check_2e9d104412a2_37 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement
