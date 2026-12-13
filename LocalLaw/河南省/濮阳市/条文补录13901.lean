import LocalLaw.NamedOffices

/- 明示经办主体及事项的局部核对。共同条件和例外须先确认。列明多个机关时按原文整体核实分工。
批准、决定和协同办理分支还须分别核对实际结果或参与。其余事项依完整原文核对办理记录。
本组不推定专属职权、替代授权或办理结果的法律效力。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.NamedOffices

/- 《濮阳市公共资源交易管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817bf35874017bf6d591f903d0
原文节选
第六条（节选）　审计机关依法对公共资源交易活动及交易平台运行实施审计监督。
指定主体实际经办的核对
-/
def check_93f837e9c1b0_6 : Rule :=
  ⟨"审计机关", "审计机关", "依法对公共资源交易活动及交易平台运行实施审计监督", .routine⟩
theorem rule_93f837e9c1b0_6 (e : Evidence) :
    completed check_93f837e9c1b0_6 e = true ↔ e.sameMatter = true ∧ e.conditions check_93f837e9c1b0_6.scope = .yes ∧
    e.identity check_93f837e9c1b0_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_93f837e9c1b0_6.office check_93f837e9c1b0_6.task = .yes ∧
    e.recorded check_93f837e9c1b0_6.office check_93f837e9c1b0_6.task = .yes ∧ routeCheck check_93f837e9c1b0_6.route e = .yes :=
  completed_iff check_93f837e9c1b0_6 e
example : tests check_93f837e9c1b0_6 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement
