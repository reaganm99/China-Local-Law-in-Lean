import LocalLaw.NamedOffices

/- 明示经办主体及事项的局部核对。共同条件和例外须先确认。列明多个机关时按原文整体核实分工。
批准、决定和协同办理分支还须分别核对实际结果或参与。其余事项依完整原文核对办理记录。
本组不推定专属职权、替代授权或办理结果的法律效力。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.NamedOffices

/- 《广安市市容环境卫生条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc4dfc631ed5
原文节选
第九条（节选）　市、县级人民政府对于市容环境卫生工作成绩显著的单位和个人按照国家有关规定给予表彰、奖励。
指定主体实际经办的核对
-/
def check_74345f4028a3_9 : Rule :=
  ⟨"市、县级人民政府", "市、县级人民政府", "对于市容环境卫生工作成绩显著的单位和个人按照国家有关规定给予表彰、奖励", .routine⟩
theorem rule_74345f4028a3_9 (e : Evidence) :
    completed check_74345f4028a3_9 e = true ↔ e.sameMatter = true ∧ e.conditions check_74345f4028a3_9.scope = .yes ∧
    e.identity check_74345f4028a3_9.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_74345f4028a3_9.office check_74345f4028a3_9.task = .yes ∧
    e.recorded check_74345f4028a3_9.office check_74345f4028a3_9.task = .yes ∧ routeCheck check_74345f4028a3_9.route e = .yes :=
  completed_iff check_74345f4028a3_9 e
example : tests check_74345f4028a3_9 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement
