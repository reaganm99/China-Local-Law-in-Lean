import LocalLaw.NamedOffices

/- 明示经办主体及事项的局部核对。共同条件和例外须先确认。列明多个机关时按原文整体核实分工。
批准、决定和协同办理分支还须分别核对实际结果或参与。其余事项依完整原文核对办理记录。
本组不推定专属职权、替代授权或办理结果的法律效力。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.NamedOffices

/- 《江苏省企业技术进步条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c84ec10931
原文节选
第三十三条（节选）　企业在技术进步活动中采取欺骗手段，通过项目审批、核准、备案，或者取得专项资金、享受优惠政策的，由相关部门依法处理。
指定主体实际经办的核对
-/
def check_7dea78ae7455_33 : Rule :=
  ⟨"企业在技术进步活动中采取欺骗手段，通过项目审批、核准、备案，或者取得专项资金、享受优惠政策的，由", "相关部门", "依法处理", .routine⟩
theorem rule_7dea78ae7455_33 (e : Evidence) :
    completed check_7dea78ae7455_33 e = true ↔ e.sameMatter = true ∧ e.conditions check_7dea78ae7455_33.scope = .yes ∧
    e.identity check_7dea78ae7455_33.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_7dea78ae7455_33.office check_7dea78ae7455_33.task = .yes ∧
    e.recorded check_7dea78ae7455_33.office check_7dea78ae7455_33.task = .yes ∧ routeCheck check_7dea78ae7455_33.route e = .yes :=
  completed_iff check_7dea78ae7455_33 e
example : tests check_7dea78ae7455_33 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《江苏省志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c501777f5a90f7026c
原文节选
第四十五条（节选）　有良好志愿服务记录的志愿者认定标准和认定办法，志愿者因提供志愿服务受伤、致残、死亡的认定办法，由省人民政府民政部门会同有关部门制定。
指定主体共同办理的核对
-/
def check_1baaeea07f40_45 : Rule :=
  ⟨"有良好志愿服务记录的志愿者认定标准和认定办法，志愿者因提供志愿服务受伤、致残、死亡的认定办法，由", "省人民政府民政部门", "会同有关部门制定", .coordination⟩
theorem rule_1baaeea07f40_45 (e : Evidence) :
    completed check_1baaeea07f40_45 e = true ↔ e.sameMatter = true ∧ e.conditions check_1baaeea07f40_45.scope = .yes ∧
    e.identity check_1baaeea07f40_45.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_1baaeea07f40_45.office check_1baaeea07f40_45.task = .yes ∧
    e.recorded check_1baaeea07f40_45.office check_1baaeea07f40_45.task = .yes ∧ routeCheck check_1baaeea07f40_45.route e = .yes :=
  completed_iff check_1baaeea07f40_45 e
example : tests check_1baaeea07f40_45 =
    [true, false, false, false, false, false, false, true, true, false] := by rfl

end LocalLaw.Supplement
