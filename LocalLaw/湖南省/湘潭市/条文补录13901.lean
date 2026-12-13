import LocalLaw.NamedOffices

/- 明示经办主体及事项的局部核对。共同条件和例外须先确认。列明多个机关时按原文整体核实分工。
批准、决定和协同办理分支还须分别核对实际结果或参与。其余事项依完整原文核对办理记录。
本组不推定专属职权、替代授权或办理结果的法律效力。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.NamedOffices

/- 《湘潭市村庄规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df370176f9cc95e90651
原文节选
第十八条（节选）　各级人民政府按照村庄规划要求引导零星住户向中心镇、中心村或者农村集中居住点有序集聚。
指定主体实际经办的核对
-/
def check_ff5879871bbb_18 : Rule :=
  ⟨"各级人民政府", "各级人民政府", "按照村庄规划要求引导零星住户向中心镇、中心村或者农村集中居住点有序集聚", .routine⟩
theorem rule_ff5879871bbb_18 (e : Evidence) :
    completed check_ff5879871bbb_18 e = true ↔ e.sameMatter = true ∧ e.conditions check_ff5879871bbb_18.scope = .yes ∧
    e.identity check_ff5879871bbb_18.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_ff5879871bbb_18.office check_ff5879871bbb_18.task = .yes ∧
    e.recorded check_ff5879871bbb_18.office check_ff5879871bbb_18.task = .yes ∧ routeCheck check_ff5879871bbb_18.route e = .yes :=
  completed_iff check_ff5879871bbb_18 e
example : tests check_ff5879871bbb_18 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement
