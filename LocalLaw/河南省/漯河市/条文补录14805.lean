import LocalLaw.NamedOffices

/- 明示经办主体及事项的局部核对。共同条件和例外须先确认。列明多个机关时按原文整体核实分工。
批准、决定和协同办理分支还须分别核对实际结果或参与。其余事项依完整原文核对办理记录。
本组不推定专属职权、替代授权或办理结果的法律效力。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.NamedOffices

/- 《漯河市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff808181798d7c3f01799dae2aff0d7a
原文节选
第四条（节选）　城乡规划实行政府统一领导、规划部门主管、相关部门配合、社会公众参与的工作机制。
指定主体实际经办的核对
-/
def check_a828623c4362_4 : Rule :=
  ⟨"城乡规划实行政府", "城乡规划实行政府", "统一领导、规划部门主管、相关部门配合、社会公众参与的工作机制", .routine⟩
theorem rule_a828623c4362_4 (e : Evidence) :
    completed check_a828623c4362_4 e = true ↔ e.sameMatter = true ∧ e.conditions check_a828623c4362_4.scope = .yes ∧
    e.identity check_a828623c4362_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_a828623c4362_4.office check_a828623c4362_4.task = .yes ∧
    e.recorded check_a828623c4362_4.office check_a828623c4362_4.task = .yes ∧ routeCheck check_a828623c4362_4.route e = .yes :=
  completed_iff check_a828623c4362_4 e
example : tests check_a828623c4362_4 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《漯河市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff808181798d7c3f01799dae2aff0d7a
原文节选
第十条（节选）　建设项目需要编制修建性详细规划的，由市、县人民政府城乡规划主管部门、镇人民政府或者建设单位依据控制性详细规划、城市设计组织编制。
指定主体实际经办的核对
-/
def check_a828623c4362_10 : Rule :=
  ⟨"建设项目需要编制修建性详细规划的，由", "市、县人民政府城乡规划主管部门、镇人民政府或者建设单位", "依据控制性详细规划、城市设计组织编制", .routine⟩
theorem rule_a828623c4362_10 (e : Evidence) :
    completed check_a828623c4362_10 e = true ↔ e.sameMatter = true ∧ e.conditions check_a828623c4362_10.scope = .yes ∧
    e.identity check_a828623c4362_10.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_a828623c4362_10.office check_a828623c4362_10.task = .yes ∧
    e.recorded check_a828623c4362_10.office check_a828623c4362_10.task = .yes ∧ routeCheck check_a828623c4362_10.route e = .yes :=
  completed_iff check_a828623c4362_10 e
example : tests check_a828623c4362_10 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement
