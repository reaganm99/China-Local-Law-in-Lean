import LocalLaw.NamedOffices

/- 明示经办主体及事项的局部核对。共同条件和例外须先确认。列明多个机关时按原文整体核实分工。
批准、决定和协同办理分支还须分别核对实际结果或参与。其余事项依完整原文核对办理记录。
本组不推定专属职权、替代授权或办理结果的法律效力。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.NamedOffices

/- 《舟山市网格化服务管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b140187e577d9f15599
原文节选
第十二条（节选）　网格长由乡镇人民政府、街道办事处在村、社区干部中选任。
指定主体实际经办的核对
-/
def check_17ccaf099dbb_12 : Rule :=
  ⟨"网格长由", "乡镇人民政府、街道办事处", "在村、社区干部中选任", .routine⟩
theorem rule_17ccaf099dbb_12 (e : Evidence) :
    completed check_17ccaf099dbb_12 e = true ↔ e.sameMatter = true ∧ e.conditions check_17ccaf099dbb_12.scope = .yes ∧
    e.identity check_17ccaf099dbb_12.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_17ccaf099dbb_12.office check_17ccaf099dbb_12.task = .yes ∧
    e.recorded check_17ccaf099dbb_12.office check_17ccaf099dbb_12.task = .yes ∧ routeCheck check_17ccaf099dbb_12.route e = .yes :=
  completed_iff check_17ccaf099dbb_12 e
example : tests check_17ccaf099dbb_12 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement
