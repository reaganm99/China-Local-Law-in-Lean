import LocalLaw.NamedOffices

/- 明示经办主体及事项的局部核对。共同条件和例外须先确认。列明多个机关时按原文整体核实分工。
批准、决定和协同办理分支还须分别核对实际结果或参与。其余事项依完整原文核对办理记录。
本组不推定专属职权、替代授权或办理结果的法律效力。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.NamedOffices

/- 《云南省农村公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d90e7a17f2
原文节选
第二十二条（节选）　村道用地范围由村民委员会通过村民会议或者村民代表会议确定。
指定主体实际经办的核对
-/
def check_d68e3d3cfcfe_22 : Rule :=
  ⟨"村道用地范围由", "村民委员会通过村民会议或者村民代表会议", "确定", .routine⟩
theorem rule_d68e3d3cfcfe_22 (e : Evidence) :
    completed check_d68e3d3cfcfe_22 e = true ↔ e.sameMatter = true ∧ e.conditions check_d68e3d3cfcfe_22.scope = .yes ∧
    e.identity check_d68e3d3cfcfe_22.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_d68e3d3cfcfe_22.office check_d68e3d3cfcfe_22.task = .yes ∧
    e.recorded check_d68e3d3cfcfe_22.office check_d68e3d3cfcfe_22.task = .yes ∧ routeCheck check_d68e3d3cfcfe_22.route e = .yes :=
  completed_iff check_d68e3d3cfcfe_22 e
example : tests check_d68e3d3cfcfe_22 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《云南省社会保险费征缴条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612850f71c10b6
原文节选
第十一条（节选）　行政监察机关对社会保险费征缴和社会保险基金监督管理部门的履职情况依法实施监察。
指定主体实际经办的核对
-/
def check_86cf78450574_11 : Rule :=
  ⟨"行政监察机关", "行政监察机关", "对社会保险费征缴和社会保险基金监督管理部门的履职情况依法实施监察", .routine⟩
theorem rule_86cf78450574_11 (e : Evidence) :
    completed check_86cf78450574_11 e = true ↔ e.sameMatter = true ∧ e.conditions check_86cf78450574_11.scope = .yes ∧
    e.identity check_86cf78450574_11.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_86cf78450574_11.office check_86cf78450574_11.task = .yes ∧
    e.recorded check_86cf78450574_11.office check_86cf78450574_11.task = .yes ∧ routeCheck check_86cf78450574_11.route e = .yes :=
  completed_iff check_86cf78450574_11 e
example : tests check_86cf78450574_11 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement
