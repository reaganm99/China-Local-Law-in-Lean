import LocalLaw.NamedOffices

/- 明示经办主体及事项的局部核对。共同条件和例外须先确认。列明多个机关时按原文整体核实分工。
批准、决定和协同办理分支还须分别核对实际结果或参与。其余事项依完整原文核对办理记录。
本组不推定专属职权、替代授权或办理结果的法律效力。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.NamedOffices

/- 《成都市历史建筑和历史文化街区保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf2ab9cd40ae
原文节选
第五十条（节选）　确因历史文化街区保护需要，无法按照标准、规范配置的，由行业主管部门会同规划主管部门制定相应的保障办法。
指定主体共同办理的核对
-/
def check_25e98c4a04dc_50 : Rule :=
  ⟨"确因历史文化街区保护需要，无法按照标准、规范配置的，由", "行业主管部门", "会同规划主管部门制定相应的保障办法", .coordination⟩
theorem rule_25e98c4a04dc_50 (e : Evidence) :
    completed check_25e98c4a04dc_50 e = true ↔ e.sameMatter = true ∧ e.conditions check_25e98c4a04dc_50.scope = .yes ∧
    e.identity check_25e98c4a04dc_50.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_25e98c4a04dc_50.office check_25e98c4a04dc_50.task = .yes ∧
    e.recorded check_25e98c4a04dc_50.office check_25e98c4a04dc_50.task = .yes ∧ routeCheck check_25e98c4a04dc_50.route e = .yes :=
  completed_iff check_25e98c4a04dc_50 e
example : tests check_25e98c4a04dc_50 =
    [true, false, false, false, false, false, false, true, true, false] := by rfl

end LocalLaw.Supplement
