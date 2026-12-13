import LocalLaw.NamedOffices

/- 明示经办主体及事项的局部核对。共同条件和例外须先确认。列明多个机关时按原文整体核实分工。
批准、决定和协同办理分支还须分别核对实际结果或参与。其余事项依完整原文核对办理记录。
本组不推定专属职权、替代授权或办理结果的法律效力。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.NamedOffices

/- 《曲靖市城市管理综合行政执法条例》
https://flk.npc.gov.cn/detail?id=ff808181799def980179ad35154e1505
原文节选
第四条（节选）　市、县（市、区）人民政府统一领导本辖区的城市管理综合行政执法工作，研究解决城市管理综合行政执法中的重大事项，制定城市管理目标，建立城市管理协调机制，构建全民共建共治共享的城市管理格局。
指定主体实际经办的核对
-/
def check_41f9608dc501_4 : Rule :=
  ⟨"市、县（市、区）人民政府", "市、县（市、区）人民政府", "统一领导本辖区的城市管理综合行政执法工作，研究解决城市管理综合行政执法中的重大事项，制定城市管理目标，建立城市管理协调机制，构建全民共建共治共享的城市管理格局", .routine⟩
theorem rule_41f9608dc501_4 (e : Evidence) :
    completed check_41f9608dc501_4 e = true ↔ e.sameMatter = true ∧ e.conditions check_41f9608dc501_4.scope = .yes ∧
    e.identity check_41f9608dc501_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_41f9608dc501_4.office check_41f9608dc501_4.task = .yes ∧
    e.recorded check_41f9608dc501_4.office check_41f9608dc501_4.task = .yes ∧ routeCheck check_41f9608dc501_4.route e = .yes :=
  completed_iff check_41f9608dc501_4 e
example : tests check_41f9608dc501_4 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement
