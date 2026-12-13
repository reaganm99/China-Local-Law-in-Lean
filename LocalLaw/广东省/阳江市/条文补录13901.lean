import LocalLaw.NamedOffices

/- 明示经办主体及事项的局部核对。共同条件和例外须先确认。列明多个机关时按原文整体核实分工。
批准、决定和协同办理分支还须分别核对实际结果或参与。其余事项依完整原文核对办理记录。
本组不推定专属职权、替代授权或办理结果的法律效力。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.NamedOffices

/- 《阳江市水产养殖尾水污染防治规定》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194ded876aa037b
原文节选
第二十条（节选）　市人民政府在12345政务服务便民热线开通水产养殖尾水污染防治监督投诉渠道，受理公众对水产养殖尾水污染的投诉和举报。
指定主体实际经办的核对
-/
def check_9c88f3b46281_20 : Rule :=
  ⟨"市人民政府", "市人民政府", "在12345政务服务便民热线开通水产养殖尾水污染防治监督投诉渠道，受理公众对水产养殖尾水污染的投诉和举报", .routine⟩
theorem rule_9c88f3b46281_20 (e : Evidence) :
    completed check_9c88f3b46281_20 e = true ↔ e.sameMatter = true ∧ e.conditions check_9c88f3b46281_20.scope = .yes ∧
    e.identity check_9c88f3b46281_20.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_9c88f3b46281_20.office check_9c88f3b46281_20.task = .yes ∧
    e.recorded check_9c88f3b46281_20.office check_9c88f3b46281_20.task = .yes ∧ routeCheck check_9c88f3b46281_20.route e = .yes :=
  completed_iff check_9c88f3b46281_20 e
example : tests check_9c88f3b46281_20 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement
