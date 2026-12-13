import LocalLaw.NamedOffices

/- 明示经办主体及事项的局部核对。共同条件和例外须先确认。列明多个机关时按原文整体核实分工。
批准、决定和协同办理分支还须分别核对实际结果或参与。其余事项依完整原文核对办理记录。
本组不推定专属职权、替代授权或办理结果的法律效力。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.NamedOffices

/- 《成都市《中华人民共和国渔业法》实施办法》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13e5c7c6c381b
原文节选
第六条（节选）　渔业行政主管部门设立渔政监督管理机构。
指定主体实际经办的核对
-/
def check_10943c2a2fd2_6 : Rule :=
  ⟨"渔业行政主管部门", "渔业行政主管部门", "设立渔政监督管理机构", .routine⟩
theorem rule_10943c2a2fd2_6 (e : Evidence) :
    completed check_10943c2a2fd2_6 e = true ↔ e.sameMatter = true ∧ e.conditions check_10943c2a2fd2_6.scope = .yes ∧
    e.identity check_10943c2a2fd2_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_10943c2a2fd2_6.office check_10943c2a2fd2_6.task = .yes ∧
    e.recorded check_10943c2a2fd2_6.office check_10943c2a2fd2_6.task = .yes ∧ routeCheck check_10943c2a2fd2_6.route e = .yes :=
  completed_iff check_10943c2a2fd2_6 e
example : tests check_10943c2a2fd2_6 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement
