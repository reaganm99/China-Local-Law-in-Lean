import LocalLaw.NamedOffices

/- 明示经办主体及事项的局部核对。共同条件和例外须先确认。列明多个机关时按原文整体核实分工。
批准、决定和协同办理分支还须分别核对实际结果或参与。其余事项依完整原文核对办理记录。
本组不推定专属职权、替代授权或办理结果的法律效力。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.NamedOffices

/- 《娄底市孙水河保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a1f317931e19a3
原文节选
第四条（节选）　河长分级分段组织领导本行政区域内孙水河的水污染防治、水环境治理、水域岸线管理、水资源保护等工作。
指定主体实际经办的核对
-/
def check_eda45f650239_4 : Rule :=
  ⟨"河长分级分段组织", "河长分级分段组织", "领导本行政区域内孙水河的水污染防治、水环境治理、水域岸线管理、水资源保护等工作", .routine⟩
theorem rule_eda45f650239_4 (e : Evidence) :
    completed check_eda45f650239_4 e = true ↔ e.sameMatter = true ∧ e.conditions check_eda45f650239_4.scope = .yes ∧
    e.identity check_eda45f650239_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_eda45f650239_4.office check_eda45f650239_4.task = .yes ∧
    e.recorded check_eda45f650239_4.office check_eda45f650239_4.task = .yes ∧ routeCheck check_eda45f650239_4.route e = .yes :=
  completed_iff check_eda45f650239_4 e
example : tests check_eda45f650239_4 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement
