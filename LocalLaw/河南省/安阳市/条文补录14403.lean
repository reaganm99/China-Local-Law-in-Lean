import LocalLaw.NamedOffices

/- 明示经办主体及事项的局部核对。共同条件和例外须先确认。列明多个机关时按原文整体核实分工。
批准、决定和协同办理分支还须分别核对实际结果或参与。其余事项依完整原文核对办理记录。
本组不推定专属职权、替代授权或办理结果的法律效力。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.NamedOffices

/- 《安阳市政务服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817d4c44ae017d508f53830c27
原文节选
第四十七条（节选）　政务服务热线工作机构统一受理、分类处置政务服务热线事项，督促检查政务服务热线事项的办理，定期对热线反映的社情民意进行分析研究。
指定主体实际经办的核对
-/
def check_d835a1b409e5_47 : Rule :=
  ⟨"政务服务热线工作机构", "政务服务热线工作机构", "统一受理、分类处置政务服务热线事项，督促检查政务服务热线事项的办理，定期对热线反映的社情民意进行分析研究", .routine⟩
theorem rule_d835a1b409e5_47 (e : Evidence) :
    completed check_d835a1b409e5_47 e = true ↔ e.sameMatter = true ∧ e.conditions check_d835a1b409e5_47.scope = .yes ∧
    e.identity check_d835a1b409e5_47.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_d835a1b409e5_47.office check_d835a1b409e5_47.task = .yes ∧
    e.recorded check_d835a1b409e5_47.office check_d835a1b409e5_47.task = .yes ∧ routeCheck check_d835a1b409e5_47.route e = .yes :=
  completed_iff check_d835a1b409e5_47 e
example : tests check_d835a1b409e5_47 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement
