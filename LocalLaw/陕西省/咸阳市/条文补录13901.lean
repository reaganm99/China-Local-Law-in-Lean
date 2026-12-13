import LocalLaw.NamedOffices

/- 明示经办主体及事项的局部核对。共同条件和例外须先确认。列明多个机关时按原文整体核实分工。
批准、决定和协同办理分支还须分别核对实际结果或参与。其余事项依完整原文核对办理记录。
本组不推定专属职权、替代授权或办理结果的法律效力。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.NamedOffices

/- 《咸阳市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f55477f2848da
原文节选
第十六条（节选）　市、县（市、区）生态环境主管部门负责组织建设与管理大气环境质量和大气污染源监测网，开展大气环境质量和大气污染源监测，统一发布大气环境质量状况公报、大气质量日报等大气环境质量状况信息，每月公布县（市、区）大气环境质量排名。
指定主体实际经办的核对
-/
def check_56768805f4ca_16 : Rule :=
  ⟨"市、县（市、区）生态环境主管部门", "市、县（市、区）生态环境主管部门", "负责组织建设与管理大气环境质量和大气污染源监测网，开展大气环境质量和大气污染源监测，统一发布大气环境质量状况公报、大气质量日报等大气环境质量状况信息，每月公布县（市、区）大气环境质量排名", .routine⟩
theorem rule_56768805f4ca_16 (e : Evidence) :
    completed check_56768805f4ca_16 e = true ↔ e.sameMatter = true ∧ e.conditions check_56768805f4ca_16.scope = .yes ∧
    e.identity check_56768805f4ca_16.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_56768805f4ca_16.office check_56768805f4ca_16.task = .yes ∧
    e.recorded check_56768805f4ca_16.office check_56768805f4ca_16.task = .yes ∧ routeCheck check_56768805f4ca_16.route e = .yes :=
  completed_iff check_56768805f4ca_16 e
example : tests check_56768805f4ca_16 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement
