import LocalLaw.NamedOffices

/- 明示经办主体及事项的局部核对。共同条件和例外须先确认。列明多个机关时按原文整体核实分工。
批准、决定和协同办理分支还须分别核对实际结果或参与。其余事项依完整原文核对办理记录。
本组不推定专属职权、替代授权或办理结果的法律效力。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.NamedOffices

/- 《西宁市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196cda5087c3883
原文节选
第四条（节选）　市、县（区）人民政府对本行政区域内的大气环境质量负责，将大气污染防治纳入国民经济和社会发展规划，优化产业结构和布局，加大对大气污染防治的财政投入，有计划地控制或者削减重点大气污染物的排放总量。
指定主体实际经办的核对
-/
def check_28e72d5853b2_4 : Rule :=
  ⟨"市、县（区）人民政府", "市、县（区）人民政府", "对本行政区域内的大气环境质量负责，将大气污染防治纳入国民经济和社会发展规划，优化产业结构和布局，加大对大气污染防治的财政投入，有计划地控制或者削减重点大气污染物的排放总量", .routine⟩
theorem rule_28e72d5853b2_4 (e : Evidence) :
    completed check_28e72d5853b2_4 e = true ↔ e.sameMatter = true ∧ e.conditions check_28e72d5853b2_4.scope = .yes ∧
    e.identity check_28e72d5853b2_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_28e72d5853b2_4.office check_28e72d5853b2_4.task = .yes ∧
    e.recorded check_28e72d5853b2_4.office check_28e72d5853b2_4.task = .yes ∧ routeCheck check_28e72d5853b2_4.route e = .yes :=
  completed_iff check_28e72d5853b2_4 e
example : tests check_28e72d5853b2_4 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《西宁市控制吸烟条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179d0b48ae41c71
原文节选
第三条（节选）　本市控制吸烟工作实行政府主导、单位负责、公众参与、社会监督、共同治理的原则。
指定主体实际经办的核对
-/
def check_6468c4915423_3 : Rule :=
  ⟨"本市控制吸烟工作实行政府主导、单位", "本市控制吸烟工作实行政府主导、单位", "负责、公众参与、社会监督、共同治理的原则", .routine⟩
theorem rule_6468c4915423_3 (e : Evidence) :
    completed check_6468c4915423_3 e = true ↔ e.sameMatter = true ∧ e.conditions check_6468c4915423_3.scope = .yes ∧
    e.identity check_6468c4915423_3.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_6468c4915423_3.office check_6468c4915423_3.task = .yes ∧
    e.recorded check_6468c4915423_3.office check_6468c4915423_3.task = .yes ∧ routeCheck check_6468c4915423_3.route e = .yes :=
  completed_iff check_6468c4915423_3 e
example : tests check_6468c4915423_3 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《西宁市湟水流域水生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310194438ef0106e6d
原文节选
第十五条（节选）　市、县（区）人民政府及其林业和草原主管部门会同农业农村主管部门协调湟水流域内草原生态保护和畜牧业发展，结合实际定期核定草原载畜量，落实草畜平衡，科学划定禁牧区，防止超载过牧，避免草地退化，提高草原水源涵养功能。
指定主体共同办理的核对
-/
def check_6ace1ba4279a_15 : Rule :=
  ⟨"市、县（区）人民政府及其林业和草原主管部门", "市、县（区）人民政府及其林业和草原主管部门", "会同农业农村主管部门协调湟水流域内草原生态保护和畜牧业发展，结合实际定期核定草原载畜量，落实草畜平衡，科学划定禁牧区，防止超载过牧，避免草地退化，提高草原水源涵养功能", .coordination⟩
theorem rule_6ace1ba4279a_15 (e : Evidence) :
    completed check_6ace1ba4279a_15 e = true ↔ e.sameMatter = true ∧ e.conditions check_6ace1ba4279a_15.scope = .yes ∧
    e.identity check_6ace1ba4279a_15.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_6ace1ba4279a_15.office check_6ace1ba4279a_15.task = .yes ∧
    e.recorded check_6ace1ba4279a_15.office check_6ace1ba4279a_15.task = .yes ∧ routeCheck check_6ace1ba4279a_15.route e = .yes :=
  completed_iff check_6ace1ba4279a_15 e
example : tests check_6ace1ba4279a_15 =
    [true, false, false, false, false, false, false, true, true, false] := by rfl

end LocalLaw.Supplement
