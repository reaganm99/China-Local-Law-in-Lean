import LocalLaw.NamedOffices

/- 明示经办主体及事项的局部核对。共同条件和例外须先确认。列明多个机关时按原文整体核实分工。
批准、决定和协同办理分支还须分别核对实际结果或参与。其余事项依完整原文核对办理记录。
本组不推定专属职权、替代授权或办理结果的法律效力。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.NamedOffices

/- 《克拉玛依市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197822ca036036a
原文节选
第六条（节选）　商务部门负责组织编制农贸市场专项规划，制定农贸市场建设规范，确定和公布农贸市场名录，指导督促农贸市场建设和升级改造，做好农贸市场重要生活必需品的监测和保障工作。
指定主体实际经办的核对
-/
def check_a2056ca709d1_6 : Rule :=
  ⟨"商务部门", "商务部门", "负责组织编制农贸市场专项规划，制定农贸市场建设规范，确定和公布农贸市场名录，指导督促农贸市场建设和升级改造，做好农贸市场重要生活必需品的监测和保障工作", .routine⟩
theorem rule_a2056ca709d1_6 (e : Evidence) :
    completed check_a2056ca709d1_6 e = true ↔ e.sameMatter = true ∧ e.conditions check_a2056ca709d1_6.scope = .yes ∧
    e.identity check_a2056ca709d1_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_a2056ca709d1_6.office check_a2056ca709d1_6.task = .yes ∧
    e.recorded check_a2056ca709d1_6.office check_a2056ca709d1_6.task = .yes ∧ routeCheck check_a2056ca709d1_6.route e = .yes :=
  completed_iff check_a2056ca709d1_6 e
example : tests check_a2056ca709d1_6 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《克拉玛依市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017698bbf7cc2ab5
原文节选
第五条（节选）　生态环境部门对本辖区内的大气污染防治实施统一监督管理。
指定主体实际经办的核对
-/
def check_d3d6930a6fa9_5 : Rule :=
  ⟨"生态环境部门", "生态环境部门", "对本辖区内的大气污染防治实施统一监督管理", .routine⟩
theorem rule_d3d6930a6fa9_5 (e : Evidence) :
    completed check_d3d6930a6fa9_5 e = true ↔ e.sameMatter = true ∧ e.conditions check_d3d6930a6fa9_5.scope = .yes ∧
    e.identity check_d3d6930a6fa9_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_d3d6930a6fa9_5.office check_d3d6930a6fa9_5.task = .yes ∧
    e.recorded check_d3d6930a6fa9_5.office check_d3d6930a6fa9_5.task = .yes ∧ routeCheck check_d3d6930a6fa9_5.route e = .yes :=
  completed_iff check_d3d6930a6fa9_5 e
example : tests check_d3d6930a6fa9_5 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement
