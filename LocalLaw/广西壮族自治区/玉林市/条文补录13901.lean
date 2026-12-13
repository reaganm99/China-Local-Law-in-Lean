import LocalLaw.NamedOffices

/- 明示经办主体及事项的局部核对。共同条件和例外须先确认。列明多个机关时按原文整体核实分工。
批准、决定和协同办理分支还须分别核对实际结果或参与。其余事项依完整原文核对办理记录。
本组不推定专属职权、替代授权或办理结果的法律效力。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.NamedOffices

/- 《玉林市法治乡村建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f5ce10ed44196
原文节选
第五条（节选）　市、县（市、区）人民政府司法行政部门负责法治乡村建设中的公共法律服务、行政执法监督、社区矫正等工作，统筹、协调、指导、监督法治宣传教育工作。
指定主体实际经办的核对
-/
def check_64aa5dbb1016_5 : Rule :=
  ⟨"市、县（市、区）人民政府司法行政部门", "市、县（市、区）人民政府司法行政部门", "负责法治乡村建设中的公共法律服务、行政执法监督、社区矫正等工作，统筹、协调、指导、监督法治宣传教育工作", .routine⟩
theorem rule_64aa5dbb1016_5 (e : Evidence) :
    completed check_64aa5dbb1016_5 e = true ↔ e.sameMatter = true ∧ e.conditions check_64aa5dbb1016_5.scope = .yes ∧
    e.identity check_64aa5dbb1016_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_64aa5dbb1016_5.office check_64aa5dbb1016_5.task = .yes ∧
    e.recorded check_64aa5dbb1016_5.office check_64aa5dbb1016_5.task = .yes ∧ routeCheck check_64aa5dbb1016_5.route e = .yes :=
  completed_iff check_64aa5dbb1016_5 e
example : tests check_64aa5dbb1016_5 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement
