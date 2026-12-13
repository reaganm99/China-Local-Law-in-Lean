import LocalLaw.NamedOffices

/- 明示经办主体及事项的局部核对。共同条件和例外须先确认。列明多个机关时按原文整体核实分工。
批准、决定和协同办理分支还须分别核对实际结果或参与。其余事项依完整原文核对办理记录。
本组不推定专属职权、替代授权或办理结果的法律效力。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.NamedOffices

/- 《巴中市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0478162833729
原文节选
第五条（节选）　生态环境主管部门对本行政区域内的扬尘污染防治实施统一监督管理，协调其他相关部门加强扬尘污染防治监督管理。
指定主体实际经办的核对
-/
def check_8e7a61b3b04c_5 : Rule :=
  ⟨"生态环境主管部门", "生态环境主管部门", "对本行政区域内的扬尘污染防治实施统一监督管理，协调其他相关部门加强扬尘污染防治监督管理", .routine⟩
theorem rule_8e7a61b3b04c_5 (e : Evidence) :
    completed check_8e7a61b3b04c_5 e = true ↔ e.sameMatter = true ∧ e.conditions check_8e7a61b3b04c_5.scope = .yes ∧
    e.identity check_8e7a61b3b04c_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_8e7a61b3b04c_5.office check_8e7a61b3b04c_5.task = .yes ∧
    e.recorded check_8e7a61b3b04c_5.office check_8e7a61b3b04c_5.task = .yes ∧ routeCheck check_8e7a61b3b04c_5.route e = .yes :=
  completed_iff check_8e7a61b3b04c_5 e
example : tests check_8e7a61b3b04c_5 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement
