import LocalLaw.NamedOffices

/- 明示经办主体及事项的局部核对。共同条件和例外须先确认。列明多个机关时按原文整体核实分工。
批准、决定和协同办理分支还须分别核对实际结果或参与。其余事项依完整原文核对办理记录。
本组不推定专属职权、替代授权或办理结果的法律效力。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.NamedOffices

/- 《漯河市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e1f326f6364
原文节选
第十二条（节选）　运输单位承担散装、流体物料运输作业期间扬尘污染防治的主体责任，落实扬尘污染防治措施。
指定主体实际经办的核对
-/
def check_da13e6aa35ea_12 : Rule :=
  ⟨"运输单位", "运输单位", "承担散装、流体物料运输作业期间扬尘污染防治的主体责任，落实扬尘污染防治措施", .routine⟩
theorem rule_da13e6aa35ea_12 (e : Evidence) :
    completed check_da13e6aa35ea_12 e = true ↔ e.sameMatter = true ∧ e.conditions check_da13e6aa35ea_12.scope = .yes ∧
    e.identity check_da13e6aa35ea_12.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_da13e6aa35ea_12.office check_da13e6aa35ea_12.task = .yes ∧
    e.recorded check_da13e6aa35ea_12.office check_da13e6aa35ea_12.task = .yes ∧ routeCheck check_da13e6aa35ea_12.route e = .yes :=
  completed_iff check_da13e6aa35ea_12 e
example : tests check_da13e6aa35ea_12 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement
