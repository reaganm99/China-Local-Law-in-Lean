import LocalLaw.NamedOffices

/- 明示经办主体及事项的局部核对。共同条件和例外须先确认。列明多个机关时按原文整体核实分工。
批准、决定和协同办理分支还须分别核对实际结果或参与。其余事项依完整原文核对办理记录。
本组不推定专属职权、替代授权或办理结果的法律效力。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.NamedOffices

/- 《宜昌市黄柏河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a032c903c81527
原文节选
第八条（节选）　流域内上级人民政府对下级人民政府履行水资源保护和利用、水污染监测和防治、水生态安全、河道和水库岸线管理等流域保护工作职责情况进行考核。
指定主体实际经办的核对
-/
def check_97c124674c42_8 : Rule :=
  ⟨"流域内上级人民政府", "流域内上级人民政府", "对下级人民政府履行水资源保护和利用、水污染监测和防治、水生态安全、河道和水库岸线管理等流域保护工作职责情况进行考核", .routine⟩
theorem rule_97c124674c42_8 (e : Evidence) :
    completed check_97c124674c42_8 e = true ↔ e.sameMatter = true ∧ e.conditions check_97c124674c42_8.scope = .yes ∧
    e.identity check_97c124674c42_8.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_97c124674c42_8.office check_97c124674c42_8.task = .yes ∧
    e.recorded check_97c124674c42_8.office check_97c124674c42_8.task = .yes ∧ routeCheck check_97c124674c42_8.route e = .yes :=
  completed_iff check_97c124674c42_8 e
example : tests check_97c124674c42_8 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement
