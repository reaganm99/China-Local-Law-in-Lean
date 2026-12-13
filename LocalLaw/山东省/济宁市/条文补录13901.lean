import LocalLaw.NamedOffices

/- 明示经办主体及事项的局部核对。共同条件和例外须先确认。列明多个机关时按原文整体核实分工。
批准、决定和协同办理分支还须分别核对实际结果或参与。其余事项依完整原文核对办理记录。
本组不推定专属职权、替代授权或办理结果的法律效力。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.NamedOffices

/- 《济宁市古树名木保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016bac552dbd2ab0
原文节选
第五条（节选）　市、县（市、区）人民政府领导本行政区域古树名木保护管理工作。
指定主体实际经办的核对
-/
def check_e692d64eda79_5 : Rule :=
  ⟨"市、县（市、区）人民政府", "市、县（市、区）人民政府", "领导本行政区域古树名木保护管理工作", .routine⟩
theorem rule_e692d64eda79_5 (e : Evidence) :
    completed check_e692d64eda79_5 e = true ↔ e.sameMatter = true ∧ e.conditions check_e692d64eda79_5.scope = .yes ∧
    e.identity check_e692d64eda79_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_e692d64eda79_5.office check_e692d64eda79_5.task = .yes ∧
    e.recorded check_e692d64eda79_5.office check_e692d64eda79_5.task = .yes ∧ routeCheck check_e692d64eda79_5.route e = .yes :=
  completed_iff check_e692d64eda79_5 e
example : tests check_e692d64eda79_5 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement
