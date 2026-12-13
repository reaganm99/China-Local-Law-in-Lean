import LocalLaw.NamedOffices

/- 明示经办主体及事项的局部核对。共同条件和例外须先确认。列明多个机关时按原文整体核实分工。
批准、决定和协同办理分支还须分别核对实际结果或参与。其余事项依完整原文核对办理记录。
本组不推定专属职权、替代授权或办理结果的法律效力。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.NamedOffices

/- 《四川省《中华人民共和国草原法》实施办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d7ae7ec4866
原文节选
第二十九条（节选）　1990年11月7日由省第七届人大常委会公布的《四川省〈中华人民共和国草原法〉实施细则》同时废止。
指定主体实际经办的核对
-/
def check_ab01a316147c_29 : Rule :=
  ⟨"1990年11月7日由", "省第七届人大常委会", "公布的《四川省〈中华人民共和国草原法〉实施细则》同时废止", .routine⟩
theorem rule_ab01a316147c_29 (e : Evidence) :
    completed check_ab01a316147c_29 e = true ↔ e.sameMatter = true ∧ e.conditions check_ab01a316147c_29.scope = .yes ∧
    e.identity check_ab01a316147c_29.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_ab01a316147c_29.office check_ab01a316147c_29.task = .yes ∧
    e.recorded check_ab01a316147c_29.office check_ab01a316147c_29.task = .yes ∧ routeCheck check_ab01a316147c_29.route e = .yes :=
  completed_iff check_ab01a316147c_29 e
example : tests check_ab01a316147c_29 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement
