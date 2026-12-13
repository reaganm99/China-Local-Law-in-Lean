import LocalLaw.NamedOffices

/- 明示经办主体及事项的局部核对。共同条件和例外须先确认。列明多个机关时按原文整体核实分工。
批准、决定和协同办理分支还须分别核对实际结果或参与。其余事项依完整原文核对办理记录。
本组不推定专属职权、替代授权或办理结果的法律效力。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.NamedOffices

/- 《西安市环境噪声污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01944f1f989f1ca8
原文节选
第四条（节选）　生态环境主管部门对本辖区内的环境噪声污染防治实施统一的监督管理，编制环境噪声污染防治规划，负责工业噪声、建筑施工噪声以及商业、文化娱乐等经营场所固定设备产生噪声的监督管理。
指定主体实际经办的核对
-/
def check_0ca721803c3d_4 : Rule :=
  ⟨"生态环境主管部门", "生态环境主管部门", "对本辖区内的环境噪声污染防治实施统一的监督管理，编制环境噪声污染防治规划，负责工业噪声、建筑施工噪声以及商业、文化娱乐等经营场所固定设备产生噪声的监督管理", .routine⟩
theorem rule_0ca721803c3d_4 (e : Evidence) :
    completed check_0ca721803c3d_4 e = true ↔ e.sameMatter = true ∧ e.conditions check_0ca721803c3d_4.scope = .yes ∧
    e.identity check_0ca721803c3d_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_0ca721803c3d_4.office check_0ca721803c3d_4.task = .yes ∧
    e.recorded check_0ca721803c3d_4.office check_0ca721803c3d_4.task = .yes ∧ routeCheck check_0ca721803c3d_4.route e = .yes :=
  completed_iff check_0ca721803c3d_4 e
example : tests check_0ca721803c3d_4 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement
