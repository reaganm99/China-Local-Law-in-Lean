import LocalLaw.NamedOffices

/- 明示经办主体及事项的局部核对。共同条件和例外须先确认。列明多个机关时按原文整体核实分工。
批准、决定和协同办理分支还须分别核对实际结果或参与。其余事项依完整原文核对办理记录。
本组不推定专属职权、替代授权或办理结果的法律效力。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.NamedOffices

/- 《通化市网络虚假信息治理办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01966a78b8f863dc
原文节选
第五条（节选）　网信部门负责网络虚假信息治理的综合协调、监督管理等工作，会同有关部门建立完善信息共享、会商通报、联合执法、案件督办等工作机制和跨区域执法协作机制。
指定主体实际经办的核对
-/
def check_c0d975ff62b2_5 : Rule :=
  ⟨"网信部门", "网信部门", "负责网络虚假信息治理的综合协调、监督管理等工作，会同有关部门建立完善信息共享、会商通报、联合执法、案件督办等工作机制和跨区域执法协作机制", .routine⟩
theorem rule_c0d975ff62b2_5 (e : Evidence) :
    completed check_c0d975ff62b2_5 e = true ↔ e.sameMatter = true ∧ e.conditions check_c0d975ff62b2_5.scope = .yes ∧
    e.identity check_c0d975ff62b2_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_c0d975ff62b2_5.office check_c0d975ff62b2_5.task = .yes ∧
    e.recorded check_c0d975ff62b2_5.office check_c0d975ff62b2_5.task = .yes ∧ routeCheck check_c0d975ff62b2_5.route e = .yes :=
  completed_iff check_c0d975ff62b2_5 e
example : tests check_c0d975ff62b2_5 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement
