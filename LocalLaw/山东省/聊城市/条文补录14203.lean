import LocalLaw.NamedOffices

/- 明示经办主体及事项的局部核对。共同条件和例外须先确认。列明多个机关时按原文整体核实分工。
批准、决定和协同办理分支还须分别核对实际结果或参与。其余事项依完整原文核对办理记录。
本组不推定专属职权、替代授权或办理结果的法律效力。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.NamedOffices

/- 《聊城市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0242d901c6ace
原文节选
第三十三条（节选）　具体实施办法由市、县（市、区）人民政府组织制定。
指定主体实际经办的核对
-/
def check_f51297b3b9c9_33 : Rule :=
  ⟨"具体实施办法由", "市、县（市、区）人民政府", "组织制定", .routine⟩
theorem rule_f51297b3b9c9_33 (e : Evidence) :
    completed check_f51297b3b9c9_33 e = true ↔ e.sameMatter = true ∧ e.conditions check_f51297b3b9c9_33.scope = .yes ∧
    e.identity check_f51297b3b9c9_33.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_f51297b3b9c9_33.office check_f51297b3b9c9_33.task = .yes ∧
    e.recorded check_f51297b3b9c9_33.office check_f51297b3b9c9_33.task = .yes ∧ routeCheck check_f51297b3b9c9_33.route e = .yes :=
  completed_iff check_f51297b3b9c9_33 e
example : tests check_f51297b3b9c9_33 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement
